create database oladatas;
use oladatas;
CREATE TABLE olas (
    Date_ text,
    Time_ text,
    BookingID text,
    BookingStatus text,
    CustomerID text,
    VehicleType text,
    PickupLocation text,
    DropLocation text,
    AvgVTAT text,
    AvgCTAT text,
    CancelledByCustomer text,
    CustomerCancelReason text,
    CancelledByDriver text,
    DriverCancelReason text,
    IncompleteRide text,
    IncompleteRideReason text,
    BookingValue text,
    PaymentMethod text,
    RideDistance text,
    DriverRatings text,
    CustomerRating text
);
-- DROP table olas ;
Set GLOBAL LOCAL_INFILE=ON;
LOAD DATA LOCAL INFILE 'C:/Users/lenovo/Desktop/New folder/olacs2.csv'
INTO TABLE olas
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
select *from olas;

-- 1.TO RETREIVE ALL SUCESSFULL BOOKING DATA
SET SQL_SAFE_UPDATES = 0;
UPDATE olas
SET Date_ = DATE_FORMAT(STR_TO_DATE(Date_, '%d-%m-%Y'), '%d-%m-%Y');
SET SQL_SAFE_UPDATES = 1;

create or REPLACE view  Successful_Booking as
select *from olas where BookingStatus = 'Success';
Select *from Successful_Booking ;

-- 2.Find average rider distance for each vehicle type  
-- in this some vehicle type is null we removed that 
CREATE OR REPLACE VIEW ride_vehicle_for_each_vehicle AS
SELECT
    VehicleType,
    ROUND(AVG(RideDistance), 2)               AS avg_distance,
    ROUND(SUM(BookingValue),2)                AS total_success_booking_value,
    COUNT(*)                                  AS rides,
    ROUND(AVG(BookingValue), 2)               AS avg_booking_value,
    ROUND(SUM(RideDistance),2)                AS total_distance
FROM olas
WHERE
    VehicleType IS NOT NULL
    AND TRIM(VehicleType) <> ''
    AND BookingStatus = 'Success'
GROUP BY
    VehicleType
HAVING
    avg_distance > 0;  

SELECT * FROM ride_vehicle_for_each_vehicle;

-- 3. Total number of cancelled rides by customers 
create view cancelled_rides_by_customer as 
select count(*) from olas where BookingStatus = 'cancelled by customer';
select *from cancelled_rides_by_customer;

-- 4. List the top 5 customers who booked highest number of rides  
CREATE OR REPLACE VIEW customer_rides_completed AS
SELECT CustomerID, COUNT(*) AS rides_completed
FROM olas
GROUP BY CustomerID;

SELECT *
FROM customer_rides_completed
ORDER BY rides_completed DESC
LIMIT 5;
select * from customer_rides_completed where rides_COMPLETED=3 ORDER BY RIDES_COMPLETED DESC LIMIT 5;

--  5. Get the number of rides canceled by drivers due to personal and car-related issues :
create view Rides_Canceled_by_Drivers_P_C_Issues as
Select count(*) from olas
where DriverCancelReason = 'Personal & Car related issues';
select *from Rides_Canceled_by_Drivers_P_C_Issues;

#-----> 7. Retrieve all rides where payment was made using UPI:
create view UPI_payments as
select * from olas
where PaymentMethod='UPI';
select BookingID,rideDistance,bookingvalue from UPI_payments;

#-----> 8. Find the average customer rating per vehicle type:
CREATE OR REPLACE VIEW avg_rating_for_v_types AS
SELECT VehicleType,
       COUNT(*) AS total_bookings,
       round(AVG(CustomerRating),3) AS avg_rating
FROM olas
WHERE VehicleType IS NOT NULL
  AND VehicleType <> ''
GROUP BY VehicleType;
select * from avg_rating_for_v_types;

-- 6.Find the maximum and minimum driver ratings for Prime Sedan bookinds:
CREATE OR REPLACE VIEW Max_Min_Rating_Details AS
SELECT
  CASE 
    WHEN CAST(DriverRatings AS DECIMAL(5,2)) = m.max_rating THEN 'Maximum'
    WHEN CAST(DriverRatings AS DECIMAL(5,2)) = m.min_rating THEN 'Minimum'
    ELSE NULL
  END AS rating_type,
  CAST(DriverRatings AS DECIMAL(5,2)) AS DriverRating,
  COUNT(*) AS rating_count
FROM olas, Max_Min_driver_ratings m
WHERE VehicleType in ('Prime Sedan')
  AND (CAST(DriverRatings AS DECIMAL(5,2)) = m.max_rating
       OR CAST(DriverRatings AS DECIMAL(5,2)) = m.min_rating)
GROUP BY rating_type, DriverRating , VehicleType;
-- To see the results
SELECT * FROM Max_Min_Rating_Details;
SELECT DISTINCT(VehicleType) FROM olas;

-- Cancelled Reason of rides by customer and driver
create OR REPLACE view cancellation_reasons_for_ride as
select customerID,BookingStatus,customerCancelReason,DriverCancelReason,VehicleType from olas 
where bookingstatus in("Cancelled by driver","Incomplete","Cancelled by customer") 
 and  customerCancelReason is not null and DriverCancelReason is NOT NUll;
select *from cancellation_reasons_for_ride;
SELECT COUNT(DriverCancelReason ) FROM cancellation_reasons_for_ride;

-- MAximum number of success booking in particular Pickuplocation and totalbooking (peak hour)
create view success_booking_in_particular_area as
SELECT pickuplocation,
       COUNT(*) AS total_bookings,
       max(time_) AS latest_booking_time
FROM olas
WHERE bookingStatus = 'Success'
GROUP BY pickuplocation
ORDER BY total_bookings DESC
LIMIT 10;
select *from success_booking_in_particular_area;

















