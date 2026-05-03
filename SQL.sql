create DataBase HOTEL ;
use HOTEL ;
create table customer (
	Customer_id int auto_increment primary key ,
    Customer_name varchar(50) not null ,
    Email varchar(100) unique not null ,
    CuPassword varchar(700) check(LENGTH(CuPassword) >= 8) ,
    Phone varchar(20) not null 

);
create table staff(
	Staff_id int auto_increment primary key ,
	Staff_name varchar(50) not null ,
    Staff_username varchar(100) unique not null ,
    Staff_role varchar(100) not null ,
    StaPassword varchar(700) check(LENGTH(StaPassword) >= 8)
);
create table room (
	Room_id int auto_increment primary key ,
    Room_no int unique not null ,
    Room_type varchar(50) check(Room_type in ('Single room' , 'Double room'
    , 'Triple room' , 'Quadruple room')),
	capacity int not null check (capacity >= 1), 
    Room_status varchar(20) check (Room_status in ('Available', 'Occupied')) ,
    Price decimal(10,2) not null check (price > 100.00)
);
create table reservation (
	Reservation_id int auto_increment primary key ,
	check_in_date DATE not null,
    check_out_date DATE ,
    reservation_date DATETIME DEFAULT NOW() ,
    reservation_status varchar(50) check (reservation_status in(
    'Pending', 'Confirmed', 'Checked-In', 'Checked-Out', 'Cancelled' )) ,
    Customerid int not null ,
    Roomid int not null ,
    foreign key (Customerid) references customer(Customer_id) on delete cascade ,
    foreign key (Roomid) references room(Room_id) on delete cascade 
);
create table payment(
	Payment_id int auto_increment primary key ,
	method varchar(20) check(method in ('Cash', 'Credit Card', 'Debit Card', 'Online Payment')),
	payment_date DATETIME DEFAULT NOW() ,
    amount decimal(10,2) not null ,
    reservation_id int not null ,
    foreign key (reservation_id) references reservation(Reservation_id) on delete cascade
);



/*sign in */ 
insert into customer ( Customer_name , Email , CuPassword , Phone)
values ('Kenzy' , 'kenzy@gamil.com' , '12345678', '0102345689') ,
('Muhammed' , 'Muhammed@gamil.com' , '12345678', '0102345689') ,
('Menna' , 'Menna@gamil.com' , '12345678', '0102345689') ;

select*from customer ;

INSERT INTO staff (Staff_name, Staff_username, Staff_role, StaPassword) VALUES
('Ahmed Ali', 'ahmed123', 'Manager', 'password123'),
('Sara Mohamed', 'sara456', 'Receptionist', 'sara2025'),
('Khaled Samir', 'khaled789', 'Housekeeping', 'cleanRoom1'),
('Mona Tarek', 'mona321', 'Receptionist', 'monapass8'),
('Omar Youssef', 'omar555', 'Chef', 'chef2025');

select*from Staff ;

/*room details */
INSERT INTO room (Room_no, Room_type, capacity, Room_status, Price) VALUES
(101, 'Single room', 1, 'Available', 150.00),
(102, 'Double room', 2, 'Available', 250.00),
(103, 'Triple room', 3, 'Occupied', 350.00),
(104, 'Quadruple room', 4, 'Available', 450.00),
(105, 'Single room', 1, 'Available', 150.00),
(106, 'Double room', 2, 'Available', 250.00),
(107, 'Triple room', 3, 'Available', 350.00),
(108, 'Quadruple room', 4, 'Occupied', 450.00);

select*from room ;

/* log in */ 
select * from customer where Email = 'kenzy@gamil.com' and CuPassword = '12345678' ;

/* room reservation */

SET @RoomID = (SELECT Room_id FROM room WHERE Room_type = 'Double room' AND Room_status = 'Available' LIMIT 1);

INSERT INTO reservation (check_in_date, check_out_date, reservation_date, reservation_status, Customerid, Roomid)
VALUES ('2025-12-05', '2025-12-10', '2025-12-02', 'Pending', 1, @roomId); 

update room  set Room_status = 'Occupied' where Room_id = @RoomId ;
select*from room ;

/* payment */ 

INSERT INTO payment (method, payment_date, amount, reservation_id)
VALUES ('Credit Card', '2025-12-01', 250.00, 1);

select* from payment;

select customer.Customer_id , reservation.check_in_date, reservation.customer_id , customer.Customer_name,
reservation.room_id , room.Room_id
FROM reservation 
JOIN customer on reservation.customer_id = customer.customer_id
JOIN room on reservation.room_id = room.Room_id
WHERE customer.Customer_name = 'kenzy';




