class CreateClinicSchedulesSerializer
  include JSONAPI::Serializer
  attributes  :id,
              :day_of_week,
              :open_time,
              :close_time
end
