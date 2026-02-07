module Mutations
  class SendMessage < BaseMutation
    argument :match_id, ID, required: true
    argument :content, String, required: true

    field :message, Types::MessageType, null: true
    field :errors, [ String ], null: false

    def resolve(match_id:, content:)
      current_user = context[:current_user]

      unless current_user
        return { message: nil, errors: [ "You must be logged in" ] }
      end

      match = Match.find_by(id: match_id)

      unless match
        return { message: nil, errors: [ "Match not found" ] }
      end

      # Verify user is part of this match
      unless match.user1_id == current_user.id || match.user2_id == current_user.id
        return { message: nil, errors: [ "You are not part of this match" ] }
      end

      message = Message.new(
        match: match,
        sender: current_user,
        content: content,
        read: false
      )

      if message.save
        { message: message, errors: [] }
      else
        { message: nil, errors: message.errors.full_messages }
      end
    end
  end
end
