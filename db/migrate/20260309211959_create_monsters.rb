class CreateMonsters < ActiveRecord::Migration[8.1]
  def change
    create_table :monsters do |t|
      t.string :name
      t.string :race, null: false;
      t.integer :rank, null: false
      t.text :skills
      t.string :origin
      t.text :description
      t.string :image_path

      t.timestamps
    end

   add_index :monsters, :name, unique: true 
  end
end
