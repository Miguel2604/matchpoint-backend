module Types
  class AnalyticsType < Types::BaseObject
    description "Admin dashboard analytics"

    field :total_users, Int, null: false
    field :total_matches, Int, null: false
    field :total_messages, Int, null: false
    field :total_likes, Int, null: false
    field :users_today, Int, null: false
    field :matches_today, Int, null: false
    field :most_popular_users, [ Types::PopularUserType ], null: false do
      argument :limit, Int, required: false, default_value: 10
    end

    def total_users
      User.count
    end

    def total_matches
      Match.count
    end

    def total_messages
      Message.count
    end

    def total_likes
      Like.count
    end

    def users_today
      User.where("created_at >= ?", Time.current.beginning_of_day).count
    end

    def matches_today
      Match.where("created_at >= ?", Time.current.beginning_of_day).count
    end

    def most_popular_users(limit:)
      User.left_joins(:received_likes)
          .group(:id)
          .order("COUNT(likes.id) DESC")
          .limit(limit)
          .select("users.*, COUNT(likes.id) as likes_count")
    end
  end
end
