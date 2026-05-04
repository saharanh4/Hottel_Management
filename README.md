# Hotel Reservation System using Apache Cassandra

## Overview

This project is a simple Hotel Reservation System built using:

- Apache Cassandra (Database)
- Python (Backend)
- Flask (API)
- Streamlit (Frontend)
- Docker (Cassandra deployment)

The system demonstrates how a NoSQL database like Cassandra can be used to build a scalable reservation system without using joins.

---

## Features

- Search hotels by city
- View points of interest near a hotel
- Create reservations
- Automatic guest creation (no manual ID input)
- Simple frontend interface

---

## Technologies Used

| Component | Technology |
|----------|-----------|
Database | Apache Cassandra |
Backend | Python + Flask |
Frontend | Streamlit |
Deployment | Docker |
Query Language | CQL |

---

## Project Structure
hotel-cassandra-app/

backend/
app.py
hotel_service.py

frontend/
app.py

database/
schema.cql
seed_data.cql

.env
requirements.txt
README.md


---

## Database Design

The database is designed using Cassandra's query-based modeling approach.

### Tables

- hotel
- guest
- room
- reservation
- amenity
- room_to_amenity
- point_of_interest
- hotel_to_poi

Mapping tables are used instead of joins.

---

## Setup Instructions

### 1. Start Cassandra

docker start cassandra

### 2. Create Schema
docker exec -i cassandra cqlsh < database/schema.cql

### 3. Insert Seed Data
docker exec -i cassandra cqlsh < database/seed_data.cql

### 4. Activate Virtual Environment
source .venv/bin/activate

### 5. Install Dependencies
pip install -r requirements.txt

### 6. Run Backend
python backend/app.py
API runs at:
http://127.0.0.1:5000

### 7. Run Frontend
streamlit run frontend/app.py
App runs at:
http://localhost:8501

### API Endpoints
#### Get Hotels by City
GET /hotels?city=Delhi

#### Get POIs by Hotel
GET /pois/<hotel_id>

#### Create Reservation
POST /reservation

#### Request Body:
{
  "guest_name": "John Doe",
  "guest_email": "john@example.com",
  "room_id": "R1",
  "start_date": "2026-04-01",
  "end_date": "2026-04-05"
}

### How It Works
- User searches hotels by city
- System fetches hotels from Cassandra
- User selects a hotel and views nearby places
- User enters booking details
- Backend:
    - generates guest ID
    - inserts guest into database
    - creates reservation
- Confirmation is returned

### Key Concepts Used
- NoSQL data modeling
- Denormalization
- Mapping tables instead of joins
- REST API integration
- Full-stack interaction
### Limitations
- No authentication system
- No availability check (double booking possible)
- Static data
- Basic UI
### Future Improvements
- Room availability checking
- Cancel reservation feature
- User login system
- Improved UI design
- Docker-based full deployment
