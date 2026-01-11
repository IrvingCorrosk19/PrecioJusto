from datetime import date
from pydantic import BaseModel, Field

class PriceIn(BaseModel):
    product_name: str = Field(min_length=1)
    price: float = Field(gt=0)
    supermarket: str = Field(min_length=1)
    zone: str = Field(min_length=1)
    observed_at: date

