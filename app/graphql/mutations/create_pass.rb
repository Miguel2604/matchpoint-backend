module Mutations
  class CreatePass < BaseMutation
    argument :passed_id, ID, required: true

    field :success, Boolean, null: false
    field :errors, [ String ], null: false

    def resolve(passed_id:)
      current_user = context[:current_user]

      unless current_user
        return { success: false, errors: [ "You must be logged in" ] }
      end

      passed_user = User.find_by(id: passed_id)

      unless passed_user
        return { success: false, errors: [ "User not found" ] }
      end

      pass = current_user.passes.build(passed_user: passed_user)

      if pass.save
        { success: true, errors: [] }
      else
        { success: false, errors: pass.errors.full_messages }
      end
    end
  end
end
