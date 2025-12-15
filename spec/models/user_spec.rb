require 'rails_helper'


RSpec.describe User, type: :model do
  it "is valid with a name, age, email, password and role" do
    user = User.new(
      name: "Alice",
      age: 12,
      email: "alice+spec@example.com",
      password: "password",
      password_confirmation: "password",
      user_role: :student
    )
    expect(user).to be_valid
  end

  it "is invalid without a role" do
    user = User.new(
      name: "Alice",
      age: 12,
      email: "no-role+spec@example.com",
      password: "password",
      password_confirmation: "password",
      user_role: nil
    )
    expect(user).not_to be_valid
  end
  
  it "can be either a teacher or student" do
    student = User.new(name: "Alice", user_role: :student)
    teacher = User.new(name: "Mr. Smith", user_role: :teacher)
    expect(student.user_role).to eq("student")
    expect(teacher.user_role).to eq("teacher")
  end
end