class UserSerializer
  include JSONAPI::Serializer
  attributes :id,
             :email,
             :username,
             :first_name,
             :last_name,
             :middle_name,
             :birthdate,
             :contact_number,
             :address,
             :role,
             :gender,
             :created_at,
             :updated_at
end
