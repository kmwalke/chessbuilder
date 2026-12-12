class EnhanceMoveLogs < ActiveRecord::Migration[8.1]
  def up
    MoveLog.destroy_all
    remove_column :move_logs, :a1_notation
    add_column :move_logs, :from, :string, null: false
    add_column :move_logs, :to, :string, null: false
    add_column :move_logs, :piece, :string, null: false
    add_column :move_logs, :capture?, :boolean, null: false, default: false
  end

  def down
    add_column :move_logs, :a1_notation, :string, null: false
    remove_column :move_logs, :from
    remove_column :move_logs, :to
    remove_column :move_logs, :piece
    remove_column :move_logs, :capture?
  end
end
