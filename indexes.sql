-- Customer Rental History
-- Speeds up searches for rental orders associated with a particular customer.
CREATE INDEX idx_rental_customer
ON Rental_Order(Customer_SSN);

-- Customer Facility Distance
-- Speeds up searches filtering customers by their distance from a facility.
CREATE INDEX idx_customer_facility_distance
ON Customer(Facility_Distance);

-- Robot Model and Availability
-- Indexes Robot_Model_Number and Status.
-- Helps locate robots of a particular model that are currently available for rental.
CREATE INDEX idx_robot_model_status
ON Robot(Robot_Model_Number, Status);

-- Rental Status and Due Date
-- Indexes Status and Due_Date in Rental_Order.
-- Helps locate active rentals with upcoming or overdue return dates.
CREATE INDEX idx_rental_status_due_date
ON Rental_Order(Status, Due_Date);

-- Customer Rental History by Date
-- Indexes Customer_SSN and Check_Out_Date.
-- Helps locate a customer's rentals within a particular date range
CREATE INDEX idx_rental_customer_date
ON Rental_Order(Customer_SSN, Check_Out_Date);

-- Maintenance Request Tracking
-- Indexes Handler_SSN, Type, and Asset_Serial_Number
-- Helps get maintenance requests for a specific employee, type of maintenance, and type of asset
CREATE INDEX idx_maintenance_tracking
ON Maintenance_Request(Handler_SSN, Type, Asset_Serial_Number);