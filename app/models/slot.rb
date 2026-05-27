class Slot < ApplicationRecord
  belongs_to :clinic
  has_many :appointments

  enum :day_of_week, {
    sunday: 0,
    monday: 1,
    tuesday: 2,
    wednesday: 3,
    thursday: 4,
    friday: 5,
    saturday: 6
  }

  validates :start_time, :end_time, :capacity_points, :day_of_week, presence: true
end
