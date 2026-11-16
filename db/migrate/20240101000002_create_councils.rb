# frozen_string_literal: true

class CreateCouncils < ActiveRecord::Migration[8.0]
  def change
    create_table :councils do |t|
      t.string :name, null: false
      t.string :county, null: false
      t.string :website, null: false

      t.timestamps
    end

    add_index :councils, :name, unique: true
  end
end
