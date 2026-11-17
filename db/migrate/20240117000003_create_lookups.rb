class CreateLookups < ActiveRecord::Migration[8.0]
  def change
    create_table :lookups do |t|
      t.string :county, null: false
      t.references :problem_category, null: false, foreign_key: true
      t.timestamps
    end

    add_index :lookups, [:county, :created_at]
    add_index :lookups, [:problem_category_id, :created_at]
  end
end
