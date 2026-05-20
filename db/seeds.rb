# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end





weekdays = %i[monday tuesday wednesday thursday friday]
saturday = :saturday

## Nakpil branch
Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Julio Nakpil Branch",
  address: "Julio Nakpil Leon St Manila",
  phone_number: "09497025666"
)


## Mabini branch
Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Mabini Branch",
  address: "Mabini St Malate Manila",
  phone_number: "09763881152"
)
