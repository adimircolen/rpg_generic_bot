class CharacterClassProgression < ApplicationRecord
  belongs_to :character
  belongs_to :game_class
  belongs_to :subclass
end
