class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  # enums
  enum :role, { user: 0, admin: 1 }
  enum :gender, { male: 0, female: 1, others: 2 }

  # validations
  validates :username, uniqueness: { case_sensitive: false }
  validates :first_name, :last_name, :birthdate, :address, presence: true
  validates :role, inclusion: { in: roles.keys }
  validates :gender, inclusion: { in: genders.keys }
  validates :contact_number,
            presence: true, 
            uniqueness: { message: "has already been taken" },
            format: { with: /\A09\d{9}\z/,
            message: "must be a valid 11-digit PH number starting with 09" }
end
