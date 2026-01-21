from django.shortcuts import render

# Create your views here.

# yourapp/views.py
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from django.db import connection
from .models import Cars
import json

@csrf_exempt
def cars_view(request):
    if request.method == "GET":
        cars = list(
            Cars.objects.all().values(
                "car_id", "brand", "model", "year", "price", "is_available"
            )
        )
        return JsonResponse(cars, safe=False)

    if request.method == "POST":
        data = json.loads(request.body)

        car = Cars.objects.create(
            brand=data["brand"],
            model=data["model"],
            year=data["year"],
            price=data["price"],
            is_available=data.get("is_available", True)
        )

        return JsonResponse({"car_id": car.car_id}, status=201)

@csrf_exempt
def delete_car(request, car_id):
    if request.method != "DELETE":
        return JsonResponse(
            {"error": "Only DELETE method allowed"},
            status=405
        )

    try:
        with connection.cursor() as cursor:
            cursor.execute(
                "DELETE FROM cars WHERE car_id = %s",
                [car_id]
            )

            if cursor.rowcount == 0:
                return JsonResponse(
                    {"message": "Car not found"},
                    status=404
                )

        return JsonResponse(
            {"message": f"Car with id {car_id} deleted successfully"},
            status=200
        )

    except Exception as e:
        return JsonResponse(
            {"error": str(e)},
            status=500
        )
