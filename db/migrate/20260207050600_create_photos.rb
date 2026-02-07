class CreatePhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :photos do |t|
      t.references :user, null: false, foreign_key: true
      t.string :url
      t.boolean :is_primary
      t.integer :position

      t.timestamps
    end
  end
end
