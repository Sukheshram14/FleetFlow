from abc import ABC , abstractmethod
class RentalOperations(ABC):

    @abstractmethod
    def close_rental(self,return_date):
        pass

    @abstractmethod
    def is_overdue(self):
        pass

    @abstractmethod
    def calculate_late_fee(self):
        pass
    
    