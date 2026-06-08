class ServiceSerializer
  include JSONAPI::Serializer

  attributes  :id,
              :name,
              :amount,
              :points
end
