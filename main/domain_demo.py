from entity import car,van,customer,branch,rental,maintenance_log,invoice
from datetime import date

car_object = car.Car()
van_object = van.Van()
customer_object = customer.Customer()
source_branch_object = branch.Branch(fleet=[car_object])
target_branch_object = branch.Branch(fleet=[car_object])
rental_object = rental.Rental()
maintenance_log_object = maintenance_log.MaintenanceLog()
invoice_object = invoice.Invoice()

vehicle = [car_object,van_object]

for x in vehicle:
    print(x.calculate_daily_rate())

try:
    car_object.record_mileage(-10)
except ValueError as e:
    print("Mileage Rule:",e)

rental_object.start_date = date(2026,12,10)
try:
    rental_object.expected_return_date = date(2026,12,9)
except ValueError as e:
    print("Rental Date Rule:",e)

try:
    maintenance_log_object.cost = -50
except ValueError as e:
    print("Cost Rule:",e)

try:
    customer_object.validate_license()
except ValueError as e:
    print("License Rule:",e)

try:
    source_branch_object.transfer_vehicle(car_object,target_branch_object)
except ValueError as e:
    print("Transfer Rule:",e)


rental_object.expected_return_date = date(2026,12,11)
print("Overdue:",rental_object.is_overdue())
print("Late Fee:",rental_object.calculate_late_fee())

maintenance_log_object.schedule(date(2026,12,20))
print("Service Date:",maintenance_log_object.service_date)

customer_object.license_number = "PY-TEST-001"
customer_object.validate_license()
print("License Valid")


print("Available Count:",len(source_branch_object.get_available_vehicles()))
print("Invoice Total:",invoice_object.calculate_total())

car_object.mark_unavailable()
print("Car Status:",car_object.status)