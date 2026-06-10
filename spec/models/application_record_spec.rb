require 'rails_helper'

RSpec.describe ApplicationRecord do
    it '数据库连接正常' do
        expect(ActiveRecord::Base.connection.active?).to be true
    end
end
