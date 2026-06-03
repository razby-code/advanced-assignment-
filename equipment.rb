class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  validates :name, presence: true
  validates :serial_number, presence: true, uniqueness: true
  validates :status, presence: true, inclusion: { in: %w[available in_use maintenance] }
  validates :category_id, presence: true
  validate :category_exists
  validate :name_must_be_real
  validate :serial_number_format

  private

  def category_exists
    return if category_id.blank?
    unless Category.exists?(category_id)
      errors.add(:category_id, "must reference an existing category")
    end
  end

  def name_must_be_real
    return if name.blank?
    if name.length < 3
      errors.add(:name, "must be at least 3 characters")
      return
    end
    unless name.match?(/[a-zA-Z]/)
      errors.add(:name, "must contain at least one letter")
    end
  end

  def serial_number_format
    return if serial_number.blank?
    unless serial_number.match?(/\A[A-Z]{3}-\d{3}\z/)
      errors.add(:serial_number, "must match format XXX-NNN (three uppercase letters, a dash, three digits)")
    end
  end
end
