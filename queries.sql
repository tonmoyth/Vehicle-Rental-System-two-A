
-- Retrieve booking information
select
  booking_id,
  users.name as customer_name,
  vehicles.name as vehicle_name,
  start_date,
  end_date,
  booking.status as stutus
from
  booking
  inner join users using (user_id)
  inner join vehicles using (vehicle_id);




-- Find all vehicles that have never been booked.
select * from vehicles where not exists(
  select * from booking where vehicles.vehicle_id = booking.vehicle_id
)


-- Retrieve all available vehicles of a specific type (e.g. cars).
select * from vehicles where type = 'car' and status = 'available';


-- Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
select name as vehicle_name,count(*) as total_booking from vehicles inner join booking using(vehicle_id) group by vehicle_id having count(*) > 2;
