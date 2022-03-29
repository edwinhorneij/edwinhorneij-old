class Artwork < ApplicationRecord

  resourcify

  has_rich_text :notes

  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy

end
