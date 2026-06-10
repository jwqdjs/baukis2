class Phone < ApplicationRecord
  belongs_to :customer
  belongs_to :address, optional: true

  before_validation do
    self.number = number&.strip if number
    self.number_for_index = number&.gsub(/\D/, '') if number
  end

  validates :number, presence: true,
                     format: { with: /\A\+?\d+(-\d+)*\z/, allow_blank: true }
end
