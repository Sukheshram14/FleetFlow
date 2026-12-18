from datetime import date

class Invoice:
    def __init__(self,invoice_id=0,rental=None,total_amount = 0,late_fee = 0,issued_date=None):
        self.invoice_id = invoice_id
        self.rental = rental
        self.total_amount = total_amount
        self.late_fee = late_fee
        self.issued_date = issued_date if issued_date is not None else date.today()

    @property
    def invoice_id(self):
        return self._invoice_id

    @invoice_id.setter
    def invoice_id(self,value):
        self._invoice_id = value

    @property
    def rental(self):
        return self._rental

    @rental.setter
    def rental(self,value):
        self._rental = value

    @property
    def total_amount(self):
        return self._total_amount

    @total_amount.setter
    def total_amount(self,value):
        if isinstance(value,bool) or not isinstance(value,(int,float)) or value<0:
            raise ValueError("Amount must be non-negative number")
        self._total_amount = value

    @property
    def late_fee(self):
        return self._late_fee

    @late_fee.setter
    def late_fee(self,value):
        if isinstance(value,bool) or not isinstance(value,(int,float)) or value<0:
            raise ValueError("Fees must be non-negative number")
        self._late_fee = value

    @property
    def issued_date(self):
        return self._issued_date

    @issued_date.setter
    def issued_date(self,value):
        self._issued_date = value

    def calculate_total(self):
        return self.total_amount + self.late_fee