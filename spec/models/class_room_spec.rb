require 'rails_helper'

RSpec.describe ClassRoom, type: :model do
  it "is valid with a name and teacher" do
    teacher = User.create!(name: "Ms. Johnson", email: "ms.johnson+spec@example.com", password: "password", password_confirmation: "password", user_role: :teacher)
    class_instance = ClassRoom.new(name: "Algebra", user: teacher)
    expect(class_instance).to be_valid
  end

  it "is invalid without a name" do
    class_instance = ClassRoom.new(name: nil)
    expect(class_instance).not_to be_valid
  end

  it "belongs to a teacher (User association)" do
    association = described_class.reflect_on_association(:user)
    expect(association.macro).to eq :belongs_to
  end

  it "has many students through class_students" do
    association = described_class.reflect_on_association(:students)
    expect(association.macro).to eq :has_many
  end
end
