module Types
  class UserType < Types::BaseObject
    field :id, ID, null: false
    field :email, String, null: false
    field :first_name, String, null: false
    field :last_name, String, null: false
    field :full_name, String, null: false
    field :age, Int, null: true
    field :gender, String, null: true
    field :sexual_orientation, String, null: true
    field :gender_interest, String, null: true
    field :bio, String, null: true
    field :city, String, null: true
    field :state, String, null: true
    field :country, String, null: true
    field :school, String, null: true
    field :mobile, String, null: true
    field :role, String, null: false
    field :photos, [ Types::PhotoType ], null: false
    field :primary_photo, Types::PhotoType, null: true
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false

    def role
      object.role || "user"
    end

    def full_name
      object.full_name
    end

    def age
      object.age
    end

    def primary_photo
      object.photos.find_by(is_primary: true) || object.photos.first
    end
  end
end
