# frozen_string_literal: true

module Mutations
  class UploadPhoto < BaseMutation
    argument :photo, ApolloUploadServer::Upload, required: true

    field :photo, Types::PhotoType, null: true
    field :errors, [ String ], null: false

    def resolve(photo:)
      current_user = context[:current_user]
      unless current_user
        return { photo: nil, errors: [ "You must be logged in" ] }
      end

      if current_user.photos.count >= 6
        return { photo: nil, errors: [ "Maximum 6 photos allowed" ] }
      end

      result = Cloudinary::Uploader.upload(
        photo.tempfile.path,
        folder: "matchpoint/users/#{current_user.id}",
        transformation: [
          { width: 800, height: 800, crop: :limit, quality: :auto, fetch_format: :auto }
        ]
      )

      is_first = current_user.photos.count == 0
      next_position = (current_user.photos.maximum(:position) || 0) + 1

      photo_record = current_user.photos.create!(
        url: result["secure_url"],
        is_primary: is_first,
        position: next_position
      )

      { photo: photo_record, errors: [] }
    rescue Cloudinary::CarrierWave::UploadError, CloudinaryException => e
      { photo: nil, errors: [ "Upload failed: #{e.message}" ] }
    rescue ActiveRecord::RecordInvalid => e
      { photo: nil, errors: e.record.errors.full_messages }
    rescue => e
      { photo: nil, errors: [ "Upload failed: #{e.message}" ] }
    end
  end
end
