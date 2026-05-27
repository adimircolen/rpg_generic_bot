module UseCases
  class AdjustReward
    class Error < StandardError; end

    def initialize(reward:, actor_user:, xp_delta:, gold_delta:, reason:)
      @reward = reward
      @actor_user = actor_user
      @xp_delta = Integer(xp_delta)
      @gold_delta = BigDecimal(gold_delta.to_s)
      @reason = reason
    end

    def call
      character = Character.lock.find(@reward.character_id)
      community = @reward.community

      xp_rules = community.xp_progression_rules.where(is_active: true).to_a
      calculator = Progression::LevelCalculator.new(
        xp_rules: xp_rules,
        max_level: community.max_character_level
      )

      Reward.transaction do
        level_before = character.current_level

        character.current_xp += @xp_delta
        character.current_gold += @gold_delta
        character.current_level = calculator.level_for(character.current_xp)
        character.save!

        @reward.update!(status: :adjusted)

        CharacterLedger.create!(
          character_id: character.id,
          community_id: community.id,
          event_type: :reward_adjusted,
          xp_delta: @xp_delta,
          gold_delta: @gold_delta,
          level_before: level_before,
          level_after: character.current_level,
          related_session_id: @reward.game_session_id,
          related_reward_id: @reward.id,
          created_by_user_id: @actor_user.id,
          reason: @reason
        )

        AuditLog.create!(
          community_id: community.id,
          actor_user_id: @actor_user.id,
          action: "reward.adjust",
          entity_type: "Reward",
          entity_id: @reward.id,
          before: nil,
          after: { xp_delta: @xp_delta, gold_delta: @gold_delta.to_s("F") },
          reason: @reason
        )
      end

      @reward.reload
    end
  end
end

