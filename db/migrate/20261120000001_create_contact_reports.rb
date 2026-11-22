class CreateContactReports < ActiveRecord::Migration[8.0]
  def change
    create_table :contact_reports do |t|
      t.string :report_type, null: false, default: "bad_contact"
      t.string :status, null: false, default: "pending"
      t.string :subject
      t.text :message, null: false
      t.string :reply_email
      t.string :page_path
      t.references :agency, foreign_key: true
      t.references :problem_category, foreign_key: true
      t.references :council, foreign_key: true
      t.text :admin_notes
      t.datetime :reviewed_at
      t.timestamps
    end

    add_index :contact_reports, :status
    add_index :contact_reports, :created_at
  end
end
