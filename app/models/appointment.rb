class Appointment < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :slot
  belongs_to :clinic
  belongs_to :service
  has_many :procedures

  enum :status, {
    pending: 0,
    done: 1,
    cancelled: 2
  }

  before_validation :generate_reference_code, on: :create
  validate :slot_capacity

  validates :first_name, :last_name, :appointment_date, presence: true
  validates :contact_number,
            presence: true, format: { with: /\A09\d{9}\z/,
            message: "must be a valid 11-digit PH number starting with 09" }
  validates :reference_code, presence: true, uniqueness: true

  def generate_reference_code
    loop do
      self.reference_code = SecureRandom.hex(4).upcase
      break unless Appointment.exists?(reference_code: reference_code)
    end
  end

  private

  def slot_capacity
    max_capacity = 3
    used_points = 
      Appointment.where(slot: slot, appointment_date: appointment_date)
      .joins(:service)
      .sum("services.points")

    if used_points + service.points > max_capacity
      errors.add(:slot, "is full")
    end
  end
  
end
