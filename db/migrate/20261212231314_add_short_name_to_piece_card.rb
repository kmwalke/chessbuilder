class AddShortNameToPieceCard < ActiveRecord::Migration[8.1]
  def change
    add_column :piece_cards, :short_name, :string, null: false
  end
end
