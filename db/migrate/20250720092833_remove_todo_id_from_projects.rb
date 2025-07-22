class RemoveTodoIdFromProjects < ActiveRecord::Migration[8.0]
  def change
    remove_column :projects, :todo_id, :integer
  end
end
