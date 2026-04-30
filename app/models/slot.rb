class Slot < ApplicationRecord
  belongs_to :clinic_schedule
  validates :start_time, :end_time, :capacity_points, presence: true
end
