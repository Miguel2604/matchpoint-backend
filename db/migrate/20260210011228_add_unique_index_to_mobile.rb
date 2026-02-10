class AddUniqueIndexToMobile < ActiveRecord::Migration[8.1]
  def change
    add_index :users, :mobile, unique: true
  end
end
