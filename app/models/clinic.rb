class Clinic < ApplicationRecord
  has_many :clinic_schedules
  has_many :slots, through: :clinic_schedules

  validates :name, :address, presence: true
  validates :phone_number,
            presence: true, format: { with: /\A09\d{9}\z/,
            message: "must be a valid 11-digit PH number starting with 09" }
end
