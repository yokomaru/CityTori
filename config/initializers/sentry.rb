# frozen_string_literal: true

Sentry.init do |config|
  config.dsn = Rails.application.credentials.dig(:sentry, :dsn)
  config.breadcrumbs_logger = []
  config.enabled_environments = %w[production]
  config.data_collection.user_info = false
  config.data_collection.http_bodies = []
end
