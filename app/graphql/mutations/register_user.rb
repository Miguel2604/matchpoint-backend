module Mutations
  class RegisterUser < BaseMutation
    # Input arguments
    argument :email, String, required: true
    argument :password, String, required: true
    argument :first_name, String, required: true
    argument :last_name, String, required: true
    argument :birthdate, GraphQL::Types::ISO8601Date, required: true
    argument :gender, String, required: true
    argument :sexual_orientation, String, required: false
    argument :gender_interest, String, required: true
    argument :city, String, required: false
    argument :state, String, required: false
    argument :country, String, required: false
    argument :school, String, required: false
    argument :bio, String, required: false
    argument :mobile, String, required: false

    # Return fields
    field :user, Types::UserType, null: true
    field :token, String, null: true
    field :errors, [String], null: false

    def resolve(**args)
      user = User.new(
        email: args[:email].downcase,
        password: args[:password],
        first_name: args[:first_name],
        last_name: args[:last_name],
        birthdate: args[:birthdate],
        gender: args[:gender],
        sexual_orientation: args[:sexual_orientation],
        gender_interest: args[:gender_interest],
        city: args[:city],
        state: args[:state],
        country: args[:country],
        school: args[:school],
        bio: args[:bio],
        mobile: args[:mobile],
        role: :user
      )

      if user.save
        token = AuthService.encode(user_id: user.id)
        { user: user, token: token, errors: [] }
      else
        { user: nil, token: nil, errors: user.errors.full_messages }
      end
    end
  end
end