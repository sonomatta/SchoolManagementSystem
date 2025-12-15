class ClassRoom < ApplicationRecord
  belongs_to :user, foreign_key: 'teacher_id', class_name: "User"
  has_many :class_students
  has_many :students, through: :class_students, source: :user
  validates :name, presence: true
end