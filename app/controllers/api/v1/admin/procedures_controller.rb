class Api::V1::Admin::ProceduresController < Api::V1::BaseController
  before_action :authorize_admin!
  before_action :set_appointment, only: [ :create ]
  def create
    procedure = @appointment.procedures.new(procedure_params)
    if procedure.save
      render_resource(@appointment, status: :created, serializer: AppointmentShowSerializer)
    else
      render_error(procedure.errors.full_messages)
    end
  end
  
  private

  def procedure_params
    params.require(:procedure).permit(:description, :dentist_name, :service_id)
  end

  def set_appointment
    @appointment = Appointment.find(params[:appointment_id])
  end
end