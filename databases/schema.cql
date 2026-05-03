USE hotel_app;

CREATE TABLE hotel (
hotel_id TEXT PRIMARY KEY,
name TEXT,
phone TEXT,
address TEXT,
city TEXT,
state TEXT,
zip TEXT
);

CREATE TABLE room (
hotel_id TEXT,
room_id TEXT,
room_number INT,
rate DECIMAL,
PRIMARY KEY (hotel_id, room_id)
);

CREATE TABLE guest (
guest_id TEXT PRIMARY KEY,
name TEXT,
email TEXT
);

CREATE TABLE reservation (
guest_id TEXT,
room_id TEXT,
start_date DATE,
end_date DATE,
PRIMARY KEY (room_id, start_date, guest_id)
);

CREATE TABLE amenity (
amenity_id TEXT PRIMARY KEY,
name TEXT
);

CREATE TABLE room_to_amenity (
room_id TEXT,
amenity_id TEXT,
PRIMARY KEY (room_id, amenity_id)
);

CREATE TABLE point_of_interest (
poi_id TEXT PRIMARY KEY,
name TEXT,
description TEXT
);

CREATE TABLE hotel_to_poi (
hotel_id TEXT,
poi_id TEXT,
PRIMARY KEY (hotel_id, poi_id)
);

