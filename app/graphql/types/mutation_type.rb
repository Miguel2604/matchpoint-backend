# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    # Authentication
    field :register_user, mutation: Mutations::RegisterUser
    field :login_user, mutation: Mutations::LoginUser

    # Swiping
    field :create_like, mutation: Mutations::CreateLike

    # Messaging
    field :send_message, mutation: Mutations::SendMessage

    # Admin
    field :admin_update_user, mutation: Mutations::Admin::UpdateUser
    field :admin_delete_user, mutation: Mutations::Admin::DeleteUser
  end
end
