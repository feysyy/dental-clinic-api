# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
nakpil_clinic = Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Julio Nakpil Branch",
  address: "Julio Nakpil Leon St Manila",
  phone_number: "09497025666"
)


mabini_clinic = Clinic.find_or_create_by!(
  name: "Samon-Sy Dental Clinic Mabini Branch",
  address: "Mabini St Malate Manila",
  phone_number: "09763881152"
)



weekdays = %i[monday tuesday wednesday thursday friday]
saturday = :saturday

## Nakpil branch
weekdays.each do |day|
  schedule = ClinicSchedule.find_or_create_by!(
    clinic: nakpil_clinic,
    day_of_week: day
  ) do |s|
    s.open_time = "7:00"
    s.close_time = "17:00"
  end

  schedule.generate_slots
end

nakpil_sat_sched = ClinicSchedule.find_or_create_by!(clinic: nakpil_clinic, day_of_week: saturday) do |schedule|
  schedule.open_time = "7:00"
  schedule.close_time = "13:00"
end

nakpil_sat_sched.generate_slots
## Mabini branch

weekdays.each do |day|
  schedule = ClinicSchedule.find_or_create_by!(
    clinic: mabini_clinic,
    day_of_week: day
  ) do |s|
    s.open_time = "7:00"
    s.close_time = "17:00"
  end

  schedule.generate_slots
end

mabini_sat_sched = ClinicSchedule.find_or_create_by!(clinic: mabini_clinic, day_of_week: saturday) do |schedule|
  schedule.open_time = "7:00"
  schedule.close_time = "13:00"
end

mabini_sat_sched.generate_slots