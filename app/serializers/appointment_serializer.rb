class AppointmentSerializer
  include JSONAPI::Serializer

  # attribute :clinic_id do |appointment|
  #   appointment.slot.clinic_id
  # end
  # 
  attribute :service do |appointment|
  {
    id: appointment.service.id,
    name: appointment.service.name,
    amount: appointment.service.amount,
    points: appointment.service.points
  }
end
  
  attributes  :id,
              :slot_id,
              # :service_id,
              :clinic_id,
              :first_name,
              :last_name,
              :contact_number,
              :appointment_date,
              :description,
              :status,
              :reference_code

 
end
