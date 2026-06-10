module ErrorHandler
  extend ActiveSupport::Concern

  included do
    rescue_from StandardError, with: :internal_server_error
    rescue_from ActiveRecord::RecordNotFound, with: :not_found
    rescue_from ActionController::RoutingError, with: :not_found
    rescue_from ActionController::ParameterMissing, with: :bad_request
  end

  private

  def not_found
    render file: Rails.root.join("public/404.html"), status: 404, layout: false
  end

  def bad_request
    render file: Rails.root.join("public/400.html"), status: 400, layout: false
  end

  def internal_server_error
    render file: Rails.root.join("public/500.html"), status: 500, layout: false
  end
end
