class AddBlueskyUrlToAgencies < ActiveRecord::Migration[8.0]
  def change
    add_column :agencies, :bluesky_url, :string
  end
end
