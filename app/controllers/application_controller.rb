class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:account_update, keys: [:profile_text])
    devise_parameter_sanitizer.permit(:sign_up, keys: [:profile_text])
  end

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end
