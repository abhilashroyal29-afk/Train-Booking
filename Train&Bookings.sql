-- 1. First DROP (clean start)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS trains;

-- 2. Create tables
CREATE TABLE trains (
    train_id INT PRIMARY KEY AUTO_INCREMENT,
    train_name VARCHAR(50),
    source VARCHAR(50),
    destination VARCHAR(50)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    train_id INT,
    passenger_name VARCHAR(50),
    fare DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (train_id) REFERENCES trains(train_id)
);

-- 3. Insert data
INSERT INTO trains (train_name, source, destination) VALUES
('Express1','Chennai','Madurai'),
('Express2','Coimbatore','Salem'),
('Express3','Madurai','Chennai'),
('Express4','Delhi','Mumbai'),
('Express5','Hyderabad','Chennai'),
('Express6','Bangalore','Salem'),
('Express7','Mumbai','Delhi'),
('Express8','Chennai','Bangalore'),
('Express9','Salem','Coimbatore'),
('Express10','Madurai','Hyderabad');


drop table bookings;
create table bookings(
booking_id int primary key auto_increment,
train_id int,
passanger_name varchar(50),
fare decimal(10,2),
status varchar(20),
foreign key(train_id) references trains(train_id));
INSERT INTO bookings (train_id, passanger_name, fare, status) VALUES
(1,'Janani',500,'Confirmed'),
(1,'Arun',500,'Waiting'),
(2,'Priya',300,'Confirmed'),
(3,'Karthik',450,'Cancelled'),
(2,'Meena',300,'Confirmed'),
(4,'Ravi',600,'Confirmed'),
(5,'Sita',350,'Waiting'),
(6,'Vikram',400,'Confirmed'),
(7,'Anjali',700,'Cancelled'),
(8,'Rahul',500,'Confirmed');

select*from bookings where fare>400;
select*from bookings where status!='confirmed';
select*from trains where source = 'Chennai';
select*from bookings where fare between 300 and 500;
select*from bookings where passanger_name like'A%';
select*from bookings where passanger_name like'%a';
select*from bookings where passanger_name like'%ri%';
-- group by
select t.train_name,b.passanger_name
from trains t 
join bookings b
on t.train_id = b.train_id;
select train_id,count(*)
from bookings
group by train_id;

select t.train_name, sum(b.fare)
from trains t 
join bookings b
on t.train_id = b.train_id
group by t.train_name;

select*from bookings
where fare =(select max(fare) from bookings);

select*from trains
where train_id in (
       select train_id
       from bookings
       group by train_id
       having count(*)>1);

