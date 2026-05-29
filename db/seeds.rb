# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# admin accounts -----------
admin_one = User.new(
  email: "admin_one@gmail.com",
  username: "admin_one",
  password: "123123",
  password_confirmation: "123123",
  birthdate: "1990-03-10",
  first_name: "one",
  last_name: "admin",
  contact_number: "09763881152",
  gender: "male",
  address: "malolos bulacan",
  role: "admin"
)

admin_one.save!

admin_two = User.new(
  email: "admin_two@gmail.com",
  username: "admin_two",
  password: "123123",
  password_confirmation: "123123",
  birthdate: "1990-03-10",
  first_name: "two",
  last_name: "admin",
  contact_number: "09763881152",
  gender: "female",
  address: "malolos bulacan",
  role: "admin"
)

admin_two.save!

# admin accounts ---------------

###################

# clinic ----------------------

## Nakpil branch
nakpil_clinic = Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Julio Nakpil Branch",
  address: "Julio Nakpil Leon St Manila",
  phone_number: "09497025666"
)



## Mabini branch
mabini_clinic = Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Mabini Branch",
  address: "Mabini St Malate Manila",
  phone_number: "09763881152"
)
# clinic -----------------

######################

#slots --------------------------

clinic_days = %i[monday tuesday wednesday thursday friday saturday]

clinic_days.each do |day|
  nakpil_clinic.generate_slots(day)
  mabini_clinic.generate_slots(day)
end

#slots --------------------------

#######################

# services --------------------
services = YAML.safe_load(
  File.read(Rails.root.join("config/services.yml"))
)

services.each do |service_data|
  service = Service.find_or_initialize_by(name: service_data["name"])

  service.update!(
    description: service_data["description"],
    amount: service_data["amount"],
    points: service_data["points"]
  )
end

# services --------------------
