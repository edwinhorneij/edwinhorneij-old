class Article < ApplicationRecord

  resourcify

  include Discard::Model

  extend FriendlyId
  friendly_id :title, use: :slugged

  has_rich_text :content

end
