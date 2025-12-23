-- create users table
create type user_role_enum as enum ('admin','customer')

create table users(
  user_id serial primary key,
  name varchar(100) not null,
  email varchar(100) unique,
  phone_number varchar(25),
  password text,
  role user_role_enum not null default 'customer'
)


-- create vehicles table and insert data
create type vehicle_type_enum as enum ('car','bike','truck');
create type vehicle_status_enum as enum ('available','rented','maintenance');
  
create table vehicles(
  vehicle_id serial primary key,
  name varchar(50),
  type vehicle_type_enum not null,
  model char(4) not null,
  registration_number int unique,
  rental_price numeric(10,2),
  status vehicle_status_enum not null default 'available'
)
INSERT INTO vehicles (name, type, model, registration_number, rental_price, status) VALUES
('Toyota Corolla', 'car', '2022', 'ABC-123', 50, 'available'),
('Honda Civic', 'car', '2021', 'DEF-456', 60, 'rented'),
('Yamaha R15', 'bike', '2023', 'GHI-789', 30, 'available'),
('Ford F-150', 'truck', '2020', 'JKL-012', 100, 'maintenance');


-- create booking table
create type booking_status_enum as enum ('pending','confirmed','completed','cancelled')

create table booking(
  booking_id serial primary key,
  user_id int references users(user_id),
  vehicle_id int references vehicles(vehicle_id),
  start_date date not null,
  end_date date not null,
  status booking_status_enum not null,
  total_cost numeric(10,2)
)





