from .vehicle import Vehicle


class Car(Vehicle):
    def __init__(self, vehicle_id=0, plate_number="", mileage=0, status="available",seating_capacity = 5):
        super().__init__(vehicle_id, plate_number, mileage, status)
        self.seating_capacity = seating_capacity


    @property
    def seating_capacity(self):
        return self._seating_capacity

    @seating_capacity.setter
    def seating_capacity(self,value):
        if value<2:
            raise ValueError ("Seating Capacity must be atleast 2")
        self._seating_capacity = value

    def calculate_daily_rate(self):
        return self._seating_capacity * 500

    