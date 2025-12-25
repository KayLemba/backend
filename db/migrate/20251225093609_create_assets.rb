class CreateAssets < ActiveRecord::Migration[8.1]
  def change
    create_table :assets do |t|
      t.string :category
      t.string :device
      t.string :serial
      t.string :asset_location
      t.string :user_location
      t.decimal :estimated_value

      t.timestamps
    end
  end
end
