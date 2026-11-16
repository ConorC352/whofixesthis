# frozen_string_literal: true

class CreateAgencies < ActiveRecord::Migration[8.0]
  def change
    create_table :agencies do |t|
      t.string :name, null: false
      t.text :description, null: false
      t.string :phone, null: false
      t.string :email
      t.string :website
      t.references :council, null: false, foreign_key: true

      t.timestamps
    end

    add_index :agencies, :name, unique: true
  end
end
