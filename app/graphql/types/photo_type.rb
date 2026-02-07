module Types
  class PhotoType < Types::BaseObject
    field :id, ID, null: false
    field :url, String, null: false
    field :is_primary, Boolean, null: true
    field :position, Int, null: true
  end
end