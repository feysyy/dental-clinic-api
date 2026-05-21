class Api::V1::SlotsController < Api::V1::BaseController
  before_action :set_clinic
  before_action :set_slot, only: [:show]

  def index
    slots = @clinic.slots
    render_resource(slots, serializer: SlotSerializer)
  end

  def show
    render_resource(@slot, serializer: SlotSerializer)
  end

  private

  def set_clinic
    @clinic = Clinic.find(params[:clinic_id])
  end

  def set_slot
    @slot = @clinic.slots.find(params[:id])
  end
end 
