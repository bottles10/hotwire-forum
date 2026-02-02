class AddCategoryIdToDiscussions < ActiveRecord::Migration[8.1]
  def change
    add_column :discussions, :category_id, :bigint
  end
end
