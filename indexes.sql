-- Customer Facility Distance
-- Rationale: Supports queries filtering customers based on their distance from a facility.
-- Useful for identifying customers within a specific distance of a community/facility.
CREATE INDEX idx_customer_facility_distance
ON Customer(Facility_Distance);

-- Robot Model and Availability
-- Rationale: Supports searches for robots belonging to a particular model and specific status.
-- Useful for locating available robots of a particular model when processing rentals.
CREATE INDEX idx_robot_model_status
ON Robot(Robot_Model_Number, Status);

-- Rental Status and Due Date
-- Rationale: Supports queries filtering rental orders by their current status and due date.
-- Useful for finding active rentals with upcoming or overdue return dates.
CREATE INDEX idx_rental_status_due_date
ON Rental_Order(Status, Due_Date);

-- Customer Rental History by Date
-- Rationale: rental orders are frequently associated with individual customers. This composite index
-- supports retrieving a customer's rental history and filtering those rentals by checkout date.
-- Useful for customer rental history queries.
CREATE INDEX idx_rental_customer_date
ON Rental_Order(Customer_SSN, Check_Out_Date);

-- Robot Rental History
-- Rationale: supports queries identifying how frequently individual robots have been rented.
-- Useful for calculating the most frequently used robots.
CREATE INDEX idx_rental_robot
ON Rental_Order(Robot_Serial_Number);

-- Maintenance Request Tracking
-- Rationale: supports queries for maintenance requests assigned to a particular employee and maintenance type.
-- Useful for tracking employee workloads and maintenance activity.
CREATE INDEX idx_maintenance_tracking
ON Maintenance_Request(Handler_SSN, Type, Asset_Serial_Number);