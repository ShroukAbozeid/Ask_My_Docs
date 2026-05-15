FactoryBot.define do
  factory :chunk do
    document
    content { Faker::Lorem.paragraphs(number: 5).join("\n\n") }
    embedding { nil } # Will be populated later with actual embeddings
  end
end
