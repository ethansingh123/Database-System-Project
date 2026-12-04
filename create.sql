CREATE TABLE Supply_Order (
    Order_Number int NOT NULL,
    Type VARCHAR(30) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(20) NOT NULL,
    Manufacturer_Name VARCHAR(50) NOT NULL,
    Facility_State VARCHAR(15) NOT NULL,
    Facility_City VARCHAR(20) NOT NULL,
    Facility_Street_Address VARCHAR(100) NOT NULL,
    PRIMARY KEY (Order_Number),
    FOREIGN KEY (Facility_State, Facility_City, Facility_Street_Address) REFERENCES Facility(State, City, Street_Address),
    FOREIGN KEY (Manufacturer_Name) REFERENCES Manufacturer(Manufacturer_Name)
);

CREATE TABLE Robot_Model_Sensory_Suite (
    Robot_Model_Number VARCHAR(20) NOT NULL,
    Sensor VARCHAR(100) NOT NULL,
    PRIMARY KEY (Robot_Model_Number, Sensor),
    FOREIGN KEY (Robot_Model_Number) REFERENCES Model(Model_Number)
);

CREATE TABLE Manufacturer(
    Manufacturer_Name varchar(30) NOT NULL,
    State varchar(15) NOT NULL,
    City varchar(30) NOT NULL,
    Street_Address varchar(100) NOT NULL,
    PRIMARY KEY (Manufacturer_Name)
);

CREATE TABLE Model (
    Model_Number VARCHAR(50) NOT NULL,
    Year int NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Battery_Autonomy DECIMAL(10, 2),
    Primary_Function VARCHAR(100),
    Payload_Capacity DECIMAL(10, 2),
    Distance_Autonomy DECIMAL(10, 2),
    Max_Speed DECIMAL(10, 2),
    Manufacturer_Name VARCHAR(100) NOT NULL,
    PRIMARY KEY (Model_Number),
    FOREIGN KEY (Manufacturer_Name) REFERENCES Manufacturer(Manufacturer_Name)
);

CREATE TABLE Driverless_Car (
    DC_Serial_Number VARCHAR(50) NOT NULL,
    License_Plate VARCHAR(20) NOT NULL,
    Status VARCHAR(50) NOT NULL,
    Warranty_Expiration DATE,
    DC_Model_Number VARCHAR(50) NOT NULL,
    PRIMARY KEY (DC_Serial_Number),
    FOREIGN KEY (DC_Serial_Number) REFERENCES Facility_Asset(Serial_Number),
    FOREIGN KEY (DC_Model_Number) REFERENCES Model(Model_Number)
);

CREATE TABLE Robot (
    Robot_Serial_Number VARCHAR(50) NOT NULL,
    Status VARCHAR(50) NOT NULL,
    Warranty_Expiration DATE,
    Robot_Model_Number VARCHAR(50) NOT NULL,
    PRIMARY KEY (Robot_Serial_Number),
    FOREIGN KEY (Robot_Serial_Number) REFERENCES Facility_Asset(Serial_Number),
    FOREIGN KEY (Robot_Model_Number) REFERENCES Model(Model_Number)
);

CREATE TABLE Review (
    Review_Number VARCHAR(50) NOT NULL,
    Comment TEXT,
    Rating int,
    Customer_SSN VARCHAR(9) NOT NULL,
    Asset_Serial_Number VARCHAR(50) NOT NULL,
    PRIMARY KEY (Review_Number),
    FOREIGN KEY (Customer_SSN) REFERENCES Customer(Customer_SSN),
    FOREIGN KEY (Asset_Serial_Number) REFERENCES Facility_Asset(Serial_Number)
);

CREATE TABLE First_Delivery_Case (
    Delivery_Date DATE NOT NULL,
    Door_Clearances DECIMAL(10, 2),
    WI_FI_Connection VARCHAR(64),
    Electrical_Capacity DECIMAL(10, 2),
    Privacy_Zones VARCHAR(100),
    Environment_Map VARCHAR(100),
    Robot_Serial_Number VARCHAR(50) NOT NULL,
    Employee_SSN VARCHAR(9) NOT NULL,
    PRIMARY KEY (Robot_Serial_Number),
    FOREIGN KEY (Employee_SSN) REFERENCES Employee(Employee_SSN),
    FOREIGN KEY (Robot_Serial_Number) REFERENCES Robot(Robot_Serial_Number)
);

