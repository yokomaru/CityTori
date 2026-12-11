module GoogleLoginHelper
  def mock_google_auth(user)
    OmniAuth.config.test_mode = true
    OmniAuth.config.mock_auth[:google_oauth2] =
      OmniAuth::AuthHash.new(
        provider: user.provider,
        uid: user.uid
      )
  end

  module Request
    include GoogleLoginHelper

    def log_in(user)
      mock_google_auth(user)
      get '/auth/google_oauth2/callback'
    end
  end

  module System
    include GoogleLoginHelper

    def log_in(user)
      mock_google_auth(user)
      visit '/auth/google_oauth2/callback'
    end
  end
end
