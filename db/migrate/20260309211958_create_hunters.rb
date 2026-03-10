class CreateHunters < ActiveRecord::Migration[8.1]
  def change
    create_table :hunters do |t|
      t.string :name, null: false
      t.string :specialization
      t.integer :rank, null: false
      t.text :skills
      t.string :origin
      t.text :description
      t.string :image_path

      t.timestamps
    end

    add_index:hunters, :name, unique: true 
  end
end
