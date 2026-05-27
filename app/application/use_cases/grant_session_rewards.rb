module UseCases
  class GrantSessionRewards
    class Error < StandardError; end
    class InvalidState < Error; end
    class DuplicateReward < Error; end

    ELIGIBLE_ATTENDANCE = %w[present partial].freeze

    def initialize(session:, actor_user:, rewards_payload:, reason: nil, notes: nil)
      @session = session
      @actor_user = actor_user
      @rewards_payload = rewards_payload
      @reason = reason
      @notes = notes
    end

    def call
      raise InvalidState, "Session must be completed" unless @session.status_completed?

      community = @session.community
      xp_rules = community.xp_progression_rules.where(is_active: true).to_a
      calculator = Progression::LevelCalculator.new(
        xp_rules: xp_rules,
        max_level: community.max_character_level
      )

      created_rewards = []

      Reward.transaction do
        @rewards_payload.each do |r|
          character = Character.lock.find(r.fetch(:character_id))
          participant = SessionParticipant.find_by(game_session_id: @session.id, character_id: character.id)
          if participant.nil? || !ELIGIBLE_ATTENDANCE.include?(participant.attendance_status)
            raise InvalidState, "Character is not an eligible participant"
          end

          if Reward.exists?(game_session_id: @session.id, character_id: character.id)
            raise DuplicateReward, "Reward already exists for this character and session"
          end

          xp_amount = Integer(r.fetch(:xp_amount))
          gold_amount = BigDecimal(r.fetch(:gold_amount).to_s)

          reward = Reward.create!(
            community_id: community.id,
            game_session_id: @session.id,
            character_id: character.id,
            xp_amount: xp_amount,
            gold_amount: gold_amount,
            reason: @reason,
            notes: @notes,
            granted_by_user_id: @actor_user.id,
            granted_at: Time.current,
            status: :granted
          )

          level_before = character.current_level
          character.current_xp += xp_amount
          character.current_gold += gold_amount
          character.current_level = calculator.level_for(character.current_xp)
          character.save!

          CharacterLedger.create!(
            character_id: character.id,
            community_id: community.id,
            event_type: :xp_granted,
            xp_delta: xp_amount,
            gold_delta: nil,
            level_before: level_before,
            level_after: character.current_level,
            related_session_id: @session.id,
            related_reward_id: reward.id,
            created_by_user_id: @actor_user.id,
            reason: @reason
          )

          CharacterLedger.create!(
            character_id: character.id,
            community_id: community.id,
            event_type: :gold_granted,
            xp_delta: nil,
            gold_delta: gold_amount,
            level_before: level_before,
            level_after: character.current_level,
            related_session_id: @session.id,
            related_reward_id: reward.id,
            created_by_user_id: @actor_user.id,
            reason: @reason
          )

          if character.current_level > level_before
            CharacterLedger.create!(
              character_id: character.id,
              community_id: community.id,
              event_type: :level_up,
              xp_delta: nil,
              gold_delta: nil,
              level_before: level_before,
              level_after: character.current_level,
              related_session_id: @session.id,
              related_reward_id: reward.id,
              created_by_user_id: @actor_user.id,
              reason: "Level up"
            )
          end

          AuditLog.create!(
            community_id: community.id,
            actor_user_id: @actor_user.id,
            action: "reward.grant",
            entity_type: "Reward",
            entity_id: reward.id,
            before: nil,
            after: {
              id: reward.id,
              character_id: character.id,
              game_session_id: @session.id,
              xp_amount: xp_amount,
              gold_amount: gold_amount.to_s("F")
            },
            reason: @reason
          )

          created_rewards << reward
        end

        @session.update!(reward_status: :granted)
      end

      created_rewards
    end
  end
end

