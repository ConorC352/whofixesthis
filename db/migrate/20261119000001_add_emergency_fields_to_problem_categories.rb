class AddEmergencyFieldsToProblemCategories < ActiveRecord::Migration[8.0]
  def change
    add_column :problem_categories, :emergency_phone, :string
    add_column :problem_categories, :emergency_guidance, :text
  end
end
