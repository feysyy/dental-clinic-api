# Dental Clinic Appointment API

A Ruby on Rails REST API for managing dental clinic appointments, services, schedules, and procedures.

The API supports:

* Public appointment booking

* Patient appointment tracking

* Administrator appointment management

* Procedure recording

* JWT authentication

---

## Technologies
* Ruby on Rails 8

* PostgreSQL

* Devise

* Devise JWT

* JSONAPI Serializer

* Rack CORS

* Dotenv

---

## Gems Used
* gem "rack-cors"

* gem "devise"

* gem "devise-jwt"

* gem "jsonapi-serializer"

* gem "dotenv", groups: [:development, :test]

------

## Authentication
Authentication is handled using Devise and Devise JWT.

Protected endpoints require:

Authorization: Bearer <jwt_token>

---

## API Routes

### Authentication
POST /api/v1/signup 
POST /api/v1/login 
DELETE /api/v1/logout

### Public Routes
Clinics:
GET /api/v1/clinics 
GET /api/v1/clinics/:id

Clinic Slots:
GET /api/v1/clinics/:clinic_id/slots 
GET /api/v1/clinics/:clinic_id/slots/:id

Services:
GET /api/v1/services

Appointments:
GET /api/v1/appointments 
POST /api/v1/appointments 
GET /api/v1/appointments/:reference_code 
DELETE /api/v1/appointments/:reference_code


### User Routes
Authentication Required

GET /api/v1/user/appointments 
GET /api/v1/user/appointments/:id

### Admin Routes
Authentication Required

Users:
GET    /api/v1/admin/users
GET    /api/v1/admin/users/:id
POST   /api/v1/admin/users
DELETE /api/v1/admin/users/:id

Appointments:
GET   /api/v1/admin/appointments
GET   /api/v1/admin/appointments/:id
PATCH /api/v1/admin/appointments/:id

Procedures:
POST /api/v1/admin/appointments/:appointment_id/procedures


### Future Improvements
* Email notifications

* SMS reminders

* Online payments

* Appointment confirmation

* Cancelled appointment demerit system

* Deposit system for appointment reservation


### Admin accounts
Admin 1:
  email: admin_one@gmail.com
  password: 123123

Admin 2:
  email: admin_two@gmail.com
  password: 123123
