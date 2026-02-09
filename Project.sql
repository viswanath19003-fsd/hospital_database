create database Hospital;

create table patients(
patient_Id int primary key auto_increment,
name varchar(70),
phone_no varchar(10),
dob date,
age int,
email varchar(80),
admission_date date,
discharge_date date
);

create table doctors(
doctor_Id int primary key auto_increment,
Name varchar(65),
specialty varchar(47),
phone_no varchar(10)
);

create table nurses(
nurse_Id int primary key auto_increment,
Name varchar(45),
shift enum('morning','evening','night')
);

create table appointments(
appointment_Id int primary key auto_increment,
patient_Id int,
doctor_Id int,
appointment_date datetime,
reason text,
foreign key (patient_Id) references patients(patient_Id),
foreign key (doctor_Id) references doctors(doctor_Id)
);

create table billing(
billing_Id int primary key auto_increment,
patient_Id int,
amount decimal(10,2),
billing_date date,
status enum('pending','paid'),
foreign key (patient_Id) references patients(patient_Id)
);

create table staffroster(
roaster_Id int primary key auto_increment,
nurse_Id int,
shift_date date,
shift enum('morning','evening','night'),
foreign key (nurse_id) references nurses(nurse_Id),
unique (nurse_Id,shift_date,shift)
);

insert into staffroster(nurse_Id, shift_date, shift)
values
(1,'2025-09-24','morning'),
(2,'2025-09-24','evening'),
(3,'2025-09-24','night'),
(4,'2025-09-25','morning'),
(5,'2025-09-25','night');

INSERT INTO patients (name, phone_no, dob, age, email, admission_date, discharge_date)
VALUES
('viswa', '6385994352', '2003-03-19', 22, 'viswa19003@gmail.com', '2024-05-10', '2024-10-19'),
('dharun', '9734673520', '2004-06-07', 21, 'dharunk21@gmail.com', '2025-02-18', '2025-08-12'),
('dhanush', '9787456378', '2002-10-21', 25, 'dhanush10@gmail.com', '2023-04-09', '2023-11-26'),
('abi', '8856386057', '2001-07-10', 19, 'abikannan@gmail.com', '2022-03-16', '2023-08-21'),
('saravana', '9756498076', '2000-02-17', 17, 'saravana18@gmail.com', '2021-02-13', '2021-09-19');


insert into doctors(name, specialty, phone_no)
values
('Dr. Arjun Mehta', 'Cardiology', '9876543210'),
('Dr. Priya Nair', 'Pediatrics', '9898765432'),
('Dr. Karthik Reddy', 'Orthopedics', '9765432189'),
('Dr. Sneha Sharma', 'Dermatology', '9887654321'),
('Dr. Rajesh Kumar', 'Neurology', '9753124680');

insert into nurses (name, shift)
values
('Anitha', 'Morning'),
('Kavya', 'Evening'),
('Meena', 'Night'),
('Divya', 'Morning'),
('Lakshmi', 'Night');

insert into appointments (patient_id, doctor_id, appointment_date, reason)
values
  (1, 2, '2025-09-24 09:30:00', 'Eye Irritation'),
  (2, 4, '2025-09-25 11:00:00', 'Heart Checkup'),
  (3, 1, '2025-09-26 15:00:00', 'Physiotherapy Session'),
  (4, 3, '2025-09-27 10:00:00', 'Blood Pressure Checkup'),
  (5, 5, '2025-09-28 13:45:00', 'General Checkup');

insert into billing(patient_id, amount, billing_date, status)
values
  (1, 2200.00, '2025-09-21', 'paid'),
  (2, 750.50, '2025-09-23', 'pending'),
  (3, 1850.00, '2025-09-25', 'paid'),
  (4, 640.25, '2025-09-20', 'pending'),	
  (5, 3000.00, '2025-09-24', 'paid');
  
  select * from appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
LEFT JOIN billing b ON a.patient_id = b.patient_id
ORDER BY a.appointment_date;

INSERT INTO patients (name, phone_no, dob, age, email, admission_date, discharge_date)
VALUES 
('Ravi Kumar', '9876543210', '1992-04-15', 33, 'ravi@example.com', '2025-09-20', '2025-09-25'),
 ('sarath', '7689557089', '1993-05-18', 29, 'sarath@gmail.com', '2025-03-10', '2025-10-10');


insert into doctors ( name, specialty,phone_no)
values
('Dr. Sameer Gupta', 'Orthopedics', '9988776655');

insert into nurses (name, shift)
values
('Lakshmi', 'Evening');

insert into appointments(patient_Id, doctor_Id,appointment_date, reason)
values
(3, 1, '2025-09-27 15:30:00', 'Back Pain');

insert into billing(patient_Id ,amount ,billing_date ,status)
values
 (6, 2200.00, '2025-09-21', 'paid');

ALTER TABLE patients
MODIFY COLUMN amount DECIMAL(10,2);


update patients set amount=10000 where patient_Id=9;

