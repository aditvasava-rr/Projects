# yourapp/urls.py
from django.urls import path
from .views import cars_view, delete_car

urlpatterns = [
    path("cars/", cars_view),
    path("cars/<int:car_id>/", delete_car),
]
