class ChangeRankToStringInMonsters < ActiveRecord::Migration[8.1]
  def change
    change_column :monsters, :rank, :string
  end
end
