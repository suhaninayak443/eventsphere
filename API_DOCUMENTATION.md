# EventSphere API Documentation

## Base URL
```
http://localhost:8000/api/v1
```

## Authentication
All protected endpoints require JWT token in Authorization header:
```
Authorization: Bearer <token>
```

## Endpoints

### Authentication

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "username": "username",
  "password": "password123",
  "full_name": "John Doe",
  "phone": "+1234567890",
  "role": "organizer"  // organizer, provider, admin
}

Response: 200 OK
{
  "access_token": "jwt_token",
  "token_type": "bearer",
  "user": {...}
}
```

#### Login
```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}

Response: 200 OK
{
  "access_token": "jwt_token",
  "token_type": "bearer",
  "user": {...}
}
```

### Events

#### Create Event
```http
POST /events
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Wedding Ceremony",
  "description": "Beautiful wedding event",
  "event_type": "wedding",
  "event_date": "2024-12-31T18:00:00",
  "location": "New York",
  "budget": 50000
}
```

#### Get All Events
```http
GET /events?skip=0&limit=20
Authorization: Bearer <token>
```

#### Get Event by ID
```http
GET /events/{event_id}
Authorization: Bearer <token>
```

### Services

#### Create Service (Provider only)
```http
POST /services
Authorization: Bearer <token>
Content-Type: application/json

{
  "title": "Premium Catering Service",
  "description": "High-quality catering",
  "category": "caterer",
  "price": 5000,
  "location": "New York"
}
```

#### Browse Services
```http
GET /services?category=caterer&location=New York&min_price=1000&max_price=10000
```

#### Get Service by ID
```http
GET /services/{service_id}
```

### Bookings

#### Create Booking
```http
POST /bookings
Authorization: Bearer <token>
Content-Type: application/json

{
  "event_id": 1,
  "service_id": 1,
  "booking_date": "2024-12-31T18:00:00"
}
```

#### Get All Bookings
```http
GET /bookings
Authorization: Bearer <token>
```

#### Cancel Booking
```http
PATCH /bookings/{booking_id}/cancel
Authorization: Bearer <token>
```

### Payments

#### Create Payment Intent
```http
POST /payments/create-payment-intent
Authorization: Bearer <token>
Content-Type: application/json

{
  "booking_id": 1,
  "amount": 5500
}

Response:
{
  "client_secret": "pi_xxx_secret_xxx",
  "payment_id": 1
}
```

### Admin (Admin only)

#### Get Dashboard Stats
```http
GET /admin/dashboard
Authorization: Bearer <token>

Response:
{
  "total_users": 100,
  "total_events": 50,
  "total_services": 200,
  "total_bookings": 75,
  "total_revenue": 150000
}
```

#### Get All Users
```http
GET /admin/users?skip=0&limit=50
Authorization: Bearer <token>
```

#### Toggle User Status
```http
PATCH /admin/users/{user_id}/toggle-status
Authorization: Bearer <token>
```

### WebSocket Chat

#### Connect to Chat
```
ws://localhost:8000/api/v1/chat/ws/{jwt_token}
```

## Error Responses

```json
{
  "detail": "Error message"
}
```

## Status Codes
- 200: Success
- 201: Created
- 400: Bad Request
- 401: Unauthorized
- 403: Forbidden
- 404: Not Found
- 500: Internal Server Error
