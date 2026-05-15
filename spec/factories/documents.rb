FactoryBot.define do
  factory :document do
    association :user
    title { Faker::Lorem.sentence(word_count: 4) }
    description { Faker::Lorem.paragraph(sentence_count: 3) }
    file { Rack::Test::UploadedFile.new(Rails.root.join("spec/fixtures/sample.txt"), "text/plain") }
  end
end
