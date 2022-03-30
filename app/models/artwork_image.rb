class ArtworkImage < ApplicationRecord

  resourcify

  include Discard::Model

  belongs_to :artwork, inverse_of: :artwork_images

  has_one_attached :image_file, dependent: :destroy


end
