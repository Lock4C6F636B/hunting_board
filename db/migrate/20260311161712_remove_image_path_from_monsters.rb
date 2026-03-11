class RemoveImagePathFromMonsters < ActiveRecord::Migration[8.1]
  def change
    remove_column :monsters, :image_path, :string
  end
end
