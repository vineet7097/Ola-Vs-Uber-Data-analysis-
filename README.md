# Ola Ride Data Analysis (SQL + Power BI)

End-to-end analysis of Ola ride bookings for **January 2024**: data loading and analysis in **MySQL**, and an interactive **Power BI** dashboard covering bookings, vehicle types, revenue, cancellations and ratings. The project also includes a few comparison points with Uber.

## Key Numbers

| Metric | Value |
|---|---|
| Total bookings | 30,966 |
| Total booking value | ₹31.7M |
| Cancelled by customer | 3.54K |
| Cancelled by driver | 8.90K |
| Incomplete rides | 2.90K |
| Average customer and driver rating | about 4.0 across all vehicle types |

## Tools Used

- **MySQL**: data loading, cleaning and analysis (views)
- **Power BI**: dashboard and visuals
- **Excel / CSV**: source and result datasets

## Repository Structure

```
├── data/           Cleaned dataset used for analysis
├── sql/            SQL script: table creation, loading, analysis queries
├── results/        CSV outputs exported from the SQL queries
├── dashboard/      Power BI file (tt11.pbix) and dashboard screenshots
└── presentation/   Summary slides
```

## Dataset

The data is loaded into a MySQL table `olas` (database `oladatas`) with these columns:

`Date_, Time_, BookingID, BookingStatus, CustomerID, VehicleType, PickupLocation, DropLocation, AvgVTAT, AvgCTAT, CancelledByCustomer, CustomerCancelReason, CancelledByDriver, DriverCancelReason, IncompleteRide, IncompleteRideReason, BookingValue, PaymentMethod, RideDistance, DriverRatings, CustomerRating`

Cleaning steps: the date format was standardised (`DD-MM-YYYY`), and rows with null or blank vehicle types were excluded from vehicle-level analysis.

## SQL Analysis

Each question is saved as a MySQL **view**:

1. Retrieve all successful bookings
2. Average ride distance per vehicle type (plus total booking value, rides, average booking value and total distance)
3. Total number of rides cancelled by customers
4. Top 5 customers with the highest number of rides
5. Number of rides cancelled by drivers due to personal and car-related issues
6. Maximum and minimum driver ratings for Prime Sedan bookings
7. All rides paid using UPI
8. Average customer rating per vehicle type

Additional analysis:
- Cancellation reasons given by customers and drivers
- Top 10 pickup locations by successful bookings

## Power BI Dashboard

The dashboard has five pages (file: `dashboard/tt11.pbix`).

### Overall
Bookings by area, total bookings and booking value, and daily bookings across January 2024.

![Overall](dashboard/overall.png)

### Vehicle Type
Booking count, success booking value, average distance and total distance for each vehicle type.

| Vehicle | Bookings | Success Booking Value | Avg Distance | Total Distance |
|---|---|---|---|---|
| Prime Sedan | 4.41K | 4.54M | 25.52 | 112,605.37 |
| Prime SUV | 4.43K | 4.56M | 25.39 | 112,369.37 |
| Prime Plus | 4.46K | 4.56M | 25.11 | 111,972.21 |
| Mini | 4.36K | 4.48M | 25.51 | 111,123.99 |
| Auto | 4.40K | 4.48M | 25.77 | 113,396.47 |
| Bike | 4.51K | 4.61M | 25.43 | 114,794.13 |
| E-Bike | 4.40K | 4.51M | 25.42 | 111,768.78 |

![Vehicle Type](dashboard/vehicle-type.png)

### Revenue
Total revenue of ₹31.72M, ride distance against price, average booking value by pickup location, and revenue trend by time of day.

![Revenue](dashboard/revenue.png)

### Cancellation
Customer and driver cancellation reasons, plus cancellations by vehicle type.

![Cancellation](dashboard/cancellation.png)

### Ratings
Customer and driver average ratings by vehicle type, all close to 4.0.

![Ratings](dashboard/ratings.png)

## Uber Comparison

<!-- TODO: add 2-3 lines on what was compared with Uber -->

## How to Run

1. Install MySQL and create the database:
   ```sql
   create database oladatas;
   use oladatas;
   ```
2. Run the table creation part of `sql/` script.
3. Edit the `LOAD DATA LOCAL INFILE` path in the script to point to `data/olacs2.csv` on your machine.
4. Run the rest of the script to create the views, then `SELECT * FROM <view_name>;` to see each result.
5. Open `dashboard/tt11.pbix` in Power BI Desktop (Windows), or view the screenshots above.

## Author

**Vineet** ([@vineet7097](https://github.com/vineet7097))
