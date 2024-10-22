Hcaptcha.configure do |config|
  config.site_key = Rails.application.credentials.dig(:hcaptcha, :site_key)
  config.secret_key = Rails.application.credentials.dig(:hcaptcha, :secret_key)

  # optional, default value = https://hcaptcha.com/siteverify
  # config.verify_url = 'VERIFY_URL'

  # optional, default value = https://hcaptcha.com/1/api.js
  # config.api_script_url = 'API_SCRIPT_URL'
end
