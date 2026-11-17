class AddTwitterUrlToAgencies < ActiveRecord::Migration[8.0]
  def change
    add_column :agencies, :twitter_url, :string
  end
end
