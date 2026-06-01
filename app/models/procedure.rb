class Procedure < ApplicationRecord
  belongs_to :appointment

  validates :description, :dentist_name, presence: true
end
