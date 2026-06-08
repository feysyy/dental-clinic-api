class AppointmentShowSerializer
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
              :clinic_id,
              :first_name,
              :last_name,
              :contact_number,
              :appointment_date,
              :description,
              :status,
              :reference_code
            
  attribute :procedures do |appointment|
    appointment.procedures.map do |procedure|
      {
        id: procedure.id,
        appointment_id: procedure.appointment_id,
        dentist_name: procedure.dentist_name,
        description: procedure.description,
        amount: procedure.service.amount
      }
    end
  end

  attribute :total_amount do |appointment|
    appointment.procedures.sum { |procedure| procedure.service.amount }
  end
end
