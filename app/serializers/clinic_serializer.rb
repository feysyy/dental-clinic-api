class ClinicSerializer
  include JSONAPI::Serializer
  attributes  :id,
              :name,
              :address,
              :phone_number
end
