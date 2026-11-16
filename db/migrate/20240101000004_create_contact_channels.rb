# frozen_string_literal: true

class CreateContactChannels < ActiveRecord::Migration[8.0]
  def change
    create_table :contact_channels do |t|
      t.string :contact_type, null: false
      t.string :value, null: false
      t.references :agency, null: false, foreign_key: true

      t.timestamps
    end
  end
end
