class CreateImages < ActiveRecord::Migration[6.1]
  def change
    create_table :images do |t|
      t.integer :artwork_id
      t.timestamps
    end
    add_foreign_key :images, :artworks
  end
end
