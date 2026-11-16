# frozen_string_literal: true

class CreateProblemCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :problem_categories do |t|
      t.string :name, null: false
      t.text :description, null: false

      t.timestamps
    end

    add_index :problem_categories, :name, unique: true
  end
end
