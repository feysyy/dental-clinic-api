class ClinicScheduleSerializer
  include JSONAPI::Serializer
  attributes  :id,
              :clinic_id,
              :day_of_week,
              :open_time,
              :close_time
end
