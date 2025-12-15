# spec/models/class_student_spec.rb
require 'rails_helper'

RSpec.describe ClassStudent, type: :model do
  it "belongs to a class room" do
    association = described_class.reflect_on_association(:class)
    expect(association.macro).to eq :belongs_to
  end
  
  it "belongs to a user" do
    association = described_class.reflect_on_association(:user)
    expect(association.macro).to eq :belongs_to
  end
end