module Rewards
  class RewardSuggester
    def initialize(reward_bands:)
      @reward_bands = reward_bands
    end

    # duration_minutes is optional. If present and band has extra_gold_per_hour,
    # gold includes bonus for each full hour above 0.
    def suggest_for_level(level:, duration_minutes: nil, difficulty_multiplier: nil)
      lvl = Integer(level)
      band = @reward_bands.find { |b| b.is_active && b.min_level <= lvl && b.max_level >= lvl }
      raise ArgumentError, "No active reward band found for level #{lvl}" if band.nil?

      xp = band.base_xp
      gold = band.base_gold.to_d

      if duration_minutes && band.extra_gold_per_hour.present?
        extra_hours = (Integer(duration_minutes) / 60.0).floor
        gold += band.extra_gold_per_hour.to_d * extra_hours
      end

      multiplier = difficulty_multiplier&.to_d || band.difficulty_multiplier&.to_d
      if multiplier.present?
        xp = (xp.to_d * multiplier).to_i
        gold = (gold * multiplier).round(2)
      end

      { xp_amount: xp, gold_amount: gold }
    end
  end
end

