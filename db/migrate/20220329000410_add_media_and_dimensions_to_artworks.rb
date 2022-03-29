class AddMediaAndDimensionsToArtworks < ActiveRecord::Migration[7.0]
  def change
    add_column :artworks, :media, :string
    add_column :artworks, :dimensions, :string
  end
end
