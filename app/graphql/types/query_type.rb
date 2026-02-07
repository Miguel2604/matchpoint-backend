module Types
  class QueryType < Types::BaseObject
    field :me, Types::UserType, null: true, description: "Get the current logged-in user"

    def me
      context[:current_user]
    end

    field :swipe_deck, [ Types::UserType ], null: false, description: "Get users available for swiping" do
      argument :limit, Int, required: false, default_value: 20
    end

    def swipe_deck(limit:)
      current_user = context[:current_user]
      return [] unless current_user

      swiped_ids = Like.where(liker_id: current_user.id).pluck(:liked_id)

      matched_ids = current_user.all_matches.flat_map { |m| [ m.user1_id, m.user2_id ] }

      excluded_ids = (swiped_ids + matched_ids + [ current_user.id ]).uniq

      users = User.where.not(id: excluded_ids)

      case current_user.gender_interest
      when "interested_in_male"
        users = users.where(gender: :male)
      when "interested_in_female"
        users = users.where(gender: :female)
      end

      users.order("RANDOM()").limit(limit)
    end

    field :matches, [ Types::MatchType ], null: false, description: "Get all matches for current user"

    def matches
      current_user = context[:current_user]
      return [] unless current_user

      current_user.all_matches.order(created_at: :desc)
    end

    field :messages, [ Types::MessageType ], null: false, description: "Get messages for a match" do
      argument :match_id, ID, required: true
    end

    def messages(match_id:)
      current_user = context[:current_user]
      return [] unless current_user

      match = Match.find_by(id: match_id)
      return [] unless match

      unless match.user1_id == current_user.id || match.user2_id == current_user.id
        return []
      end

      match.messages.chronological
    end
  end
end
