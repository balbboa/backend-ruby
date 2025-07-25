require 'rails_helper'

RSpec.describe "Users", type: :request do
  describe "POST /api/v1/signup" do
    it "creates a new user" do
      post '/api/v1/signup', params: { user: { email: 'test@test.com', password: 'password', password_confirmation: 'password' } }
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["message"]).to eq("Signed up successfully.")
    end
  end

  describe "POST /api/v1/login" do
    let(:user) { FactoryBot.create(:user) }

    it "logs in a user" do
      post '/api/v1/login', params: { user: { email: user.email, password: user.password } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to have_key("token")
    end
  end

  describe "GET /api/v1/me" do
    let(:user) { FactoryBot.create(:user) }

    it "returns the current user" do
      post '/api/v1/login', params: { user: { email: user.email, password: user.password } }
      token = JSON.parse(response.body)["token"]
      get '/api/v1/me', headers: { "Authorization" => "Bearer #{token}" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["email"]).to eq(user.email)
    end

    it "returns an error without a token" do
      get '/api/v1/me'
      expect(response).to have_http_status(:unauthorized)
    end
  end
end