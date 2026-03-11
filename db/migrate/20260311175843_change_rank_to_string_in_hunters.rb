class ChangeRankToStringInHunters < ActiveRecord::Migration[8.1]
  def change
    change_column :hunters, :rank, :string
  end
end
