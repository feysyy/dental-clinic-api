class Api::V1::AppointmentsController < Api::V1::BaseController
  # before_action :set_appointment, only: [ :update ]
  # before_action :authorize_admin!, only: [ :index, :update ]
  # before_action :set_slot, only: [:create]

  # def index
  #   appointments = Appointment.where(appointment_date: Date.today)
  #   render_resource(appointments, serializer: AppointmentSerializer)
  # end

  def show
    appointment = Appointment.find_by!(reference_code: params[:reference_code])
    render_resource(appointment, serializer: AppointmentShowSerializer)
  end

  def create
    # line 17 same as set_slot but since slot will be used on create only
    # better to just add the line here in line 19
    slot = Slot.find(appointment_params[:slot_id])
    appointment = Appointment.new(appointment_params)
    # Since slot already has clinic id we will use it to assign clinic id
    # to appointmnet using slot.clinic_id
    # same to {appointment.clinic = slot.clinic} on line 25
    appointment.clinic_id = slot.clinic_id

    if appointment.save
      render_resource(appointment, status: :created, serializer: AppointmentIndexSerializer)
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

  # def set_slot
  #   @slot = Slot.find(appointment_params[:slot_id])
  # end

  def appointment_params
    params.require(:appointment).permit(
      :first_name,
      :last_name,
      :contact_number,
      :appointment_date,
      :description,
      :slot_id,
      :service_id,
      :status
    )
  end

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end
  
end