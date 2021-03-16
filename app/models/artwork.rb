class Artwork < ApplicationRecord
  has_many :images, inverse_of: :artwork
end
