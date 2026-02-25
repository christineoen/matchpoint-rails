# Create admin user
admin = User.find_or_create_by!(email_address: "admin@example.com") do |u|
  u.password = "password"
  u.first_name = "Admin"
  u.last_name = "User"
end

# Create a sample club
club = Club.find_or_create_by!(slug: "riverside-tennis") do |c|
  c.name = "Riverside Tennis Club"
end

# Make admin an admin of the club
Membership.find_or_create_by!(user: admin, club: club) do |m|
  m.role = :admin
end

# Grade levels (higher rank = stronger)
grade_data = [
  { name: "Grade 5", rank: 1 },
  { name: "Grade 4", rank: 2 },
  { name: "Grade 3", rank: 3 },
  { name: "Grade 2", rank: 4 },
  { name: "Grade 1", rank: 5 }
]

grade_levels = grade_data.map do |data|
  GradeLevel.find_or_create_by!(club: club, rank: data[:rank]) do |gl|
    gl.name = data[:name]
  end
end

# Courts
court_data = [
  { name: "1", surface: "grass", position: 1 },
  { name: "2", surface: "grass", position: 2 },
  { name: "3", surface: "hard", position: 3 },
  { name: "4", surface: "hard", position: 4 }
]

court_data.each do |data|
  Court.find_or_create_by!(club: club, name: data[:name]) do |c|
    c.surface = data[:surface]
    c.position = data[:position]
  end
end

# Players
player_data = [
  { first_name: "James",    last_name: "Wilson",    gender: :male,   grade_rank: 5, plus_minus: :plus },
  { first_name: "Sarah",    last_name: "Chen",      gender: :female, grade_rank: 5, plus_minus: :neutral },
  { first_name: "Michael",  last_name: "Brown",     gender: :male,   grade_rank: 4, plus_minus: :neutral },
  { first_name: "Emma",     last_name: "Taylor",    gender: :female, grade_rank: 4, plus_minus: :minus },
  { first_name: "David",    last_name: "Lee",       gender: :male,   grade_rank: 3, plus_minus: :plus },
  { first_name: "Lisa",     last_name: "Anderson",  gender: :female, grade_rank: 3, plus_minus: :neutral },
  { first_name: "Robert",   last_name: "Martinez",  gender: :male,   grade_rank: 3, plus_minus: :minus },
  { first_name: "Jennifer", last_name: "Davis",     gender: :female, grade_rank: 2, plus_minus: :neutral },
  { first_name: "Thomas",   last_name: "Garcia",    gender: :male,   grade_rank: 2, plus_minus: :plus },
  { first_name: "Amy",      last_name: "Robinson",  gender: :female, grade_rank: 1, plus_minus: :neutral },
  { first_name: "Chris",    last_name: "Thompson",  gender: :male,   grade_rank: 1, plus_minus: :neutral },
  { first_name: "Rachel",   last_name: "White",     gender: :female, grade_rank: 1, plus_minus: :plus }
]

grade_by_rank = grade_levels.index_by(&:rank)

player_data.each do |data|
  Player.find_or_create_by!(club: club, first_name: data[:first_name], last_name: data[:last_name]) do |p|
    p.gender = data[:gender]
    p.grade_level = grade_by_rank[data[:grade_rank]]
    p.plus_minus = data[:plus_minus]
  end
end

puts "Seeded: #{Club.count} club, #{User.count} user, #{GradeLevel.count} grade levels, #{Court.count} courts, #{Player.count} players"
