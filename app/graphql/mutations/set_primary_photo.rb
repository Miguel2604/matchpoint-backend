# frozen_string_literal: true

module Mutations
  class SetPrimaryPhoto < BaseMutation
    argument :id, ID, required: true

    field :photo, Types::PhotoType, null: true
    field :errors, [ String ], null: false

    def resolve(id:)
      current_user = context[:current_user]
      unless current_user
        return { photo: nil, errors: [ "You must be logged in" ] }
      end

      photo = current_user.photos.find_by(id: id)
      unless photo
        return { photo: nil, errors: [ "Photo not found" ] }
      end

      ActiveRecord::Base.transaction do
        current_user.photos.where(is_primary: true).update_all(is_primary: false)
        photo.update!(is_primary: true)
      end

      { photo: photo, errors: [] }
    rescue => e
      { photo: nil, errors: [ e.message ] }
    end
  end
end
