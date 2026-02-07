# Script to create an admin user
# Run with: rails runner scripts/create_admin.rb
# Or paste the content in rails console

admin = User.create!(
  email: "admin@matchpoint.com",
  password: "admin123456",
  first_name: "Admin",
  last_name: "User",
  birthdate: Date.new(1990, 1, 1),
  gender: :male,
  sexual_orientation: :straight,
  gender_interest: :interested_in_both,
  country: "Philippines",
  city: "Manila",
  role: :admin
)

puts "=" * 50
puts "✅ Admin user created successfully!"
puts "=" * 50
puts ""
puts "  Email:    #{admin.email}"
puts "  Password: admin123456"
puts "  Role:     #{admin.role}"
puts "  ID:       #{admin.id}"
puts ""
puts "=" * 50
