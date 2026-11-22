class AddIndexToLookupsCreatedAt < ActiveRecord::Migration[8.0]
  def change
    add_index :lookups, :created_at
  end
end
