class MaintenanceRecord < ApplicationRecord
  belongs_to :equipment

  validates :description, presence: true
  validates :performed_at, presence: true
  validates :equipment_id, presence: true
  validate :equipment_exists
  validate :performed_at_cannot_be_in_the_future

  private

  def equipment_exists
    return if equipment_id.blank?
    unless Equipment.exists?(equipment_id)
      errors.add(:equipment_id, "must reference an existing equipment")
    end
  end

  def performed_at_cannot_be_in_the_future
    return if performed_at.blank?
    if performed_at > Time.current
      errors.add(:performed_at, "cannot be in the future")
    end
  end
end
