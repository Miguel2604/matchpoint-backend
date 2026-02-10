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
      passed_ids = current_user.passes.pluck(:passed_user_id)

      matched_ids = current_user.all_matches.flat_map { |m| [ m.user1_id, m.user2_id ] }

      excluded_ids = (swiped_ids + passed_ids + matched_ids + [ current_user.id ]).uniq

      users = User.where.not(id: excluded_ids).where.not(role: :admin)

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

    # ============================================
    # Admin Queries
    # ============================================

    field :admin_users, [ Types::UserType ], null: false, description: "Admin: Get paginated list of all users" do
      argument :page, Int, required: false, default_value: 1
      argument :per_page, Int, required: false, default_value: 20
    end

    def admin_users(page:, per_page:)
      current_user = context[:current_user]

      unless current_user&.admin?
        raise GraphQL::ExecutionError, "You must be an admin to perform this action"
      end

      offset = (page - 1) * per_page
      User.order(created_at: :desc).limit(per_page).offset(offset)
    end

    field :admin_user, Types::UserType, null: true, description: "Admin: Get a specific user by ID" do
      argument :id, ID, required: true
    end

    def admin_user(id:)
      current_user = context[:current_user]

      unless current_user&.admin?
        raise GraphQL::ExecutionError, "You must be an admin to perform this action"
      end

      User.find_by(id: id)
    end

    field :admin_user_matches, [Types::MatchType], null: false, description: "Admin: Get all matches for a specific user" do
      argument :user_id, ID, required: true
    end

    def admin_user_matches(user_id:)
      current_user = context[:current_user]

      unless current_user&.admin?
        raise GraphQL::ExecutionError, "You must be an admin to perform this action"
      end

      user = User.find_by(id: user_id)
      return [] unless user

      user.all_matches.order(created_at: :desc)
    end

    field :admin_analytics, Types::AnalyticsType, null: false, description: "Admin: Get dashboard analytics"

    def admin_analytics
      current_user = context[:current_user]

      unless current_user&.admin?
        raise GraphQL::ExecutionError, "You must be an admin to perform this action"
      end

      # Return an empty object - the AnalyticsType resolvers will compute the values
      OpenStruct.new
    end
  end
end
