class ArtworkImage < ApplicationRecord
  resourcify
  belongs_to :artwork, inverse_of: :artwork_images

  has_one_attached :image_file, dependent: :destroy


end
