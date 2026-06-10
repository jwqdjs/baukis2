class Admin::StaffEventsController < Admin::Base
  def index
    @staff_member = StaffMember.find(params[:staff_member_id]) if params[:staff_member_id]
    @events = if @staff_member
                @staff_member.staff_events.order(occurred_at: :desc).limit(50)
              else
                StaffEvent.order(occurred_at: :desc).limit(50)
              end
  end
end
