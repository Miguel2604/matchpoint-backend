module Types
  class AnalyticsType < Types::BaseObject
    description "Admin dashboard analytics"

    field :total_users, Int, null: false
    field :total_matches, Int, null: false
    field :total_messages, Int, null: false
    field :total_likes, Int, null: false
    field :users_today, Int, null: false
    field :matches_today, Int, null: false
    field :gender_breakdown, Types::GenderBreakdownType, null: false
    field :most_popular_users, [ Types::PopularUserType ], null: false do
      argument :limit, Int, required: false, default_value: 10
    end

    def total_users
      User.where(role: :user).count
    end

    def total_matches
      regular_user_ids = User.where(role: :user).pluck(:id)
      Match.where(user1_id: regular_user_ids, user2_id: regular_user_ids).count
    end

    def total_messages
      regular_user_ids = User.where(role: :user).pluck(:id)
      Message.where(sender_id: regular_user_ids).count
    end

    def total_likes
      regular_user_ids = User.where(role: :user).pluck(:id)
      Like.where(liker_id: regular_user_ids, liked_id: regular_user_ids).count
    end

    def users_today
      User.where(role: :user).where("created_at >= ?", Time.current.beginning_of_day).count
    end

    def matches_today
      regular_user_ids = User.where(role: :user).pluck(:id)
      Match.where(user1_id: regular_user_ids, user2_id: regular_user_ids)
           .where("created_at >= ?", Time.current.beginning_of_day).count
    end

    def gender_breakdown
      counts = User.where(role: :user).group(:gender).count
      OpenStruct.new(
        male: counts["male"] || counts[0] || 0,
        female: counts["female"] || counts[1] || 0,
        other: counts.except("male", "female", 0, 1).values.sum + counts.fetch(nil, 0)
      )
    end

    def most_popular_users(limit:)
      User.where(role: :user)
          .left_joins(:received_likes)
          .group(:id)
          .order("COUNT(likes.id) DESC")
          .limit(limit)
          .select("users.*, COUNT(likes.id) as likes_count")
    end
  end
end
