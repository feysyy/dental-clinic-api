class Service < ApplicationRecord
  has_many :appointments
  has_many :procedure
  validates :name, :amount, :points, presence: true
end
