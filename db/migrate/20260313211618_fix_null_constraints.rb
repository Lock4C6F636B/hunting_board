class FixNullConstraints < ActiveRecord::Migration[8.1]
  def change
  change_column_null :hunters, :profession, false
  change_column_null :hunts, :location, false
  change_column_null :hunts, :start_date, false
  change_column_null :hunts, :status, false
end
end
