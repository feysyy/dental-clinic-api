class Api::V1::SlotsController < Api::V1::BaseController
  before_action :set_clinic_schedule
  before_action :set_slot, only: [:show]

  def index
    slots = @clinic_schedule.slots
    render_resource(slots, serializer: SlotSerializer)
  end

  def show
    render_resource(@slot, serializer: SlotSerializer)
  end

  private

  def set_clinic_schedule
    @clinic_schedule = ClinicSchedule.find(params[:clinic_schedule_id])
  end

  def set_slot
    @slot = @clinic_schedule.slots.find(params[:id])
  end

end 