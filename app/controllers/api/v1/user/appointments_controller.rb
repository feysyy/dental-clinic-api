class Api::V1::User::AppointmentsController < Api::V1::BaseController
  before_action :authenticate_user!, only: [ :index, :show ]
  def index
    appointments = current_user.appointments
    render_resource(appointments, serializer: AppointmentIndexSerializer)
  end


  def show
    appointment = current_user.appointments.find(params[:id])
    render_resource(appointment, serializer: AppointmentShowSerializer)
  end
end