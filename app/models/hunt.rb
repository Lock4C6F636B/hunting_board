class Hunt < ApplicationRecord
  belongs_to :hunter, foreign_key: :hunters_id
  belongs_to :monster, foreign_key: :monsters_id

  validates :status, inclusion: { 
    in: %w[active monster_slayed hunter_killed] 
  }, allow_blank: true
end
