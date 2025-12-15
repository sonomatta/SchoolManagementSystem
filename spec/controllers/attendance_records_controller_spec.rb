require 'rails_helper'

RSpec.describe AttendanceRecordsController, type: :controller do
  let(:teacher) { User.create!(name: "Ms. Johnson", email: "ms.johnson+spec@example.com", password: "password", password_confirmation: "password", user_role: :teacher) }
  let(:student) { User.create!(name: "Alice", email: "alice+spec@example.com", password: "password", password_confirmation: "password", user_role: :student) }
  let(:class_room) { ClassRoom.create!(name: "Biology", teacher_id: teacher.id) }
  let(:valid_attributes) { { student_id: student.id, course_id: class_room.id, date: Date.today, status: :present } }
  let(:invalid_attributes) { { student_id: nil, date: Date.today, status: :present } }

  before do
    sign_in teacher
  end

  describe "GET #index" do
    it "returns a success response" do
      AttendanceRecord.create! valid_attributes
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #show" do
    it "returns a success response" do
      record = AttendanceRecord.create! valid_attributes
      get :show, params: { id: record.to_param }
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a success response" do
      get :new
      expect(response).to be_successful
    end

    it "denies access to non-teachers" do
      sign_out teacher
      sign_in student
      get :new
      expect(response).to redirect_to(attendance_records_path)
    end
  end

  describe "POST #create" do
    context "with valid parameters" do
      it "creates a new AttendanceRecord" do
        expect {
          post :create, params: { attendance_record: valid_attributes }
        }.to change(AttendanceRecord, :count).by(1)
      end

      it "redirects to the created attendance record" do
        post :create, params: { attendance_record: valid_attributes }
        expect(response).to redirect_to(AttendanceRecord.last)
      end
    end

    context "with invalid parameters" do
      it "does not create a new AttendanceRecord" do
        expect {
          post :create, params: { attendance_record: invalid_attributes }
        }.not_to change(AttendanceRecord, :count)
      end

      it "renders the new template" do
        post :create, params: { attendance_record: invalid_attributes }
        expect(response).to render_template(:new)
      end
    end
  end

  describe "GET #edit" do
    it "denies access to non-teachers" do
      record = AttendanceRecord.create! valid_attributes
      sign_out teacher
      sign_in student
      get :edit, params: { id: record.to_param }
      expect(response).to redirect_to(attendance_records_path)
    end
  end

  describe "DELETE #destroy" do
    it "destroys the requested attendance record" do
      record = AttendanceRecord.create! valid_attributes
      expect {
        delete :destroy, params: { id: record.to_param }
      }.to change(AttendanceRecord, :count).by(-1)
    end

    it "denies access to non-teachers" do
      record = AttendanceRecord.create! valid_attributes
      sign_out teacher
      sign_in student
      delete :destroy, params: { id: record.to_param }
      expect(response).to redirect_to(attendance_records_path)
    end
  end
end
