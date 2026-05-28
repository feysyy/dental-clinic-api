class Clinic < ApplicationRecord
  has_many :slots, dependent: :destroy
  has_many :appointments, dependent: :destroy

  validates :name, :address, presence: true
  validates :phone_number,
            presence: true, format: { with: /\A09\d{9}\z/,
            message: "must be a valid 11-digit PH number starting with 09" }

  def generate_slots(day, slot_duration = 60)
    return if slots.where(day_of_week: day).exists?
    open_time = Time.zone.parse("07:00")
    
    close_time =  
      if day == :saturday
        Time.zone.parse("13:00")
      else
        Time.zone.parse("17:00")
      end
    current_time = open_time

    while current_time < close_time
      slots.create!(
        day_of_week: day,
        start_time: current_time,
        end_time: current_time + slot_duration.minutes
      )

      current_time += slot_duration.minutes
    end
  end
end
