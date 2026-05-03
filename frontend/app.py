import streamlit as st
import requests

BASE_URL = "http://127.0.0.1:5000"


st.title("Hotel Reservation App")


# -------------------------
# Search Hotels by City
# -------------------------
st.header("Search Hotels by City")

city = st.text_input("Enter city name")

if st.button("Search Hotels"):

    response = requests.get(f"{BASE_URL}/hotels?city={city}")

    if response.status_code == 200:
        hotels = response.json()

        for hotel in hotels:
            st.write(hotel)

    else:
        st.error("Error retrieving hotels")


# -------------------------
# View POIs near Hotel
# -------------------------
st.header("View Point of Interest near Hotel")

hotel_id = st.text_input("Enter hotel ID")

if st.button("Get POIs"):

    response = requests.get(f"{BASE_URL}/pois/{hotel_id}")

    if response.status_code == 200:
        pois = response.json()

        for poi in pois:
            st.write(poi)

    else:
        st.error("Error retrieving POIs")


# -------------------------
# Create Reservation
# -------------------------
st.header("Create Reservation")

guest_id = st.text_input("Guest ID")
room_id = st.text_input("Room ID")
start_date = st.text_input("Start Date (YYYY-MM-DD)")
end_date = st.text_input("End Date (YYYY-MM-DD)")

if st.button("Create Reservation"):

    payload = {
        "guest_id": guest_id,
        "room_id": room_id,
        "start_date": start_date,
        "end_date": end_date
    }

    response = requests.post(
        f"{BASE_URL}/reservation",
        json=payload
    )

    if response.status_code == 200:
        st.success("Reservation created successfully")

    else:
        st.error("Failed to create reservation")