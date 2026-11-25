class AddLinkCheckFieldsToAgencies < ActiveRecord::Migration[8.0]
  def change
    add_column :agencies, :link_status, :string
    add_column :agencies, :link_error, :text
    add_column :agencies, :link_checked_at, :datetime
    add_index :agencies, :link_status
  end
end
