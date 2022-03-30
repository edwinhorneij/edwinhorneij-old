class Article < ApplicationRecord

  resourcify

  include Discard::Model

  has_rich_text :content

end
