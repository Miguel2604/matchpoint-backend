module Mutations
  module Admin
    class UpdateUser < BaseMutation
      description "Admin: Update any user's profile"

      argument :id, ID, required: true
      argument :first_name, String, required: false
      argument :last_name, String, required: false
      argument :mobile, String, required: false
      argument :gender, String, required: false
      argument :sexual_orientation, String, required: false
      argument :gender_interest, String, required: false
      argument :country, String, required: false
      argument :state, String, required: false
      argument :city, String, required: false
      argument :school, String, required: false
      argument :bio, String, required: false
      argument :role, String, required: false

      field :user, Types::UserType, null: true
      field :errors, [ String ], null: false

      def resolve(id:, **attributes)
        current_user = context[:current_user]

        unless current_user&.admin?
          return { user: nil, errors: [ "You must be an admin to perform this action" ] }
        end

        user = User.find_by(id: id)

        unless user
          return { user: nil, errors: [ "User not found" ] }
        end

        # Filter out nil values
        update_params = attributes.compact

        if user.update(update_params)
          { user: user, errors: [] }
        else
          { user: nil, errors: user.errors.full_messages }
        end
      end
    end
  end
end
