class CalendarsController < ApplicationController
  before_action :authenticate_user!

  def show
    @start_date = parse_start_date
    @stool_records = current_user.stool_records.in_calendar_month(@start_date)
  end

  private

  # URLの start_date を日付に変換する。変換できない値のときは今日（今月）にする
  def parse_start_date
    Date.parse(params[:start_date].to_s)
  rescue Date::Error
    Date.current
  end
end
