from .vehicle import Vehicle


class Van (Vehicle):
    def __init__(self, vehicle_id=0, plate_number="", mileage=0, status="available",cargo_volume_m3 = 200):
        super().__init__(vehicle_id, plate_number, mileage, status)
        self.cargo_volume_m3 =cargo_volume_m3

    @property
    def cargo_volume_m3(self):
        return self._cargo_volume_m3

    @cargo_volume_m3.setter
    def cargo_volume_m3(self,value):
        if value < 100:
            raise ValueError("Cargo Volume must be atleast 100")
        self._cargo_volume_m3 = value

    def calculate_daily_rate(self):
        return self.cargo_volume_m3 * 40000
    