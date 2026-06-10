class StaffMember < ApplicationRecord
  has_secure_password

  has_many :staff_events, dependent: :destroy
  has_many :programs, foreign_key: :registrant_id, dependent: :restrict_with_error

  EMAIL_FORMAT = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i

  before_validation do
    self.email = email&.strip&.downcase if email
  end

  validates :email, presence: true, uniqueness: true, format: { with: EMAIL_FORMAT, message: :invalid }
  validates :family_name, :given_name, presence: true
end
