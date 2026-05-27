module UseCases
  class PreviewSessionRewards
    def initialize(session:, duration_minutes: nil, difficulty_multiplier: nil)
      @session = session
      @duration_minutes = duration_minutes
      @difficulty_multiplier = difficulty_multiplier
    end

    def call
      community = @session.community
      bands = community.reward_bands.to_a
      suggester = Rewards::RewardSuggester.new(reward_bands: bands)

      participants = @session.session_participants.includes(:character).to_a

      participants.map do |p|
        character = p.character
        suggestion = suggester.suggest_for_level(
          level: character.current_level,
          duration_minutes: @duration_minutes,
          difficulty_multiplier: @difficulty_multiplier
        )

        {
          character_id: character.id,
          character_name: character.name,
          level: character.current_level,
          suggested_xp: suggestion[:xp_amount],
          suggested_gold: suggestion[:gold_amount]
        }
      end
    end
  end
end

