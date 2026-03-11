class RemoveImagePathFromHunters < ActiveRecord::Migration[8.1]
  def change
    remove_column :hunters, :image_path, :string
  end
end
