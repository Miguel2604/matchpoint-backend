module Types
  class PopularUserType < Types::BaseObject
    description "User with likes received count for analytics"

    field :id, ID, null: false
    field :email, String, null: false
    field :first_name, String, null: false
    field :last_name, String, null: false
    field :full_name, String, null: false
    field :likes_received, Int, null: false
    field :primary_photo, Types::PhotoType, null: true

    def full_name
      "#{object.first_name} #{object.last_name}"
    end

    def likes_received
      # Use the precomputed count if available, otherwise query
      if object.respond_to?(:likes_count)
        object.likes_count
      else
        object.received_likes.count
      end
    end

    def primary_photo
      object.photos.find_by(is_primary: true)
    end
  end
end