CREATE TABLE Facility_Asset (
    Serial_Number VARCHAR(50) NOT NULL,
    Facility_State VARCHAR(15) NOT NULL,
    Facility_City VARCHAR(30) NOT NULL,
    Facility_Street_Address VARCHAR(150) NOT NULL,
    PRIMARY KEY (Serial_Number),
    FOREIGN KEY (Facility_State, Facility_City, Facility_Street_Address) REFERENCES Facility(State, City, Street_Address)
);

CREATE TABLE Facility (
    State VARCHAR(15) NOT NULL,
    City VARCHAR(30) NOT NULL,
    Street_Address VARCHAR(100) NOT NULL,
    Phone VARCHAR(10) NOT NULL,
    Vehicle_Capacity int NOT NULL,
    Robot_Capacity int NOT NULL,
    Manager_SSN VARCHAR(9) NOT NULL,
    PRIMARY KEY (State, City, Street_Address),
    FOREIGN KEY (Manager_SSN) REFERENCES Employee(Employee_SSN)
);

CREATE TABLE Maintenance_Request(
    Request_Number int NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Description VARCHAR(200) NOT NULL,
    Handler_SSN VARCHAR(9),
    Requester_SSN VARCHAR(9) NOT NULL,
    Asset_Serial_Number VARCHAR(50) NOT NULL,
    PRIMARY KEY (Request_Number),
    FOREIGN KEY (Handler_SSN) REFERENCES Employee(Employee_SSN),
    FOREIGN KEY (Asset_Serial_Number) REFERENCES Facility_Asset(Serial_Number),
    FOREIGN KEY (Requester_SSN) REFERENCES Person(SSN)
);

CREATE TABLE Customer (
    Customer_SSN VARCHAR(9) NOT NULL,
    Start_Date DATE NOT NULL,
    Facility_Distance int NOT NULL,
    Facility_State VARCHAR(15) NOT NULL,
    Facility_City VARCHAR(30) NOT NULL,
    Facility_Street_Address VARCHAR(100) NOT NULL,
    PRIMARY KEY (Customer_SSN),
    FOREIGN KEY (Facility_State, Facility_City, Facility_Street_Address) REFERENCES Facility(State, City, Street_Address),
    FOREIGN KEY (Customer_SSN) REFERENCES Person(SSN)
);

CREATE TABLE Person (
    SSN VARCHAR(9) NOT NULL,
    First_Name VARCHAR(30) NOT NULL,
    Last_Name VARCHAR(30) NOT NULL,
    Middle_Initial CHAR,
    Address VARCHAR(150) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (SSN)
);

CREATE TABLE Maintenance_Case (
    Service_Number int NOT NULL,
    Date_In DATE NOT NULL,
    Date_Out DATE,
    Cost DECIMAL(10,2),
    Maintenance_Request_Number int NOT NULL,
    Employee_SSN VARCHAR(9),
    PRIMARY KEY (Service_Number),
    FOREIGN KEY (Employee_SSN) REFERENCES Employee(Employee_SSN),
    FOREIGN KEY (Maintenance_Request_Number) REFERENCES Maintenance_Request(Request_Number)
);

CREATE TABLE Employee (
    Employee_SSN VARCHAR(9) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    Facility_State VARCHAR(15) NOT NULL,
    Facility_City VARCHAR(30) NOT NULL,
    Facility_Street_Address VARCHAR(100) NOT NULL,
    PRIMARY KEY (Employee_SSN),
    FOREIGN KEY (Facility_State, Facility_City, Facility_Street_Address) REFERENCES Facility(State, City, Street_Address),
    FOREIGN KEY (Employee_SSN) REFERENCES Person(SSN)
);

CREATE TABLE Rental_Order (
    Rental_Number int NOT NULL,
    Check_Out_Date DATE,
    Due_Date DATE,
    Return_Date DATE,
    Status VARCHAR(200) NOT NULL,
    Fees DECIMAL(10, 2),
    Customer_SSN VARCHAR(9) NOT NULL,
    Robot_Serial_Number VARCHAR(50) NOT NULL,
    DC_Serial_Number_Dropoff VARCHAR(50),
    DC_Serial_Number_Pickup VARCHAR(50),
    PRIMARY KEY(Rental_Number),
    FOREIGN KEY (Customer_SSN) REFERENCES Customer(Customer_SSN),
    FOREIGN KEY (DC_Serial_Number_Dropoff) REFERENCES Driverless_Car(DC_Serial_Number),
    FOREIGN KEY (DC_Serial_Number_Pickup) REFERENCES Driverless_Car(DC_Serial_Number),
    FOREIGN KEY (Robot_Serial_Number) REFERENCES Robot(Robot_Serial_Number)
);
