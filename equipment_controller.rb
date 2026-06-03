class EquipmentController < ApplicationController
  before_action :set_equipment, only: [:show, :update, :destroy]

  def index
    equipment_query = Equipment.includes(:category).order(:name)

    if params[:status].present?
      equipment_query = equipment_query.where(status: params[:status])
    end

    equipment_list = equipment_query.map do |item|
      item.as_json.merge(category_name: item.category&.name)
    end

    render json: equipment_list
  end

  def show
    render json: @equipment.as_json(
      include: {
        category: { only: [:id, :name] },
        maintenance_records: { order: { performed_at: :desc } }
      }
    )
  end

  def create
    equipment = Equipment.new(equipment_params)

    if equipment.save
      render json: equipment.as_json.merge(category_name: equipment.category&.name), status: :created
    else
      render json: { errors: equipment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @equipment.update(equipment_params)
      render json: @equipment.as_json.merge(category_name: @equipment.category&.name)
    else
      render json: { errors: @equipment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @equipment.destroy
    head :no_content
  end

  private

  def set_equipment
    @equipment = Equipment.find(params[:id])
  end

  def equipment_params
    params.require(:equipment).permit(:name, :serial_number, :status, :category_id)
  end
end
