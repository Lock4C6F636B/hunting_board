class Hunt < ApplicationRecord
  belongs_to :hunter, foreign_key: :hunters_id
  belongs_to :monster, foreign_key: :monsters_id

  validates :location, presence: true
  validates :status, presence: true, inclusion: { in: %w[active monster_slayed hunter_killed] }
  validates :start_date, presence: true
  validate :end_date_after_start_date

  private
  def end_date_after_start_date
      return unless start_date.present? && end_date.present?
      errors.add(:end_date, "must be after start date") if end_date < start_date
  end
end
