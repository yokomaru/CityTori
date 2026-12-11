FactoryBot.define do
  factory :user do
    provider { 'google_oauth2' }
    uid { SecureRandom.uuid }
  end
end
