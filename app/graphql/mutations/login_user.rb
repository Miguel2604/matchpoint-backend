module Mutations
  class LoginUser < BaseMutation
    argument :email, String, required: true
    argument :password, String, required: true

    field :user, Types::UserType, null: true
    field :token, String, null: true
    field :errors, [String], null: false

    def resolve(email:, password:)
      result = AuthService.authenticate(email: email, password: password)

      if result
        { user: result[:user], token: result[:token], errors: [] }
      else
        { user: nil, token: nil, errors: ['Invalid email or password'] }
      end
    end
  end
end