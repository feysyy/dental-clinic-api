class SlotSerializer
  include JSONAPI::Serializer

  attributes  :id,
              :clinic_id,
              :day_of_week,
              :start_time,
              :end_time,
              :capacity_points
end
