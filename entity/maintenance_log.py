from datetime import date

class MaintenanceLog:
    def __init__(self,log_id=0,vehicle=None,service_date=None,cost=0):
        self.log_id = log_id
        self.vehicle = vehicle
        self.service_date = service_date if service_date is not None else date.today()
        self.cost = cost


    @property
    def log_id(self):
        return self._log_id

    @log_id.setter
    def log_id(self,value):
        self._log_id = value

    @property
    def vehicle(self):
        return self._vehicle

    @vehicle.setter
    def vehicle(self,value):
        self._vehicle = value

    @property
    def service_date(self):
        return self._service_date

    @service_date.setter
    def service_date(self,value):
        self._service_date = value


    @property
    def cost(self):
        return self._cost

    @cost.setter
    def cost(self,value):
        if isinstance(value,bool)or not isinstance(value,(int, float)) or value < 0:
            raise ValueError("Cost must be non-negative value")
        self._cost = value

    def schedule(self,service_date):
        self.service_date = service_date