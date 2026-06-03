class MaintenanceRecordsController < ApplicationController
  before_action :set_maintenance_record, only: [:show, :update, :destroy]

  def index
    records_query = MaintenanceRecord.includes(:equipment).order(performed_at: :desc)

    if params[:equipment_id].present?
      records_query = records_query.where(equipment_id: params[:equipment_id])
    end

    records = records_query.map do |record|
      record.as_json.merge(equipment_name: record.equipment&.name)
    end

    render json: records
  end

  def show
    render json: @maintenance_record.as_json.merge(equipment_name: @maintenance_record.equipment&.name)
  end

  def create
    record = MaintenanceRecord.new(maintenance_record_params)

    if record.save
      render json: record.as_json.merge(equipment_name: record.equipment&.name), status: :created
    else
      render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @maintenance_record.update(maintenance_record_params)
      render json: @maintenance_record.as_json.merge(equipment_name: @maintenance_record.equipment&.name)
    else
      render json: { errors: @maintenance_record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @maintenance_record.destroy
    head :no_content
  end

  private

  def set_maintenance_record
    @maintenance_record = MaintenanceRecord.find(params[:id])
  end

  def maintenance_record_params
    params.require(:maintenance_record).permit(:description, :performed_at, :equipment_id)
  end
end
