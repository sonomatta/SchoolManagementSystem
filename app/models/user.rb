class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :class_students 
  has_many :class_rooms, through: :class_students
  has_many :teaching_classes, foreign_key: :teacher_id, class_name: "ClassRoom", dependent: :destroy

  # Role Management
  enum :user_role, { student: 0, teacher: 1, admin: 2 }

  # Additional validations
  validates :user_role, presence: true, inclusion: { in: user_roles.keys }
end
