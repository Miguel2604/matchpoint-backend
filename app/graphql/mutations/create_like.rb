module Mutations
  class CreateLike < BaseMutation
    argument :liked_id, ID, required: true

    field :matched, Boolean, null: false
    field :match, Types::MatchType, null: true
    field :errors, [ String ], null: false

    def resolve(liked_id:)
      current_user = context[:current_user]

      unless current_user
        return { matched: false, match: nil, errors: [ "You must be logged in" ] }
      end

      liked_user = User.find_by(id: liked_id)

      unless liked_user
        return { matched: false, match: nil, errors: [ "User not found" ] }
      end

      result = MatchingService.process_like(liker: current_user, liked: liked_user)

      if result[:error]
        { matched: false, match: nil, errors: [ result[:error] ] }
      else
        { matched: result[:matched], match: result[:match], errors: [] }
      end
    end
  end
end
