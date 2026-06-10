require 'rails_helper'

RSpec.describe '职员登录' do
  before do
    StaffMember.create!(
      email: 'test@example.com',
      family_name: '测试',
      given_name: '用户',
      family_name_kana: 'テスト',
      given_name_kana: 'ユーザ',
      password: 'password',
      password_confirmation: 'password',
      start_date: Date.today
    )
  end

  it '使用正确的邮箱和密码可以登录' do
    visit '/staff/session/new'
    fill_in '邮箱', with: 'test@example.com'
    fill_in '密码', with: 'password'
    click_button '登录'
    expect(page).to have_content '职员首页'
  end

  it '使用错误的密码登录失败' do
    visit '/staff/session/new'
    fill_in '邮箱', with: 'test@example.com'
    fill_in '密码', with: 'wrong'
    click_button '登录'
    expect(page).to have_no_content '职员首页'
  end
end
