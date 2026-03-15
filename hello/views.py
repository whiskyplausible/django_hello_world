from django.db import connection
from django.http import JsonResponse


def home(request):
    """Hello world view that verifies PostgreSQL connectivity."""
    with connection.cursor() as cursor:
        cursor.execute("SELECT 1 AS one, current_database() AS db, current_user AS user")
        row = cursor.fetchone()
    return JsonResponse({
        "message": "Hello, World!",
        "database": {
            "connected": True,
            "database": row[1],
            "user": row[2],
        },
    })
