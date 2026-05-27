class Api::V1::AppointmentsController < Api::V1::BaseController
  # before_action :set_appointment, only: [ :update ]
  # before_action :authorize_admin!, only: [ :index, :update ]

  # def index
  #   appointments = Appointment.where(appointment_date: Date.today)
  #   render_resource(appointments, serializer: AppointmentSerializer)
  # end

  def show
    appointment = Appointment.find_by!(reference_code: params[:reference_code])
    render_resource(appointment, serializer: AppointmentSerializer)
  end

  def create
    appointment = Appointment.new(appointment_params)

    if appointment.save
      render_resource(appointment, status: :created, serializer: AppointmentSerializer)
    else
      render_error(appointment.errors.full_messages)
    end
  end

  # def update
  #   if @appointment.update(appointment_params)
  #     render_resource(@appointment, status: :ok, serializer: AppointmentSerializer)
  #   else
  #     render_error(@appointment.errors.full_messages)
  #   end
  # end

  private

  def appointment_params
    params.require(:appointment).permit(
      :first_name,
      :last_name,
      :contact_number,
      :appointment_date,
      :description,
      :slot_id,
      :status
    )
  end

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end
  
end