class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

   protect_from_forgery with: :exception

  before_action :allow_cross_domain_requests

  private

  def allow_cross_domain_requests
    response.set_header('Access-Control-Allow-Origin', 'http://localhost:3001')
    response.set_header('Access-Control-Allow-Credentials', 'true')
  end
end
