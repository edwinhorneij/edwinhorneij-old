class Artwork < ApplicationRecord
  resourcify
  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy
end
