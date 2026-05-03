USE hotel_app;

-- Hotel Table Seed Data
INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H1','Grand Plaza','9876543210','MG Road','Delhi','DL','110001');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H2','City Inn','9123456780','Connaught Place','Delhi','DL','110001');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H3','Lake View Hotel','9988776655','Lake Road','Udaipur','RJ','313001');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H4','Desert Palace','9812345678','Station Road','Jaisalmer','RJ','345001');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H5','Beach Resort','9898989898','Calangute Beach','Goa','GA','403516');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H6','Tech Park Suites','9001234567','Whitefield','Bangalore','KA','560066');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H7','Garden Residency','9012345678','Banjara Hills','Hyderabad','TS','500034');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H8','Metro Stay','9090909090','Park Street','Kolkata','WB','700016');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H9','Mountain Retreat','9888777666','Mall Road','Shimla','HP','171001');

INSERT INTO hotel (hotel_id, name, phone, address, city, state, zip)
VALUES ('H10','Royal Residency','9871204567','Civil Lines','Jaipur','RJ','302006');

-- Guest Table seed data
INSERT INTO guest (guest_id, name, email)
VALUES ('G1','Rahul Sharma','rahul@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G2','Priya Singh','priya@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G3','Amit Verma','amit@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G4','Neha Kapoor','neha@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G5','Arjun Mehta','arjun@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G6','Sneha Gupta','sneha@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G7','Vikram Patel','vikram@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G8','Riya Malhotra','riya@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G9','Karan Shah','karan@email.com');

INSERT INTO guest (guest_id, name, email)
VALUES ('G10','Ananya Joshi','ananya@email.com');

--Amenity Table Seed Data
INSERT INTO amenity (amenity_id, name) VALUES ('A1','WiFi');
INSERT INTO amenity (amenity_id, name) VALUES ('A2','Television');
INSERT INTO amenity (amenity_id, name) VALUES ('A3','Air Conditioning');
INSERT INTO amenity (amenity_id, name) VALUES ('A4','Mini Bar');
INSERT INTO amenity (amenity_id, name) VALUES ('A5','Room Service');
INSERT INTO amenity (amenity_id, name) VALUES ('A6','Coffee Maker');
INSERT INTO amenity (amenity_id, name) VALUES ('A7','Hot Tub');
INSERT INTO amenity (amenity_id, name) VALUES ('A8','Gym');
INSERT INTO amenity (amenity_id, name) VALUES ('A9','Swimming Pool');
INSERT INTO amenity (amenity_id, name) VALUES ('A10','Parking');
--Point Of Interest Table Seed Data

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P1','India Gate','War memorial');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P2','Red Fort','Historic fort');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P3','City Palace','Udaipur palace');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P4','Jaisalmer Fort','Desert fort');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P5','Calangute Beach','Goa beach');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P6','Cubbon Park','Bangalore park');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P7','Charminar','Hyderabad monument');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P8','Victoria Memorial','Kolkata landmark');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P9','Mall Road','Shimla tourist area');

INSERT INTO point_of_interest (poi_id, name, description)
VALUES ('P10','Hawa Mahal','Jaipur palace');

-- These Tables take entries from other tables so we pull data from other tables or our primary tables
-- Room Seed Data
INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H1','R1',101,3500);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H2','R2',102,3600);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H3','R3',201,4000);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H4','R4',202,4200);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H5','R5',301,3800);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H6','R6',401,4500);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H7','R7',501,5000);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H8','R8',601,4700);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H9','R9',701,3200);

INSERT INTO room (hotel_id, room_id, room_number, rate)
VALUES ('H10','R10',801,3900);

--Hotel To Poi Seed Data
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H1','P1');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H2','P2');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H3','P3');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H4','P4');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H5','P5');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H6','P6');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H7','P7');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H8','P8');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H9','P9');
INSERT INTO hotel_to_poi (hotel_id, poi_id) VALUES ('H10','P10');

--Room To Amenity Seed Data

INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R1','A1');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R2','A2');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R3','A3');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R4','A4');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R5','A5');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R6','A6');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R7','A7');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R8','A8');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R9','A9');
INSERT INTO room_to_amenity (room_id, amenity_id) VALUES ('R10','A10');

--Reservation Seed Data
INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G1','R1','2026-04-01','2026-04-05');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G2','R2','2026-04-03','2026-04-07');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G3','R3','2026-04-05','2026-04-08');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G4','R4','2026-04-10','2026-04-12');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G5','R5','2026-04-11','2026-04-15');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G6','R6','2026-04-15','2026-04-18');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G7','R7','2026-04-18','2026-04-20');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G8','R8','2026-04-20','2026-04-23');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G9','R9','2026-04-25','2026-04-27');

INSERT INTO reservation (guest_id, room_id, start_date, end_date)
VALUES ('G10','R10','2026-04-28','2026-05-02');