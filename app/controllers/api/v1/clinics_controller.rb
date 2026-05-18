class Api::V1::ClinicsController < Api::V1::BaseController
  before_action :set_clinic, only: [ :show ]
  def index
    clinics = Clinic.all
    render_resource(clinics, serializer: ClinicSerializer)
  end

  def show
    render_resource(@clinic, serializer: ClinicSerializer)
  end

  # def create
  #   clinic = Clinic.new(clinic_params)

  #   if clinic.save
  #     render_resource(clinic, status: :created, serializer: ClinicSerializer)
  #   else
  #     render_error(clinic.errors.full_messages)
  #   end
  # end

  # def update
  #   if clinic.update(clinic_params)
  #     render_resource(@clinic, status: :updated, serializer: ClinicSerializer)
  #   else
  #     render_error(@clinic.errors.full_messages)
  #   end
  # end

  # def destroy
  #   if @clinic.destroy
  #     render json: {
  #       status: {
  #         code: 200,
  #         message: "Clinic has been deleted successfully."
  #       }
  #     }, status: :ok
  #   else
  #     render_error(user.errors.full_messages)
  #   end
  # end

  private
  def set_clinic
    @clinic = Clinic.find(params[:id])
  end

  # def clinic_params
  #   params.require(:clinic).permit(:name, :address, :phone_number)
  # end
end
