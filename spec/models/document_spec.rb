require 'rails_helper'

RSpec.describe Document, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:chunks).dependent(:destroy) }
    it { is_expected.to have_one_attached(:file) }
  end

  describe 'validations' do
    subject { build(:document) }

    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_length_of(:title).is_at_least(3) }

    it 'is valid with proper attributes' do
      expect(subject).to be_valid
    end
  end

  describe 'creation' do
    it 'creates a valid document with Faker data' do
      document = create(:document)
      expect(document).to be_persisted
      expect(document.title).to be_present
      expect(document.user).to be_persisted
    end
  end
end
