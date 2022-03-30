class AddDiscardedAtToArtworks < ActiveRecord::Migration[7.0]
  def change
    add_column :artworks, :discarded_at, :datetime
    add_index :artworks, :discarded_at
  end
end
