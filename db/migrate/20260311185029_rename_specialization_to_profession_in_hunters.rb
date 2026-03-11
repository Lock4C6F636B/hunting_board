class RenameSpecializationToProfessionInHunters < ActiveRecord::Migration[8.1]
  def change
    rename_column :hunters, :specialization, :profession
  end
end
