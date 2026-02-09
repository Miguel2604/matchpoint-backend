class CreatePasses < ActiveRecord::Migration[8.0]
  def change
    create_table :passes do |t|
      t.references :user, null: false, foreign_key: true
      t.references :passed_user, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :passes, [ :user_id, :passed_user_id ], unique: true
  end
end
