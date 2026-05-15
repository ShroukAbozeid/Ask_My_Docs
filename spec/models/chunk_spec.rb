require 'rails_helper'

RSpec.describe Chunk, type: :model do
  describe 'associations' do
    it { is_expected.to belong_to(:document) }
  end

  describe 'validations' do
    subject { build(:chunk, document: create(:document)) }

    it { is_expected.to validate_presence_of(:content) }
    it { is_expected.to validate_presence_of(:document_id) }

    it 'is valid with proper attributes' do
      expect(subject).to be_valid
    end
  end

  describe 'pgvector embedding support' do
    let(:chunk) { create(:chunk) }

    it 'handles nil embedding' do
      chunk.embedding = nil
      expect(chunk.embedding).to be_nil
    end

    it 'stores embedding as vector' do
      vector = Array.new(1536) { rand }
      chunk.embedding = vector
      chunk.save!

      reloaded = Chunk.find(chunk.id)
      expect(reloaded.embedding).to be_present
    end
  end

  describe 'creation' do
    it 'creates a valid chunk with Faker data' do
      chunk = create(:chunk)
      expect(chunk).to be_persisted
      expect(chunk.content).to be_present
      expect(chunk.document).to be_persisted
    end
  end
end
