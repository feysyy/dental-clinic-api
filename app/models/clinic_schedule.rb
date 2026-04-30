class ClinicSchedule < ApplicationRecord
  belongs_to :clinic
  has_many :slots

  enum :day_of_week, {
    sunday: 0,
    monday: 1,
    tuesday: 2,
    wednesday: 3,
    thursday: 4,
    friday: 5,
    saturday: 6
  }

  validates :open_time, :close_time, presence: true
  validates :day_of_week, uniqueness: { scope: :clinic_id }

  def generate_slots(slot_duration = 60)
    return if slots.exists?

    current_time = open_time

    while current_time < close_time
      slots.create!(
        start_time: current_time,
        end_time: current_time + slot_duration.minutes
      )
      
      current_time += slot_duration.minutes
    end
  end
end
7