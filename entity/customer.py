class Customer:
    def __init__(self,customer_id=0,first_name="",last_name="",license_number=""):
        self.customer_id = customer_id
        self.first_name = first_name
        self.last_name = last_name
        self.license_number = license_number


    @property
    def customer_id(self):
        return self._customer_id

    @customer_id.setter
    def customer_id(self,value):
        self._customer_id = value

    @property
    def first_name(self):
        return self._first_name
    
    @first_name.setter
    def first_name(self,value):
        self._first_name = value

    @property
    def last_name(self):
        return self._last_name
    
    @last_name.setter
    def last_name(self,value):
        self._last_name = value

    @property
    def license_number(self):
        return self._license_number
    
    @license_number.setter
    def license_number(self,value):
        self._license_number = "" if value is None else str(value).strip()
    def validate_license(self):
        if not self._license_number:
            raise ValueError("license Number can't be empty")
        return True
