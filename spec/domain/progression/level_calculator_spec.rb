require "rails_helper"

RSpec.describe Progression::LevelCalculator do
  it "returns level 1 when xp is below level 2 threshold" do
    rules = [
      XpProgressionRule.new(level: 1, required_total_xp: 0, is_active: true),
      XpProgressionRule.new(level: 2, required_total_xp: 300, is_active: true)
    ]

    calc = described_class.new(xp_rules: rules, max_level: 20)
    expect(calc.level_for(0)).to eq(1)
    expect(calc.level_for(299)).to eq(1)
  end

  it "caps level at max_level" do
    rules = [
      XpProgressionRule.new(level: 1, required_total_xp: 0, is_active: true),
      XpProgressionRule.new(level: 10, required_total_xp: 64_000, is_active: true)
    ]

    calc = described_class.new(xp_rules: rules, max_level: 5)
    expect(calc.level_for(999_999)).to eq(5)
  end
end

