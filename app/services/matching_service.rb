class MatchingService
  def self.process_like(liker:, liked:)
    # 1. Create the Like record
    like = Like.create!(liker: liker, liked: liked)

    # 2. Check if mutual like exists
    mutual = Like.exists?(liker: liked, liked: liker)

    if mutual
      # 3. Create Match (ensure user1_id < user2_id to prevent duplicates)
      user1_id = [ liker.id, liked.id ].min
      user2_id = [ liker.id, liked.id ].max

      match = Match.find_or_create_by!(user1_id: user1_id, user2_id: user2_id)
      { matched: true, match: match }
    else
      { matched: false, match: nil }
    end
  rescue ActiveRecord::RecordInvalid => e
    { matched: false, match: nil, error: e.message }
  end
end
