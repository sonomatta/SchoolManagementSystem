class AttendanceRecordsController < ApplicationController
  before_action :set_attendance_record, only: %i[show edit update destroy]
  before_action :authenticate_user!
  before_action :ensure_teacher, only: %i[new create edit update destroy]

  def index
    @attendance_records = AttendanceRecord.all.order(date: :desc)
  end

  def show
  end

  def new
    @attendance_record = AttendanceRecord.new
    load_collections
  end

  def edit
    load_collections
  end

  def create
    @attendance_record = AttendanceRecord.new(attendance_record_params)
    if @attendance_record.save
      redirect_to @attendance_record, notice: "Attendance record was successfully created."
    else
      load_collections
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @attendance_record.update(attendance_record_params)
      redirect_to @attendance_record, notice: "Attendance record was successfully updated."
    else
      load_collections
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @attendance_record.destroy
    redirect_to attendance_records_url, notice: "Attendance record was successfully destroyed."
  end

  private

  def set_attendance_record
    @attendance_record = AttendanceRecord.find(params[:id])
  end

  def load_collections
    @students = User.where(user_role: :student).order(:name)
    @courses = if Object.const_defined?("Course")
                 Course.all.order(:name)
               elsif Object.const_defined?("ClassRoom")
                 ClassRoom.all.order(:name)
               else
                 []
               end
  end

  def attendance_record_params
    params.require(:attendance_record).permit(:student_id, :course_id, :date, :status)
  end

  def ensure_teacher
    unless current_user&.teacher?
      redirect_to attendance_records_path, alert: "Only teachers may create attendance records."
    end
  end
end

