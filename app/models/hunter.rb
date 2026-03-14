class Hunter < ApplicationRecord
	has_one_attached :portrait, dependent: :purge
  	has_many :hunts, foreign_key: :hunters_id, dependent: :destroy

  	validates :name, presence: true, uniqueness: true #validates is for built-in methods
  	validates :profession, presence: true
  	validates :rank, presence: true, inclusion: { in: %w[SSS SS S A B C D E F] }
  	validate :portrait_is_image #validate for custom methods

  	private
  	def portrait_is_image #i like to validate that picture is actually picture... i dont know why that is not default
  	  return unless portrait.attached?
  	  unless portrait.content_type.start_with?("image/")
  	    errors.add(:portrait, "must be an image")
  	    portrait.purge
  	    return
  	  end
  	  begin
  	    MiniMagick::Image.read(portrait.download)
  	  rescue MiniMagick::Error
  	    errors.add(:portrait, "must be a valid image")
  	    portrait.purge
  	  end
  	end
end
