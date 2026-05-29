class ServiceSerializer
  include JSONAPI::Serializer

  attributes  :id,
              :name,
              :description,
              :amount,
              :points
end
