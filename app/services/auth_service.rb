class AuthService
  SECRET_KEY = ENV.fetch('JWT_SECRET_KEY')

  def self.encode(payload)
    payload[:exp] = 7.days.from_now.to_i
    JWT.encode(payload, SECRET_KEY, 'HS256')
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
    decoded.first.with_indifferent_access
  rescue JWT::DecodeError, JWT::ExpiredSignature
    nil
  end

  def self.authenticate(email:, password:)
    user = User.find_by(email: email.downcase)
    return nil unless user&.authenticate(password)
    
    token = encode(user_id: user.id)
    { user: user, token: token }
  end

  def self.current_user_from_token(token)
    return nil if token.blank?
    
    payload = decode(token)
    return nil unless payload
    
    User.find_by(id: payload[:user_id])
  end
end