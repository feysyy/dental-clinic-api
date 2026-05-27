class AppointmentSerializer
  include JSONAPI::Serializer

  attribute :clinic_id do |appointment|
    appointment.slot.clinic_id
  end
  
  attributes  :id,
              :slot_id,
              :first_name,
              :last_name,
              :contact_number,
              :appointment_date,
              :description,
              :status,
              :reference_code

 
end
