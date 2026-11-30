class ApplicationController < ActionController::API
  include Knock::Authenticable

  rescue_from CustomError, with: :handle_custom_error

  private

  def handle_custom_error(exception)
    render json: {
        error: exception.error,
        message: exception.message,
        status: exception.status
    }, status: exception.status
  end
end
