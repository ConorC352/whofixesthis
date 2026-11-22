class AddVerificationFieldsToAgencies < ActiveRecord::Migration[8.0]
  def change
    add_column :agencies, :source_url, :string
    add_column :agencies, :last_verified_at, :datetime
    add_index :agencies, :last_verified_at
  end
end
