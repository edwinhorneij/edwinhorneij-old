class Image < ApplicationRecord
  belongs_to :artwork, inverse_of: :images
end
