class Artwork < ApplicationRecord

  resourcify

  include Discard::Model

  extend FriendlyId
  friendly_id :title, use: :slugged

  has_rich_text :notes

  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy

  after_discard do
    artwork_images.discard_all
  end

  after_undiscard do
    artwork_images.undiscard_all
  end

end
