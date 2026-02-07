class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email
      t.string :password_digest
      t.string :first_name
      t.string :last_name
      t.string :mobile
      t.date :birthdate
      t.integer :gender
      t.integer :sexual_orientation
      t.integer :gender_interest
      t.string :country
      t.string :state
      t.string :city
      t.string :school
      t.text :bio
      t.integer :role

      t.timestamps
    end
    add_index :users, :email, unique: true
  end
end
