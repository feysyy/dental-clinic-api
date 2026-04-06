class ClinicSchedule < ApplicationRecord
  belongs_to :clinic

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
end
