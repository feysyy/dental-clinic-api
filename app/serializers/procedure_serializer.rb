class ProcedureSerializer
  include JSONAPI::Serializer
  attributes  :id,
              :appointment_id,
              :dentist_name,
              :description
end
