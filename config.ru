# This file is used by Rack-based servers to start the application.

require_relative 'config/environment'

#ActiveSupport::Ractors.unshareable_proc_action = :raise
#Rails.application.ractorize! if ENV['RACTORIZE'] == '1'

run Rails.application
Rails.application.load_server
