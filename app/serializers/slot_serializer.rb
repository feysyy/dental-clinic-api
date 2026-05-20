class SlotSerializer
  include JSONAPI::Serializer
  attribute :clinic_id do |slot|
    slot.clinic_schedule.clinic_id
  end

  attribute :day_of_week do |slot|
    slot.clinic_schedule.day_of_week
  end
  attributes  :id,
              :clinic_schedule_id,
              :start_time,
              :end_time,
              :capacity_points
end
