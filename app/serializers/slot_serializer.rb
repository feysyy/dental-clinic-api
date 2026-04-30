class SlotSerializer
  include JSONAPI::Serializer
  attributes  :id,
              :start_time,
              :end_time,
              :capacity_points
end
