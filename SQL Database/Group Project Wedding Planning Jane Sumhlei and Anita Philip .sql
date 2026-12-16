--Wedding Planning Script

--Drop tables for multiple runs
DROP TABLE VendorBooking CASCADE CONSTRAINTS;
DROP TABLE Vendor CASCADE CONSTRAINTS;
DROP TABLE Wedding CASCADE CONSTRAINTS;
DROP TABLE Venue CASCADE CONSTRAINTS;
DROP SEQUENCE Venue_seq; 
DROP TABLE Planner CASCADE CONSTRAINTS;
DROP SEQUENCE Planner_seq;
DROP TABLE Client CASCADE CONSTRAINTS;
DROP SEQUENCE Client_seq;

--Create Client Table
CREATE TABLE Client
(client_id NUMBER (8),
firstname VARCHAR2(45) NOT NULL,
lastname VARCHAR2 (45)NOT NULL,
email VARCHAR2 (45)NOT NULL,
phonenumber NUMBER (10) NOT NULL,
CONSTRAINT Client_client_id_pk PRIMARY KEY (client_id));

--Create the Sequence for Client Table
CREATE SEQUENCE Client_seq
START WITH 1
INCREMENT BY 1;

--Insert data into Client Table
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Allison', 'Strause', 'astrause@hotmail.com',4098185462); 
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Brittany', 'Kenning', 'bkenning@gmail.com',6994273916); 
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Callie', 'Lotham', 'clotham@hotmail.com',7259413765); 
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Diana', 'Hollister', 'dhollister@yahoo.com',5189027741);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Evan', 'Marbury', 'emarbury@gmail.com',6421983702);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Faith', 'Rowland', 'frowland@hotmail.com',7039842156);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Gavin', 'Thomley', 'gthomley@yahoo.com',9124756038);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Hannah', 'Creswell', 'hcreswell@gmail.com',4789132506);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Ian', 'Breckinridge', 'ibreckinridge@hotmail.com',6067129438);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Jasmine', 'Eldridge', 'jeldridge@yahoo.com',7854029163);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Kevin', 'Drayton', 'kdrayton@gmail.com',5308471296);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Lena', 'Markham', 'lmarkham@hotmail.com',6792148530);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Marcus', 'Tolland', 'mtolland@yahoo.com',7483169025);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Nora', 'Fleming', 'nfleming@gmail.com',8146293750);
INSERT INTO Client(client_id, firstname, lastname, email, phonenumber)  
VALUES (Client_seq.NEXTVAL, 'Owen', 'Kinsley', 'okinsley@hotmail.com',9217365840);

--Create Planner Table
CREATE TABLE Planner
(planner_id NUMBER (8),
firstname VARCHAR2(45)NOT NULL,
lastname VARCHAR2 (45)NOT NULL,
email VARCHAR2 (45)NOT NULL,
phonenumber NUMBER (10)NOT NULL,
experiencelevel VARCHAR2 (45)NOT NULL,
client_id NUMBER (8)NOT NULL,
CONSTRAINT Planner_planner_id_pk PRIMARY KEY (planner_id),
CONSTRAINT Planner_client_id_fk FOREIGN KEY (client_id)
REFERENCES Client(client_id));

--Create the Sequence for Planner Table
CREATE SEQUENCE Planner_seq
START WITH 1
INCREMENT BY 1;

--Insert data into Planner Table
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Samantha', 'Greystone', 'sgreystone@gmail.com', 4708891245, 'Expert', 9);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Michael', 'Harrington', 'mharrington@yahoo.com', 6784429183, 'Intermediate', 2);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Priya', 'Narayan', 'pnarayan@yahoo.com', 4156682304, 'Intermediate', 14);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Carla', 'Benson', 'cbenson@hotmail.com', 5129067741, 'Beginner', 5);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Jordan', 'Lemay', 'jlemay@gmail.com', 7045598217, 'Expert', 1);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Elena', 'Markovic', 'emarkovic@hotmail.com', 2017764359, 'Expert', 12);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Samantha', 'Greystone', 'sgreystone@gmail.com', 4708891245, 'Expert', 7);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Michael', 'Harrington', 'mharrington@yahoo.com', 6784429183, 'Intermediate', 3);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Priya', 'Narayan', 'pnarayan@yahoo.com', 4156682304, 'Intermediate', 10);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Carla', 'Benson', 'cbenson@hotmail.com', 5129067741, 'Beginner', 15);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Jordan', 'Lemay', 'jlemay@gmail.com', 7045598217, 'Expert', 6);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Elena', 'Markovic', 'emarkovic@hotmail.com', 2017764359, 'Expert', 11);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Samantha', 'Greystone', 'sgreystone@gmail.com', 4708891245, 'Expert', 4);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Michael', 'Harrington', 'mharrington@yahoo.com', 6784429183, 'Intermediate', 8);
INSERT INTO Planner(planner_id, firstname, lastname, email, phonenumber, experiencelevel, client_id)
VALUES (Planner_seq.NEXTVAL, 'Priya', 'Narayan', 'pnarayan@yahoo.com', 4156682304, 'Intermediate', 13);

