class Monster < ApplicationRecord
	has_one_attached :portrait

	validates :rank, inclusion: { in: %w[SSS SS S A B C D E F] }
end
