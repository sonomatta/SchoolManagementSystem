teacher = User.find_or_create_by!(email: "ms.johnson@example.com") do |u|
	u.name = "Ms. Johnson"
	u.password = "password"
	u.password_confirmation = "password"
	u.user_role = 1
end

biology_class = ClassRoom.find_or_create_by!(name: "Biology") do |c|
	c.user = teacher
end

student = User.find_or_create_by!(email: "alice@example.com") do |u|
	u.name = "Alice"
	u.age = 14
	u.password = "password"
	u.password_confirmation = "password"
	u.user_role = 0
end

ClassStudent.find_or_create_by!(class_room: biology_class, user: student)