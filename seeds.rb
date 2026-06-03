# Create 4 categories
computing = Category.create!(name: "Computing")
optics = Category.create!(name: "Optics")
networking = Category.create!(name: "Networking")
electronics = Category.create!(name: "Electronics")

# Create 8 equipment items spread across all categories with different statuses
equipment_items = [
  { name: "Dell XPS Laptop", serial_number: "LAP-001", status: "available", category: computing },
  { name: "MacBook Pro", serial_number: "LAP-002", status: "in_use", category: computing },
  { name: "Zeiss Microscope", serial_number: "MIC-042", status: "available", category: optics },
  { name: "Leica Binoculars", serial_number: "OPT-007", status: "maintenance", category: optics },
  { name: "Cisco Router", serial_number: "NET-101", status: "available", category: networking },
  { name: "TP-Link Switch", serial_number: "NET-202", status: "in_use", category: networking },
  { name: "Arduino Uno Kit", serial_number: "ARD-999", status: "available", category: electronics },
  { name: "Raspberry Pi 4", serial_number: "ELE-015", status: "in_use", category: electronics }
]

created_equipment = equipment_items.map { |attrs| Equipment.create!(attrs) }

# Create 5 maintenance records spread across at least 3 different equipment items
MaintenanceRecord.create!(
  description: "Replaced thermal paste and cleaned cooling fans",
  performed_at: Time.new(2024, 5, 15, 10, 30),
  equipment: created_equipment[1]  # MacBook Pro
)

MaintenanceRecord.create!(
  description: "Calibrated lenses and cleaned eyepieces",
  performed_at: Time.new(2024, 4, 20, 14, 0),
  equipment: created_equipment[2]  # Zeiss Microscope
)

MaintenanceRecord.create!(
  description: "Firmware update and security patch applied",
  performed_at: Time.new(2024, 6, 1, 9, 0),
  equipment: created_equipment[4]  # Cisco Router
)

MaintenanceRecord.create!(
  description: "Replaced worn rubber grips on focus wheel",
  performed_at: Time.new(2024, 3, 10, 11, 15),
  equipment: created_equipment[2]  # Zeiss Microscope
)

MaintenanceRecord.create!(
  description: "USB port replacement and board inspection",
  performed_at: Time.new(2024, 5, 28, 16, 45),
  equipment: created_equipment[7]  # Raspberry Pi 4
)

puts "Seed data created successfully!"
puts "  Categories: #{Category.count}"
puts "  Equipment: #{Equipment.count}"
puts "  Maintenance Records: #{MaintenanceRecord.count}"
