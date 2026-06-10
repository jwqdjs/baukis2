class Address < ApplicationRecord
  belongs_to :customer
  has_many :phones, -> { order(:id) }, dependent: :destroy

  validates :postal_code, :province, :city, :district, presence: true
end
