class AddLinkIgnoredAtToAgencies < ActiveRecord::Migration[8.0]
  def change
    add_column :agencies, :link_ignored_at, :datetime
  end
end
