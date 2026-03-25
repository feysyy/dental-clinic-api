class Api::V1::BaseController < ApplicationController
  def render_resource(resource, status: :ok, serializer: nil)
    payload = serializer ? serializer.new(resource).serializable_hash : resource
    render json: payload, status: status
  end

  def render_error(errors, status: :unprocessable_entity)
    render json: { errors: errors }, status: status
  end
end
