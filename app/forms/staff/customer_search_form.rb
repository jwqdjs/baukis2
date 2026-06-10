module Staff
  class CustomerSearchForm
    include ActiveModel::Model

    attr_accessor :birth_year, :birth_month, :birth_mday
    attr_accessor :gender
    attr_accessor :address_type, :province, :city

    def search
      results = Customer.all
      results = results.where(birth_year: birth_year) if birth_year.present?
      results = results.where(birth_month: birth_month) if birth_month.present?
      results = results.where(birth_mday: birth_mday) if birth_mday.present?
      results = results.where(gender: gender) if gender.present?

      if province.present?
        address_table = Address.arel_table
        condition = address_table[:province].eq(province)
        condition = condition.and(address_table[:city].eq(city)) if city.present?
        if address_type == 'home'
          results = results.joins(:home_address).where(condition)
        elsif address_type == 'work'
          results = results.joins(:work_address).where(condition)
        else
          results = results.joins(:addresses).where(condition).distinct
        end
      end

      results.order(:family_name, :given_name)
    end
  end
end