--Create Venue Table
CREATE TABLE Venue
(venue_id NUMBER (8),
venuename VARCHAR2(45)NOT NULL,
street VARCHAR2 (45)NOT NULL,
city VARCHAR2 (45)NOT NULL,
state VARCHAR2 (2)NOT NULL,
zipcode NUMBER (5)NOT NULL,
capacity NUMBER (8)NOT NULL,
rentalcost NUMBER (8,2)NOT NULL,
CONSTRAINT Venue_venue_id_pk PRIMARY KEY (venue_id));

--Create the Sequence for Venue Table
CREATE SEQUENCE Venue_seq
START WITH 1
INCREMENT BY 1;

--Insert data into Venue Table
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Magnolia Hall', '123 Peachtree St', 'Atlanta', 'GA', 30303, 250, 4500.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Magnolia Hall', '123 Peachtree St', 'Atlanta', 'GA', 30303, 250, 4500.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Blue Ridge Lodge', '14 Summit Way', 'Blue Ridge', 'GA', 30513, 180, 3800.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Garden Terrace', '750 Camellia Ave', 'Macon', 'GA', 31201, 200, 4100.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Skyline Loft', '901 Midtown Blvd', 'Atlanta', 'GA', 30309, 220, 4800.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Historic Depot', '5 Rail Yard Rd', 'Athens', 'GA', 30601, 160, 3200.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Willow Creek Barn', '210 Farm Lane', 'Loganville', 'GA', 30052, 150, 2900.00);
INSERT INTO Venue(venue_id, venuename, street, city, state, zipcode, capacity, rentalcost)
VALUES (Venue_seq.NEXTVAL, 'Seaside Center', '300 Ocean Ave', 'Tybee Island', 'GA', 31328, 350, 6000.00);


--Create Wedding Table
CREATE TABLE Wedding
(wedding_id NUMBER (8),
weddingdate DATE NOT NULL,
budget NUMBER (8,2) NOT NULL,
theme VARCHAR2 (45)NOT NULL,
client_id NUMBER (8)NOT NULL,
venue_id NUMBER (8)NOT NULL,
CONSTRAINT Wedding_wedding_id_pk PRIMARY KEY (wedding_id),
CONSTRAINT Wedding_client_id_fk FOREIGN KEY (client_id)
REFERENCES Client(client_id),
CONSTRAINT Wedding_venue_id_fk FOREIGN KEY(venue_id)
REFERENCES Venue(venue_id));

--Insert data into Wedding Table
INSERT INTO Wedding VALUES (1, DATE '2026-05-14', 25000.00, 'Classic Elegance', 1, 1);
INSERT INTO Wedding VALUES (2, DATE '2026-06-20', 18000.00, 'Rustic Garden', 2, 3);
INSERT INTO Wedding VALUES (3, DATE '2026-07-04', 30000.00, 'Luxury Glam', 3, 5);
INSERT INTO Wedding VALUES (4, DATE '2026-08-12', 22000.00, 'Beach Romance', 4, 8);
INSERT INTO Wedding VALUES (5, DATE '2026-09-18', 19500.00, 'Boho Chic', 5, 7);
INSERT INTO Wedding VALUES (6, DATE '2026-10-10', 27000.00, 'Autumn Harvest', 6, 4);
INSERT INTO Wedding VALUES (7, DATE '2026-11-22', 16000.00, 'Modern Minimalist', 7, 6);
INSERT INTO Wedding VALUES (8, DATE '2026-12-05', 35000.00, 'Winter Wonderland', 8, 2);
INSERT INTO Wedding VALUES (9, DATE '2027-01-15', 21000.00, 'Vintage Romance', 9, 1);
INSERT INTO Wedding VALUES (10, DATE '2027-02-14', 28000.00, 'Valentine Luxury', 10, 5);

