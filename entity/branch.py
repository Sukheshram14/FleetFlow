class Branch:
    def __init__(self,branch_id=0,branch_name="",fleet=None):
        self.branch_id = branch_id
        self.branch_name = branch_name 
        self.fleet = fleet

    @property
    def branch_id(self):
        return self._branch_id
    @branch_id.setter
    def branch_id(self,value):
        self._branch_id = value

    @property
    def branch_name(self):
        return self._branch_name
    
    @branch_name.setter
    def branch_name(self,value):
        self._branch_name = value

    @property
    def fleet(self):
        return self._fleet

    @fleet.setter
    def fleet(self,value):
        self._fleet=[] if value is  None else list(value)

    def get_available_vehicles(self):
        return [vehicle for vehicle in self.fleet if vehicle.status == "available"]

    def transfer_vehicle(self,vehicle,to_branch):
        if vehicle not in self.fleet:
            raise ValueError("Vehicle is not in this branch")
        if vehicle.status != "available":
            raise ValueError("Vehicle is not available")
        if vehicle in to_branch.fleet:
            raise ValueError("Vehicle already exists at target branch")
        self.fleet.remove(vehicle)
        to_branch.fleet.append(vehicle)

  

    

    