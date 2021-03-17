class Image < ApplicationRecord

  belongs_to :artwork, inverse_of: :images

  has_one_attached :image_file do |attachable|
    attachable.variant :thumb, resize_to_limit: [150, nil]
  end

end
