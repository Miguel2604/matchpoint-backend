# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    # Authentication
    field :register_user, mutation: Mutations::RegisterUser
    field :login_user, mutation: Mutations::LoginUser

    # Swiping
    field :create_like, mutation: Mutations::CreateLike
    field :create_pass, mutation: Mutations::CreatePass

    # Messaging
    field :send_message, mutation: Mutations::SendMessage

    # Admin
    field :admin_create_user, mutation: Mutations::Admin::CreateUser
    field :admin_update_user, mutation: Mutations::Admin::UpdateUser
    field :admin_delete_user, mutation: Mutations::Admin::DeleteUser

    field :upload_photo, mutation: Mutations::UploadPhoto
    field :delete_photo, mutation: Mutations::DeletePhoto
    field :set_primary_photo, mutation: Mutations::SetPrimaryPhoto
  end
end
