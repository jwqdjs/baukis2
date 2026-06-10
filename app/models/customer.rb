class Customer < ApplicationRecord
  has_secure_password

  has_many :addresses, dependent: :destroy
  has_one :home_address, -> { where(type: 'HomeAddress') }, class_name: 'HomeAddress', autosave: true
  has_one :work_address, -> { where(type: 'WorkAddress') }, class_name: 'WorkAddress', autosave: true
  has_many :phones, dependent: :destroy
  has_many :personal_phones, -> { where(address_id: nil).order(:id) },
           class_name: 'Phone'
  has_many :entries, dependent: :destroy
  has_many :programs, through: :entries

  accepts_nested_attributes_for :home_address, :work_address, reject_if: :all_blank

  before_save do
    if birth_date
      self.birth_year = birth_date.year
      self.birth_month = birth_date.month
      self.birth_mday = birth_date.mday
    end
  end

  validates :email, presence: true, uniqueness: true
  validates :family_name, :given_name, presence: true
  validates :gender, inclusion: { in: %w(male female), allow_blank: true }
end
