FactoryBot.define do
  factory :audit_log do
    community { nil }
    actor_user { nil }
    action { "MyString" }
    entity_type { "MyString" }
    entity_id { "" }
    before { "" }
    after { "" }
    reason { "MyText" }
    created_at { "2026-05-27 05:50:13" }
  end
end
