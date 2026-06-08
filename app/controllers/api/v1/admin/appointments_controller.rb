class Api::V1::Admin::AppointmentsController < Api::V1::BaseController
  before_action :authorize_admin!
  before_action :set_appointment, only: [ :show, :update ]

  def index
    date = parse_date(params[:date] || Date.today)
    
    return render_error("Invalid date") unless date

    appointments = Appointment.where(
      appointment_date: date,
      clinic_id: params[:clinic_id]
    )

    appointments = appointments.where(status: params[:status]) if params[:status].present?
    
    render_resource(appointments, serializer: AppointmentIndexSerializer)
  end

  def show
    render_resource(@appointment, serializer: AppointmentShowSerializer)
  end

  def update
    if @appointment.update(appointment_params)
      render_resource(@appointment, serializer: AppointmentIndexSerializer)
    else 
      render_error(@appointment.errors.full_messages)
    end
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def parse_date(date)
    return date if date.is_a?(Date)
    Date.parse(date)
  rescue ArgumentError
    nil
  end

  def appointment_params
    params.require(:appointment).permit(:status)
  end
end

