class Api::V1::Admin::UsersController < Api::V1::BaseController
  before_action :authorize_admin!
  before_action :set_user, only: [ :show, :destroy ]

  def index
    users = User.all
    render_resource(users, serializer: UserSerializer)
  end

  def show
    render_resource(@user, serializer: UserSerializer)
  end

  def create
    user = User.new(user_params)

    if user.save
      render_resource(user, status: :created, serializer: UserSerializer)
    else
      render_error(user.errors.full_messages)
    end
  end

  # def update
  # end

  def destroy
    if @user.destroy
      render json: {
        status: {
          code: 200,
          message: "User has been deleted successfully."
        }
      }, status: :ok
    else
      render_error(user.errors.full_messages)
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(
      :email,
      :password,
      :password_confirmation,
      :username,
      :first_name,
      :last_name,
      :middle_name,
      :birthdate,
      :contact_number,
      :address,
      :gender
    )
  end
end
