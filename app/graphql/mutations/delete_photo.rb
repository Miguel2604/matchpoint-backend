# frozen_string_literal: true

module Mutations
  class DeletePhoto < BaseMutation
    argument :id, ID, required: true

    field :success, Boolean, null: false
    field :errors, [ String ], null: false

    def resolve(id:)
      current_user = context[:current_user]
      unless current_user
        return { success: false, errors: [ "You must be logged in" ] }
      end

      photo = current_user.photos.find_by(id: id)
      unless photo
        return { success: false, errors: [ "Photo not found" ] }
      end

      public_id = extract_public_id(photo.url)

      begin
        Cloudinary::Uploader.destroy(public_id) if public_id
      rescue => e
        Rails.logger.warn "Cloudinary delete failed: #{e.message}"
      end

      was_primary = photo.is_primary

      photo.destroy!

      if was_primary && current_user.photos.any?
        current_user.photos.order(:position).first.update!(is_primary: true)
      end

      { success: true, errors: [] }
    rescue => e
      { success: false, errors: [ e.message ] }
    end

    private

    def extract_public_id(url)
      return nil unless url.present?
      match = url.match(%r{/upload/(?:v\d+/)?(.+)\.\w+$})
      match ? match[1] : nil
    end
  end
end
