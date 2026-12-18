from abc import ABC,abstractmethod

class Vehicle(ABC):
    def __init__(self,vehicle_id=0,plate_number="",mileage=0,status="available"):
        self._vehicle_id = vehicle_id
        self._plate_number = plate_number
        self._mileage = mileage
        self._status = status


    @property
    def vehicle_id(self):
        return self._vehicle_id

    @vehicle_id.setter
    def vehicle_id(self,value):
        self._vehicle_id = value

    @property
    def plate_number(self):
        return self._plate_number

    @plate_number.setter
    def plate_number(self,value):
        self._plate_number=value

    @property
    def mileage(self):
        return self._mileage

    @mileage.setter
    def mileage(self,value):
        if value<self._mileage:
            raise ValueError("Mileage Cant be decreased")
        self._mileage = value

    @property
    def status(self):
        return self._status
    
    @status.setter
    def status(self,value):
        if value not in  ("available","unavailable"):
            raise ValueError ("Unknown Status")
        self._status = value

    def mark_unavailable(self):
        self.status = "unavailable"

    def record_mileage(self,km):
        self.mileage = self.mileage + km

    @abstractmethod
    def calculate_daily_rate(self):
        pass