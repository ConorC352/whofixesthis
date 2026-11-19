class AddEmailTemplateToProblemCategories < ActiveRecord::Migration[8.0]
  def change
    add_column :problem_categories, :email_template, :text
  end
end
