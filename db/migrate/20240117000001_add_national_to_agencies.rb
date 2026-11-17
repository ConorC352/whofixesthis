class AddNationalToAgencies < ActiveRecord::Migration[8.0]
  def change
    # Allow agencies to exist without a council (national bodies)
    change_column_null :agencies, :council_id, true
    add_column :agencies, :national, :boolean, default: false, null: false
    add_index :agencies, :national
  end
end
