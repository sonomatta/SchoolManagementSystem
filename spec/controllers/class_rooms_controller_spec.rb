# spec/controllers/class_rooms_controller_spec.rb
require 'rails_helper'

RSpec.describe ClassRoomsController, type: :controller do
  let(:teacher) { User.create!(name: "Ms. Johnson", email: "ms.johnson+spec@example.com", password: "password", password_confirmation: "password", user_role: :teacher) }
  let(:valid_attributes) { { name: "Algebra", teacher_id: teacher.id } }
  let(:invalid_attributes) { { name: nil } }
  
  describe "GET #index" do
    it "returns a success response" do
      ClassRoom.create! valid_attributes
      get :index
      expect(response).to be_successful
    end
  end
  
  describe "GET #show" do
    it "returns a success response" do
      class_instance = ClassRoom.create! valid_attributes
      get :show, params: { id: class_instance.to_param }
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    context "with valid parameters" do
      it "creates a new ClassRoom" do
        expect {
          post :create, params: { class_room: valid_attributes }
        }.to change(ClassRoom, :count).by(1)
      end
    end
  end
end