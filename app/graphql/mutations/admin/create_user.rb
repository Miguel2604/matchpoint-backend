module Mutations
  module Admin
    class CreateUser < BaseMutation
      description "Admin: Create a new user"

      argument :email, String, required: true
      argument :password, String, required: true
      argument :first_name, String, required: true
      argument :last_name, String, required: true
      argument :birthdate, GraphQL::Types::ISO8601Date, required: true
      argument :gender, String, required: true
      argument :gender_interest, String, required: true
      argument :sexual_orientation, String, required: false
      argument :city, String, required: false
      argument :state, String, required: false
      argument :country, String, required: false
      argument :school, String, required: false
      argument :bio, String, required: false
      argument :mobile, String, required: false
      argument :role, String, required: false

      field :user, Types::UserType, null: true
      field :errors, [String], null: false

      def resolve(**args)
        current_user = context[:current_user]

        unless current_user&.admin?
          return { user: nil, errors: ["You must be an admin to perform this action"] }
        end

        user = User.new(
          email: args[:email].downcase,
          password: args[:password],
          first_name: args[:first_name],
          last_name: args[:last_name],
          birthdate: args[:birthdate],
          gender: args[:gender],
          gender_interest: args[:gender_interest],
          sexual_orientation: args[:sexual_orientation],
          city: args[:city],
          state: args[:state],
          country: args[:country],
          school: args[:school],
          bio: args[:bio],
          mobile: args[:mobile],
          role: args[:role] || :user
        )

        if user.save
          { user: user, errors: [] }
        else
          { user: nil, errors: user.errors.full_messages }
        end
      end
    end
  end
end
