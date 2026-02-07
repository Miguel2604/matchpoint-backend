module Types
  class MatchType < Types::BaseObject
    field :id, ID, null: false
    field :user1, Types::UserType, null: false
    field :user2, Types::UserType, null: false
    field :messages, [Types::MessageType], null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false

    # Get the other user (not the current user)
    field :other_user, Types::UserType, null: false

    def other_user
      current_user = context[:current_user]
      object.other_user(current_user)
    end
  end
end