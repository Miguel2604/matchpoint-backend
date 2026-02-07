module Mutations
  module Admin
    class DeleteUser < BaseMutation
      description "Admin: Permanently delete a user and all their data"

      argument :id, ID, required: true

      field :success, Boolean, null: false
      field :errors, [ String ], null: false

      def resolve(id:)
        current_user = context[:current_user]

        unless current_user&.admin?
          return { success: false, errors: [ "You must be an admin to perform this action" ] }
        end

        user = User.find_by(id: id)

        unless user
          return { success: false, errors: [ "User not found" ] }
        end

        # Prevent admin from deleting themselves
        if user.id == current_user.id
          return { success: false, errors: [ "You cannot delete your own account" ] }
        end

        if user.destroy
          { success: true, errors: [] }
        else
          { success: false, errors: user.errors.full_messages }
        end
      end
    end
  end
end
