class CreateArtworkImages < ActiveRecord::Migration[6.1]
  def change
    create_table :artwork_images do |t|
      t.integer :artwork_id
      t.timestamps
    end
    add_foreign_key :artwork_images, :artworks
  end
end
