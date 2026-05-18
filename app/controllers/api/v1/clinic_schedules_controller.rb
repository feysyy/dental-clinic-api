class Api::V1::ClinicSchedulesController < Api::V1::BaseController
  before_action :set_clinic_schedules, only: [:show]

  def index
    clinic_schedules = ClinicSchedule.all
    render_resource(clinic_schedules, serializer: ClinicScheduleSerializer)
  end

  def show
    render_resource(@clinic_schedule, serializer: ClinicScheduleSerializer)
  end

  private

  def set_clinic_schedules
    clinic = Clinic.find(params[:clinic_id])
    @clinic_schedule = clinic.clinic_schedules.find(params[:id])
  end
end