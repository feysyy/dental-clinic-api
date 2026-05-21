class Api::V1::ClinicsController < Api::V1::BaseController
  before_action :set_clinic, only: [ :show ]
  
  def index
    clinics = Clinic.all
    render_resource(clinics, serializer: ClinicSerializer)
  end

  def show
    render_resource(@clinic, serializer: ClinicSerializer)
  end

  private

  def set_clinic
    @clinic = Clinic.find(params[:id])
  end
end
