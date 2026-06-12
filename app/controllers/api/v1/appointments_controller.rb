class Api::V1::AppointmentsController < Api::V1::BaseController
  before_action :set_appointment, only: [ :show, :destroy ]

  def show
    render_resource(@appointment, serializer: AppointmentShowSerializer)
  end

  def create
    slot = Slot.find(appointment_params[:slot_id]) #used in line-11 gets through request
    appointment = Appointment.new(appointment_params)
    appointment.clinic_id = slot.clinic_id # automatically setting clinic id through slot since slot belongs to clinic

    if appointment.save
      render_resource(appointment, status: :created, serializer: AppointmentIndexSerializer)
    else
      render_error(appointment.errors.full_messages)
    end
  end

  def destroy
    if @appointment.destroy
      head :no_content
    else
      render_error(@appointment.errors.full_messages)
    end
  end

  private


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
    @appointment = Appointment.find_by!(reference_code: params[:reference_code])
  end
  
end