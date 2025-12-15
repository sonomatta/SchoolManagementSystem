class AttendanceRecord < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :course, class_name: "ClassRoom", optional: true

  enum :status, { present: 0, absent: 1, late: 2, excused: 3 }

  validates :date, presence: true
  validates :status, presence: true
  validates :student_id, presence: true
end