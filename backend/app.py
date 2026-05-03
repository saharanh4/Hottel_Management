import os
from flask import Flask, request, jsonify
from dotenv import load_dotenv
from hotel_service import HotelService


# Load environment variables
load_dotenv()


# Read configuration
HOST = os.getenv("FLASK_HOST", "127.0.0.1")
PORT = int(os.getenv("FLASK_PORT", 5000))


# Initialize app
app = Flask(__name__)

service = HotelService()


# -----------------------------------
# API 1: Get hotels by city
# -----------------------------------
@app.route("/hotels", methods=["GET"])
def get_hotels():

    city = request.args.get("city")

    if not city:
        return jsonify({"error": "city parameter required"}), 400

    hotels = service.get_hotels_by_city(city)

    return jsonify(hotels)


# -----------------------------------
# API 2: Get POIs near hotel
# -----------------------------------
@app.route("/pois/<hotel_id>", methods=["GET"])
def get_pois(hotel_id):

    pois = service.get_poi_by_hotel(hotel_id)

    return jsonify(pois)


# -----------------------------------
# API 3: Create reservation
# -----------------------------------
@app.route("/reservation", methods=["POST"])
def create_reservation():

    data = request.json

    guest_name = data.get("guest_name")
    guest_email = data.get("guest_email")
    room_id = data.get("room_id")
    start_date = data.get("start_date")
    end_date = data.get("end_date")

    if not all([guest_name, guest_email, room_id, start_date, end_date]):
        return jsonify({"error": "missing fields"}), 400


    # ----------- ADD THIS BLOCK (guest creation) -----------
    import uuid

    guest_id = "G" + str(uuid.uuid4())[:6]

    service.session.execute(
        "INSERT INTO guest (guest_id, name, email) VALUES (%s, %s, %s)",
        (guest_id, guest_name, guest_email)
    )
    # ------------------------------------------------------


    # ----------- KEEP / UPDATE THIS BLOCK ------------------
    result = service.create_reservation(
        guest_id,
        room_id,
        start_date,
        end_date
    )
    # ------------------------------------------------------


    return jsonify(result)


# -----------------------------------
# Run server
# -----------------------------------
if __name__ == "__main__":
    app.run(host=HOST, port=PORT, debug=True)