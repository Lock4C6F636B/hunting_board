class CreateHunts < ActiveRecord::Migration[8.1]
  def change
    create_table :hunts do |t|
      t.references :hunters, null: false, foreign_key: true
      t.references :monsters, null: false, foreign_key: true
      t.string :location, null: false,
      t.date :start_date. null: false,
      t.date :end_date
      t.string :status, null: false,
      t.text :notes

      t.timestamps
    end
  end
end
