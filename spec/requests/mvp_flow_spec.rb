require "rails_helper"

RSpec.describe "MVP flow", type: :request do
  it "creates community, user, character, session, and grants rewards" do
    headers = api_token_header

    post "/users",
         params: { user: { discord_user_id: "u1", username: "user1" } },
         headers: headers
    expect(response).to have_http_status(:created)
    user_id = JSON.parse(response.body).fetch("id")

    post "/communities",
         params: {
           community: {
             discord_guild_id: "g1",
             name: "Guild",
             default_timezone: "America/Sao_Paulo",
             xp_policy: "standard",
             reward_policy: "fixed_by_level"
           }
         },
         headers: headers
    expect(response).to have_http_status(:created)
    community_id = JSON.parse(response.body).fetch("id")

    community = Community.find(community_id)
    community.xp_progression_rules.create!(level: 1, required_total_xp: 0, is_active: true)
    community.xp_progression_rules.create!(level: 2, required_total_xp: 300, is_active: true)
    community.reward_bands.create!(min_level: 1, max_level: 4, base_xp: 100, base_gold: 10, is_active: true)

    post "/communities/#{community_id}/characters",
         params: { user_id: user_id, character: { name: "Eldrar", status: "active" } },
         headers: headers
    expect(response).to have_http_status(:created)
    character_id = JSON.parse(response.body).fetch("id")

    post "/communities/#{community_id}/sessions",
         params: {
           session: {
             title: "One Shot",
             dm_discord_user_id: "u1",
             scheduled_start_at: Time.current.iso8601,
             max_players: 5
           }
         },
         headers: headers
    expect(response).to have_http_status(:created)
    session_id = JSON.parse(response.body).fetch("id")

    post "/communities/#{community_id}/sessions/#{session_id}/participants",
         params: { participant: { character_id: character_id, user_id: user_id, attendance_status: "present" } },
         headers: headers
    expect(response).to have_http_status(:created)

    post "/communities/#{community_id}/sessions/#{session_id}/complete",
         headers: headers
    expect(response).to have_http_status(:ok)

    post "/communities/#{community_id}/sessions/#{session_id}/rewards/grant",
         params: {
           grant: {
             actor_discord_user_id: "u1",
             reason: "Conclusão",
             rewards: [{ character_id: character_id, xp_amount: 100, gold_amount: 10 }]
           }
         },
         headers: headers.merge("Idempotency-Key" => "k1")
    expect(response).to have_http_status(:created)

    # Idempotent replay
    post "/communities/#{community_id}/sessions/#{session_id}/rewards/grant",
         params: {
           grant: {
             actor_discord_user_id: "u1",
             reason: "Conclusão",
             rewards: [{ character_id: character_id, xp_amount: 100, gold_amount: 10 }]
           }
         },
         headers: headers.merge("Idempotency-Key" => "k1")
    expect(response).to have_http_status(:created).or have_http_status(:ok)

    character = Character.find(character_id)
    expect(character.current_xp).to eq(100)
    expect(character.current_gold.to_i).to eq(10)
  end
end