--Create Vendor Table
CREATE TABLE Vendor
(vendor_id NUMBER (8),
vendorname VARCHAR2(45)NOT NULL,
vendortype VARCHAR2 (45)NOT NULL,
phonenumber NUMBER (10)NOT NULL,
email VARCHAR2 (45)NOT NULL,
street VARCHAR2 (45)NOT NULL,
city VARCHAR2 (45)NOT NULL,
state VARCHAR2 (2)NOT NULL,
zipcode NUMBER (5)NOT NULL,
CONSTRAINT Vendor_vendor_id_pk PRIMARY KEY (vendor_id));

--Insert data into Vendor Table
INSERT INTO Vendor VALUES (1, 'Elegant Eats Catering', 'Catering', 4045551201,'info@eleganteats.com', '120 Peachtree Rd', 'Atlanta', 'GA', 30303);
INSERT INTO Vendor VALUES (2, 'Blissful Blooms', 'Florist', 6785553322,'contact@blissfulblooms.com', '45 Rose Lane', 'Roswell', 'GA', 30075);
INSERT INTO Vendor VALUES (3, 'Golden Lens Studio', 'Photography', 7705558899, 'hello@goldenlens.com', '310 Camera Way', 'Alpharetta', 'GA', 30022);
INSERT INTO Vendor VALUES (4, 'Perfect Day Planners', 'Wedding Planning', 4705557744,'events@perfectday.com', '88 Celebration Dr', 'Marietta', 'GA', 30060);
INSERT INTO Vendor VALUES (5, 'Rhythm and Vows DJs', 'Entertainment', 4045556655,'bookings@rhythmvows.com', '900 Music Ave', 'Atlanta', 'GA', 30309);
INSERT INTO Vendor VALUES (6, 'Sweet Cravings Bakery', 'Bakery', 6785554411, 'orders@sweetcravings.com', '230 Sugar St', 'Duluth', 'GA', 30096);
INSERT INTO Vendor VALUES (7, 'Signature Styles', 'Hair and Makeup', 7705552233,'appointments@signaturestyles.com', '77 Glam Blvd', 'Sandy Springs', 'GA', 30328);
INSERT INTO Vendor VALUES (8, 'Forever Formalwear', 'Attire Rental', 4045559988, 'sales@foreverformal.com', '512 Tuxedo Ln', 'Atlanta', 'GA', 30305);
INSERT INTO Vendor VALUES (9, 'Heavenly Harp Music', 'Ceremony Music', 6785557766, 'music@heavenlyharp.com', '19 Melody Ct', 'Decatur', 'GA', 30030);
INSERT INTO Vendor VALUES (10, 'Sparkle Event Lighting', 'Lighting', 7705556611,'support@sparklelighting.com', '640 Bright Rd', 'Norcross', 'GA', 30071);

--Create VendorBooking Table
CREATE TABLE VendorBooking
(vendor_id NUMBER (8),
wedding_id NUMBER (8),
servicedate DATE NOT NULL,
cost NUMBER(8,2)NOT NULL,
avaliability VARCHAR2 (45)NOT NULL,
CONSTRAINT VendorBooking_vendor_id_wedding_id_pk PRIMARY KEY (vendor_id,wedding_id),
CONSTRAINT VendorBooking_vendor_id_fk FOREIGN KEY (vendor_id)
REFERENCES Vendor(vendor_id),
CONSTRAINT VendorBooking_wedding_id_fk FOREIGN KEY (wedding_id)
REFERENCES Wedding(wedding_id));

--Insert data into VendorBooking Table
INSERT INTO VendorBooking VALUES (1, 1, DATE '2026-05-14', 4500.00, 'Available');
INSERT INTO VendorBooking VALUES (3, 1, DATE '2026-05-14', 2800.00, 'Available');
INSERT INTO VendorBooking VALUES (4, 2, DATE '2026-06-20', 3200.00, 'Available');
INSERT INTO VendorBooking VALUES (2, 3, DATE '2026-07-04', 5000.00, 'Available');
INSERT INTO VendorBooking VALUES (2, 4, DATE '2026-08-12', 2200.00, 'Available');
INSERT INTO VendorBooking VALUES (5, 5, DATE '2026-09-18', 1800.00, 'Available');
INSERT INTO VendorBooking VALUES (5, 6, DATE '2026-10-10', 2600.00, 'Available');
INSERT INTO VendorBooking VALUES (6, 7, DATE '2026-11-22', 3100.00, 'Available');
INSERT INTO VendorBooking VALUES (7, 8, DATE '2026-12-05', 2000.00, 'Available');
INSERT INTO VendorBooking VALUES (9, 9, DATE '2027-01-15', 2400.00, 'Available');


COMMIT;




