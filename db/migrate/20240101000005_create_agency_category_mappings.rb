# frozen_string_literal: true

class CreateAgencyCategoryMappings < ActiveRecord::Migration[8.0]
  def change
    create_table :agency_category_mappings do |t|
      t.references :agency, null: false, foreign_key: true
      t.references :problem_category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :agency_category_mappings, [:agency_id, :problem_category_id], unique: true, name: "index_agency_category_uniqueness"
  end
end
