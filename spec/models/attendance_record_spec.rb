require 'rails_helper'

RSpec.describe AttendanceRecord, type: :model do
  let(:student) { User.create!(name: "Alice", email: "alice+spec@example.com", password: "password", password_confirmation: "password", user_role: :student) }
  let(:teacher) { User.create!(name: "Ms. Johnson", email: "ms.johnson+spec@example.com", password: "password", password_confirmation: "password", user_role: :teacher) }
  let(:class_room) { ClassRoom.create!(name: "Biology", teacher_id: teacher.id) }

  it "is valid with a student, course, date, and status" do
    record = AttendanceRecord.new(student_id: student.id, course_id: class_room.id, date: Date.today, status: :present)
    expect(record).to be_valid
  end

  it "is invalid without a date" do
    record = AttendanceRecord.new(student_id: student.id, course_id: class_room.id, date: nil, status: :present)
    expect(record).not_to be_valid
  end

  it "is invalid without a status" do
    record = AttendanceRecord.new(student_id: student.id, course_id: class_room.id, date: Date.today, status: nil)
    expect(record).not_to be_valid
  end

  it "is invalid without a student_id" do
    record = AttendanceRecord.new(student_id: nil, course_id: class_room.id, date: Date.today, status: :present)
    expect(record).not_to be_valid
  end

  it "belongs to a student (User association)" do
    association = described_class.reflect_on_association(:student)
    expect(association.macro).to eq :belongs_to
  end

  it "belongs to a course" do
    association = described_class.reflect_on_association(:course)
    expect(association.macro).to eq :belongs_to
  end

  it "has valid status enum values" do
    expect(AttendanceRecord.statuses.keys).to include("present", "absent", "late", "excused")
  end
end
