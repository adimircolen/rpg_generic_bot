module Progression
  class LevelCalculator
    def initialize(xp_rules:, max_level:)
      @xp_rules = xp_rules
      @max_level = max_level
    end

    # Returns the highest level whose required_total_xp <= total_xp.
    def level_for(total_xp)
      xp = Integer(total_xp)
      raise ArgumentError, "total_xp must be >= 0" if xp.negative?

      applicable = @xp_rules
        .select(&:is_active)
        .sort_by(&:level)
        .select { |r| r.required_total_xp <= xp }
        .last

      level = applicable&.level || 1
      [level, @max_level].min
    end
  end
end

