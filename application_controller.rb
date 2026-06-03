class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  private

  def not_found(exception)
    resource_name = exception.model&.constantize&.name || "Record"
    render json: { error: "#{resource_name} not found" }, status: :not_found
  end
end
