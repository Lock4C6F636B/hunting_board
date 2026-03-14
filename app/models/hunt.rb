class Hunt < ApplicationRecord
  belongs_to :hunter, foreign_key: :hunters_id
  belongs_to :monster, foreign_key: :monsters_id

  validates :location, presence: true
  validates :status, presence: true, inclusion: { in: %w[active monster_slayed hunter_killed] }
  validates :start_date, presence: true
end
