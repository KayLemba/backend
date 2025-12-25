class CreateAssetHistories < ActiveRecord::Migration[8.1]
  def change
    create_table :asset_histories do |t|
      t.references :asset, null: false, foreign_key: true
      t.string :action
      t.string :performed_by

      t.timestamps
    end
  end
end
