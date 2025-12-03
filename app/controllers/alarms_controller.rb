class AlarmsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def index
    @alarms = Alarm.all
    render json: @alarms
  end

  def create
    @alarm = Alarm.new(alarm_params)
    if @alarm.save
      render json: @alarm, status: :created
    else
      render json: @alarm.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @alarm = Alarm.find(params[:id])
    @alarm.destroy
    head :no_content
  end

  private

  def alarm_params
    params.require(:alarm).permit(:time, :label, :enabled)
  end
end
