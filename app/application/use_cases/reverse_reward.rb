module UseCases
  class ReverseReward
    class Error < StandardError; end

    def initialize(reward:, actor_user:, reason:)
      @reward = reward
      @actor_user = actor_user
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

        character.current_xp -= @reward.xp_amount
        character.current_gold -= @reward.gold_amount
        character.current_level = calculator.level_for(character.current_xp)
        character.save!

        @reward.update!(status: :reversed)

        CharacterLedger.create!(
          character_id: character.id,
          community_id: community.id,
          event_type: :reward_reversed,
          xp_delta: -@reward.xp_amount,
          gold_delta: -@reward.gold_amount,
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
          action: "reward.reverse",
          entity_type: "Reward",
          entity_id: @reward.id,
          before: nil,
          after: { reversed: true },
          reason: @reason
        )
      end

      @reward.reload
    end
  end
end

