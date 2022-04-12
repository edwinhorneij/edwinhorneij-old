class Article < ApplicationRecord

  resourcify

  include Discard::Model

  extend FriendlyId
  friendly_id :title, use: :slugged

  has_rich_text :content

  def should_generate_new_friendly_id?
    title_changed?
  end

end
