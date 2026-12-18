from datetime import date
from .rental_operations import RentalOperations
class Rental(RentalOperations):
    def __init__(self,rental_id=0,vehicle=None,customer =None,start_date=None,expected_return_date=None,actual_return_date=None):
        self.rental_id = rental_id
        self.vehicle = vehicle
        self.customer = customer
        self.start_date = start_date if start_date is not None else date.today()
        self.expected_return_date = expected_return_date
        self.actual_return_date = actual_return_date

    @property
    def rental_id(self):
        return self._rental_id

    @rental_id.setter
    def rental_id(self,value):
        self._rental_id = value

    @property
    def vehicle(self):
        return self._vehicle
    
    @vehicle.setter
    def vehicle(self,value):
        self._vehicle = value 

    @property
    def customer(self):
        return self._customer

    @customer.setter
    def customer(self,value):
        self._customer = value    

    @property
    def start_date(self):
        return self._start_date

    @start_date.setter
    def start_date(self,value):
        self._start_date = value

    @property
    def expected_return_date(self):
        return self._expected_return_date

    @expected_return_date.setter
    def expected_return_date(self,value):
        if value is not None and value <= self.start_date:
            raise ValueError("Expected date must be after start date")
        self._expected_return_date = value

    @property
    def actual_return_date(self):
        return self._actual_return_date

    @actual_return_date.setter
    def actual_return_date(self,value):
        self._actual_return_date = value

    def close_rental(self,return_date):
        self.actual_return_date  = return_date

    def is_overdue(self):
        return (
            self.actual_return_date is None and 
            self.expected_return_date is not None and self.expected_return_date < date.today())
    


    def calculate_late_fee(self):
        if self.expected_return_date is None:
            return 0
        returned = self.actual_return_date or date.today()
        if returned <= self.expected_return_date:
            return 0
        return (returned - self.expected_return_date).days * 100 
