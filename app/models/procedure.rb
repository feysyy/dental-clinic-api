class Procedure < ApplicationRecord
  belongs_to :appointment
  belongs_to :service
end
