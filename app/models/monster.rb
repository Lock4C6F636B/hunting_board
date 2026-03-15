class Monster < ApplicationRecord
	has_one_attached :portrait, dependent: :purge
  	has_many :hunts, foreign_key: :monsters_id, dependent: :destroy

  	validates :name, uniqueness: true, allow_nil: true
  	validates :race, presence: true
  	validates :rank, presence: true, inclusion: { in: %w[SSS SS S A B C D E F] }
  	validate :portrait_is_image

  	private
  	def portrait_is_image #i like to validate that picture is actually picture... i dont know why that is not default
  	  return unless portrait.attached?
  	  return unless portrait.blob.present?
  	  return unless portrait.blob.previously_new_record? # only validate new uploads
  	  
  	  begin
  	    MiniMagick::Image.read(portrait.blob.download) #actually read image
  	  rescue MiniMagick::Error
  	    errors.add(:portrait, "must be a valid image")
  	    portrait.purge
  	  end
  	end
end
