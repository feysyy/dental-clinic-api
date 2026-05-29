class Service < ApplicationRecord
  has_many :appointments

  validates :name, :description, :amount, :points, presence: true
end
