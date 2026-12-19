E2B.configure do |config|
  config.api_key = Rails.app.creds.require(:e2b)
  config.api_url = 'https://api.ap-guangzhou.tencentags.com/'
  config.domain = 'ap-guangzhou.tencentags.com'
end
