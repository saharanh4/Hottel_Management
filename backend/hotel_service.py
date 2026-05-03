import os
from cassandra.cluster import Cluster
from dotenv import load_dotenv


load_dotenv()


class HotelService:

    def __init__(self):

        cassandra_host = os.getenv("CASSANDRA_HOST")
        cassandra_keyspace = os.getenv("CASSANDRA_KEYSPACE")

        self.cluster = Cluster([cassandra_host])
        self.session = self.cluster.connect(cassandra_keyspace)

    # -------------------------------
    # Query 3: Search hotels by city
    # -------------------------------
    def get_hotels_by_city(self, city):

        query = "SELECT * FROM hotel WHERE city=%s"
        rows = self.session.execute(query, (city,))

        hotels = []

        for row in rows:
            hotels.append({
                "hotel_id": row.hotel_id,
                "name": row.name,
                "phone": row.phone,
                "address": row.address,
                "city": row.city,
                "state": row.state,
                "zip": row.zip
            })

        return hotels


    # ---------------------------------------
    # Query 4: Get POIs near selected hotel
    # ---------------------------------------
    def get_poi_by_hotel(self, hotel_id):

        query = "SELECT poi_id FROM hotel_to_poi WHERE hotel_id=%s"
        poi_ids = self.session.execute(query, (hotel_id,))

        pois = []

        for row in poi_ids:

            poi_query = "SELECT * FROM point_of_interest WHERE poi_id=%s"
            poi_result = self.session.execute(poi_query, (row.poi_id,))

            for poi in poi_result:
                pois.append({
                    "poi_id": poi.poi_id,
                    "name": poi.name,
                    "description": poi.description
                })

        return pois


    # ---------------------------------------
    # Query 5: Create reservation
    # ---------------------------------------
    def create_reservation(self, guest_id, room_id, start_date, end_date):

        query = """
        INSERT INTO reservation (guest_id, room_id, start_date, end_date)
        VALUES (%s, %s, %s, %s)
        """

        self.session.execute(
            query,
            (guest_id, room_id, start_date, end_date)
        )

        return {
            "status": "success",
            "message": "Reservation created successfully"
        }


# ---------------------------------------
# Manual test block
# ---------------------------------------
if __name__ == "__main__":

    service = HotelService()

    print("\nHotels in Delhi:\n")
    hotels = service.get_hotels_by_city("Delhi")
    for hotel in hotels:
        print(hotel)

    print("\nPOIs near hotel H1:\n")
    pois = service.get_poi_by_hotel("H1")
    for poi in pois:
        print(poi)

    print("\nCreating reservation:\n")
    result = service.create_reservation(
        "G1",
        "R1",
        "2026-05-01",
        "2026-05-05"
    )

    print(result)