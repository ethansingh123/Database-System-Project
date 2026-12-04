-- Creating tables --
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

-- Data for each table --

-- Data for Person --
INSERT INTO Person VALUES('100000001', 'James', 'Anderson', 'M', '1428 Oak Street Columbus OH 43215', 'james.anderson001@example.com', '614-555-0100');
INSERT INTO Person VALUES('100000002', 'Emily', 'Thompson', 'R', '2356 Maple Avenue Columbus OH 43201', 'emily.thompson002@example.com', '614-555-0101');
INSERT INTO Person VALUES('100000003', 'Michael', 'Roberts', 'J', '781 Pine Road Columbus OH 43220', 'michael.roberts003@example.com', '614-555-0102');
INSERT INTO Person VALUES('100000004', 'Sarah', 'Mitchell', 'A', '1920 High Street Columbus OH 43210', 'sarah.mitchell004@example.com', '614-555-0103');
INSERT INTO Person VALUES('100000005', 'David', 'Campbell', 'L', '564 Broad Street Columbus OH 43215', 'david.campbell005@example.com', '614-555-0104');
INSERT INTO Person VALUES('100000006', 'Jessica', 'Turner', 'E', '834 Summit Street Columbus OH 43202', 'jessica.turner006@example.com', '614-555-0105');
INSERT INTO Person VALUES('100000007', 'Christopher', 'Parker', 'D', '2914 Riverside Drive Columbus OH 43221', 'christopher.parker007@example.com', '614-555-0106');
INSERT INTO Person VALUES('100000008', 'Amanda', 'Evans', 'K', '1650 King Avenue Columbus OH 43212', 'amanda.evans008@example.com', '614-555-0107');
INSERT INTO Person VALUES('100000009', 'Daniel', 'Edwards', 'T', '4520 Olentangy River Road Columbus OH 43214', 'daniel.edwards009@example.com', '614-555-0108');
INSERT INTO Person VALUES('100000010', 'Melissa', 'Collins', 'B', '928 Neil Avenue Columbus OH 43201', 'melissa.collins010@example.com', '614-555-0109');
INSERT INTO Person VALUES('100000011', 'Matthew', 'Stewart', 'C', '1742 Indianola Avenue Columbus OH 43201', 'matthew.stewart011@example.com', '614-555-0110');
INSERT INTO Person VALUES('100000012', 'Jennifer', 'Morris', 'S', '3050 Kenny Road Columbus OH 43221', 'jennifer.morris012@example.com', '614-555-0111');
INSERT INTO Person VALUES('100000013', 'Andrew', 'Rogers', 'P', '811 W 5th Avenue Columbus OH 43212', 'andrew.rogers013@example.com', '614-555-0112');
INSERT INTO Person VALUES('100000014', 'Nicole', 'Reed', 'F', '2245 Morse Road Columbus OH 43229', 'nicole.reed014@example.com', '614-555-0113');
INSERT INTO Person VALUES('100000015', 'Joshua', 'Cook', 'H', '650 E Long Street Columbus OH 43215', 'joshua.cook015@example.com', '614-555-0114');
INSERT INTO Person VALUES('100000016', 'Stephanie', 'Morgan', 'W', '1430 S High Street Columbus OH 43207', 'stephanie.morgan016@example.com', '614-555-0115');
INSERT INTO Person VALUES('100000017', 'Brandon', 'Bell', 'G', '2798 Dublin Road Columbus OH 43221', 'brandon.bell017@example.com', '614-555-0116');
INSERT INTO Person VALUES('100000018', 'Laura', 'Murphy', 'N', '920 E Broad Street Columbus OH 43205', 'laura.murphy018@example.com', '614-555-0117');
INSERT INTO Person VALUES('100000019', 'Kevin', 'Bailey', 'O', '3675 Westerville Road Columbus OH 43224', 'kevin.bailey019@example.com', '614-555-0118');
INSERT INTO Person VALUES('100000020', 'Rachel', 'Rivera', 'I', '1180 Chambers Road Columbus OH 43212', 'rachel.rivera020@example.com', '614-555-0119');
INSERT INTO Person VALUES('100000021', 'Robert', 'Cooper', 'D', '2210 Main Street Columbus OH 43205', 'robert.cooper021@example.com', '614-555-0120');
INSERT INTO Person VALUES('100000022', 'Elizabeth', 'Richardson', 'M', '1580 Schrock Road Columbus OH 43229', 'elizabeth.richardson022@example.com', '614-555-0121');
INSERT INTO Person VALUES('100000023', 'Anthony', 'Cox', 'J', '7800 Sawmill Road Dublin OH 43016', 'anthony.cox023@example.com', '614-555-0122');
INSERT INTO Person VALUES('100000024', 'Michelle', 'Howard', 'L', '5120 Frantz Road Dublin OH 43017', 'michelle.howard024@example.com', '614-555-0123');
INSERT INTO Person VALUES('100000025', 'Steven', 'Ward', 'A', '1900 Hard Road Columbus OH 43235', 'steven.ward025@example.com', '614-555-0124');
INSERT INTO Person VALUES('100000026', 'Kimberly', 'Torres', 'R', '6250 Riverside Drive Dublin OH 43017', 'kimberly.torres026@example.com', '614-555-0125');
INSERT INTO Person VALUES('100000027', 'Thomas', 'Peterson', 'E', '1400 Bethel Road Columbus OH 43220', 'thomas.peterson027@example.com', '614-555-0126');
INSERT INTO Person VALUES('100000028', 'Angela', 'Gray', 'C', '8450 Sancus Boulevard Columbus OH 43240', 'angela.gray028@example.com', '614-555-0127');
INSERT INTO Person VALUES('100000029', 'Charles', 'Ramirez', 'T', '3200 Fishinger Boulevard Hilliard OH 43026', 'charles.ramirez029@example.com', '614-555-0128');
INSERT INTO Person VALUES('100000030', 'Rebecca', 'James', 'B', '4600 Cemetery Road Hilliard OH 43026', 'rebecca.james030@example.com', '614-555-0129');
INSERT INTO Person VALUES('100000031', 'Mark', 'Watson', 'K', '1500 E Dorothy Lane Kettering OH 45429', 'mark.watson031@example.com', '937-555-0130');
INSERT INTO Person VALUES('100000032', 'Christina', 'Brooks', 'S', '2200 Far Hills Avenue Dayton OH 45419', 'christina.brooks032@example.com', '937-555-0131');
INSERT INTO Person VALUES('100000033', 'Paul', 'Kelly', 'M', '875 Wayne Avenue Dayton OH 45410', 'paul.kelly033@example.com', '937-555-0132');
INSERT INTO Person VALUES('100000034', 'Heather', 'Sanders', 'J', '3100 Wilmington Pike Kettering OH 45429', 'heather.sanders034@example.com', '937-555-0133');
INSERT INTO Person VALUES('100000035', 'George', 'Price', 'L', '1420 Brown Street Dayton OH 45409', 'george.price035@example.com', '937-555-0134');
INSERT INTO Person VALUES('100000036', 'Deborah', 'Bennett', 'F', '6500 Brandt Pike Huber Heights OH 45424', 'deb.bennett036@example.com', '937-555-0135');
INSERT INTO Person VALUES('100000037', 'Edward', 'Wood', 'H', '1850 Needmore Road Dayton OH 45414', 'edward.wood037@example.com', '937-555-0136');
INSERT INTO Person VALUES('100000038', 'Patricia', 'Barnes', 'W', '4200 Far Hills Avenue Kettering OH 45429', 'patricia.barnes038@example.com', '937-555-0137');
INSERT INTO Person VALUES('100000039', 'Ryan', 'Ross', 'G', '9300 Kingsridge Drive Dayton OH 45458', 'ryan.ross039@example.com', '937-555-0138');
INSERT INTO Person VALUES('100000040', 'Victoria', 'Henderson', 'N', '2750 Wilmington Pike Dayton OH 45419', 'victoria.henderson040@example.com', '937-555-0139');
INSERT INTO Person VALUES('100000041', 'Daniel', 'Coleman', 'O', '1820 Euclid Avenue Cleveland OH 44115', 'daniel.coleman041@example.com', '216-555-0140');
INSERT INTO Person VALUES('100000042', 'Olivia', 'Jenkins', 'I', '950 W 25th Street Cleveland OH 44113', 'olivia.jenkins042@example.com', '216-555-0141');
INSERT INTO Person VALUES('100000043', 'Jason', 'Perry', 'D', '3200 Clifton Boulevard Cleveland OH 44113', 'jason.perry043@example.com', '216-555-0142');
INSERT INTO Person VALUES('100000044', 'Samantha', 'Powell', 'M', '1450 E 55th Street Cleveland OH 44103', 'samantha.powell044@example.com', '216-555-0143');
INSERT INTO Person VALUES('100000045', 'Eric', 'Long', 'J', '7600 Detroit Avenue Cleveland OH 44102', 'eric.long045@example.com', '216-555-0144');
INSERT INTO Person VALUES('100000046', 'Christine', 'Patterson', 'R', '2100 Cedar Avenue Cleveland OH 44115', 'christine.patterson046@example.com', '216-555-0145');
INSERT INTO Person VALUES('100000047', 'Justin', 'Hughes', 'A', '3850 Rocky River Drive Cleveland OH 44111', 'justin.hughes047@example.com', '216-555-0146');
INSERT INTO Person VALUES('100000048', 'Brenda', 'Flores', 'L', '1120 Carnegie Avenue Cleveland OH 44115', 'brenda.flores048@example.com', '216-555-0147');
INSERT INTO Person VALUES('100000049', 'Patrick', 'Washington', 'C', '5400 Broadview Road Cleveland OH 44134', 'patrick.washington049@example.com', '216-555-0148');
INSERT INTO Person VALUES('100000050', 'Laura', 'Butler', 'S', '2750 Mayfield Road Cleveland Heights OH 44118', 'laura.butler050@example.com', '216-555-0149');
INSERT INTO Person VALUES('100000051', 'Jonathan', 'Simmons', 'P', '1300 Vine Street Cincinnati OH 45202', 'jonathan.simmons051@example.com', '513-555-0150');
INSERT INTO Person VALUES('100000052', 'Rebecca', 'Foster', 'E', '2450 Gilbert Avenue Cincinnati OH 45206', 'rebecca.foster052@example.com', '513-555-0151');
INSERT INTO Person VALUES('100000053', 'Gregory', 'Gonzales', 'T', '7800 Montgomery Road Cincinnati OH 45236', 'gregory.gonzales053@example.com', '513-555-0152');
INSERT INTO Person VALUES('100000054', 'Anna', 'Bryant', 'B', '1650 Madison Road Cincinnati OH 45206', 'anna.bryant054@example.com', '513-555-0153');
INSERT INTO Person VALUES('100000055', 'Alexander', 'Alexander', 'K', '3200 Erie Avenue Cincinnati OH 45208', 'alexander.alexander055@example.com', '513-555-0154');
INSERT INTO Person VALUES('100000056', 'Christine', 'Russell', 'F', '950 Vine Street Cincinnati OH 45202', 'christine.russell056@example.com', '513-555-0155');
INSERT INTO Person VALUES('100000057', 'Samuel', 'Griffin', 'W', '4100 Glenway Avenue Cincinnati OH 45205', 'samuel.griffin057@example.com', '513-555-0156');
INSERT INTO Person VALUES('100000058', 'Megan', 'Diaz', 'G', '2250 Dana Avenue Cincinnati OH 45208', 'megan.diaz058@example.com', '513-555-0157');
INSERT INTO Person VALUES('100000059', 'Jeremy', 'Hayes', 'N', '6000 Wooster Pike Cincinnati OH 45227', 'jeremy.hayes059@example.com', '513-555-0158');
INSERT INTO Person VALUES('100000060', 'Laura', 'Myers', 'O', '1800 Race Street Cincinnati OH 45202', 'laura.myers060@example.com', '513-555-0159');
INSERT INTO Person VALUES('100000061', 'Brandon', 'Ford', 'I', '1200 Monroe Street Toledo OH 43604', 'brandon.ford061@example.com', '419-555-0160');
INSERT INTO Person VALUES('100000062', 'Alexis', 'Hamilton', 'D', '3400 Secor Road Toledo OH 43606', 'alexis.hamilton062@example.com', '419-555-0161');
INSERT INTO Person VALUES('100000063', 'Steven', 'Graham', 'M', '750 Cherry Street Toledo OH 43604', 'steven.graham063@example.com', '419-555-0162');
INSERT INTO Person VALUES('100000064', 'Monica', 'Sullivan', 'J', '2150 Central Avenue Toledo OH 43606', 'monica.sullivan064@example.com', '419-555-0163');
INSERT INTO Person VALUES('100000065', 'Peter', 'Wallace', 'L', '5200 Monroe Street Toledo OH 43623', 'peter.wallace065@example.com', '419-555-0164');
INSERT INTO Person VALUES('100000066', 'Danielle', 'Woods', 'A', '1800 Arlington Avenue Toledo OH 43614', 'danielle.woods066@example.com', '419-555-0165');
INSERT INTO Person VALUES('100000067', 'Keith', 'Cole', 'R', '950 Phillips Avenue Toledo OH 43612', 'keith.cole067@example.com', '419-555-0166');
INSERT INTO Person VALUES('100000068', 'Erin', 'West', 'C', '3300 Glendale Avenue Toledo OH 43614', 'erin.west068@example.com', '419-555-0167');
INSERT INTO Person VALUES('100000069', 'Scott', 'Jordan', 'T', '1450 Laskey Road Toledo OH 43612', 'scott.jordan069@example.com', '419-555-0168');
INSERT INTO Person VALUES('100000070', 'Natalie', 'Owens', 'B', '2700 Tremainsville Road Toledo OH 43613', 'natalie.owens070@example.com', '419-555-0169');
INSERT INTO Person VALUES('100000071', 'Mark', 'Reynolds', 'H', '1200 Market Street Akron OH 44313', 'mark.reynolds071@example.com', '330-555-0170');
INSERT INTO Person VALUES('100000072', 'Paula', 'Fisher', 'S', '2300 West Market Street Akron OH 44313', 'paula.fisher072@example.com', '330-555-0171');
INSERT INTO Person VALUES('100000073', 'Timothy', 'Ellis', 'M', '850 E Exchange Street Akron OH 44306', 'timothy.ellis073@example.com', '330-555-0172');
INSERT INTO Person VALUES('100000074', 'Andrea', 'Harrison', 'J', '1600 Copley Road Akron OH 44320', 'andrea.harrison074@example.com', '330-555-0173');
INSERT INTO Person VALUES('100000075', 'Frank', 'Gibson', 'E', '3200 Arlington Road Akron OH 44312', 'frank.gibson075@example.com', '330-555-0174');
INSERT INTO Person VALUES('100000076', 'Sharon', 'McDonald', 'K', '950 Tallmadge Avenue Akron OH 44310', 'sharon.mcdonald076@example.com', '330-555-0175');
INSERT INTO Person VALUES('100000077', 'Raymond', 'Cruz', 'P', '1750 Portage Trail Cuyahoga Falls OH 44223', 'raymond.cruz077@example.com', '330-555-0176');
INSERT INTO Person VALUES('100000078', 'Christine', 'Marshall', 'F', '4100 State Road Cuyahoga Falls OH 44223', 'christine.marshall078@example.com', '330-555-0177');
INSERT INTO Person VALUES('100000079', 'Wayne', 'Ortiz', 'W', '1250 Canton Road Akron OH 44312', 'wayne.ortiz079@example.com', '330-555-0178');
INSERT INTO Person VALUES('100000080', 'Monica', 'Gomez', 'N', '2650 Manchester Road Akron OH 44319', 'monica.gomez080@example.com', '330-555-0179');
INSERT INTO Person VALUES('100000081', 'Joseph', 'Murray', 'O', '1450 Bridge Street Dublin OH 43017', 'joseph.murray081@example.com', '614-555-0180');
INSERT INTO Person VALUES('100000082', 'Katherine', 'Freeman', 'I', '2200 Emerald Parkway Dublin OH 43016', 'katherine.freeman082@example.com', '614-555-0181');
INSERT INTO Person VALUES('100000083', 'Adam', 'Wells', 'D', '7500 Hospital Drive Dublin OH 43016', 'adam.wells083@example.com', '614-555-0182');
INSERT INTO Person VALUES('100000084', 'Julie', 'Webb', 'M', '3100 Tuttle Crossing Boulevard Dublin OH 43017', 'julie.webb084@example.com', '614-555-0183');
INSERT INTO Person VALUES('100000085', 'Patrick', 'Simpson', 'J', '1850 Hard Road Dublin OH 43016', 'patrick.simpson085@example.com', '614-555-0184');
INSERT INTO Person VALUES('100000086', 'Melissa', 'Stevens', 'R', '9200 Avery Road Dublin OH 43017', 'melissa.stevens086@example.com', '614-555-0185');
INSERT INTO Person VALUES('100000087', 'Keith', 'Tucker', 'A', '2600 Perimeter Drive Dublin OH 43017', 'keith.tucker087@example.com', '614-555-0186');
INSERT INTO Person VALUES('100000088', 'Shannon', 'Porter', 'L', '1400 Post Road Dublin OH 43016', 'shannon.porter088@example.com', '614-555-0187');
INSERT INTO Person VALUES('100000089', 'Gregory', 'Hunter', 'C', '4800 Blazer Parkway Dublin OH 43017', 'gregory.hunter089@example.com', '614-555-0188');
INSERT INTO Person VALUES('100000090', 'Debra', 'Hicks', 'S', '1750 Summit View Road Dublin OH 43017', 'debra.hicks090@example.com', '614-555-0189');
INSERT INTO Person VALUES('100000091', 'Steven', 'Crawford', 'P', '1250 Polaris Parkway Columbus OH 43240', 'steven.crawford091@example.com', '614-555-0190');
INSERT INTO Person VALUES('100000092', 'Rebecca', 'Henry', 'E', '2350 West Granville Road Columbus OH 43235', 'rebecca.henry092@example.com', '614-555-0191');
INSERT INTO Person VALUES('100000093', 'Jeffrey', 'Boyd', 'T', '8800 Lyra Drive Columbus OH 43240', 'jeffrey.boyd093@example.com', '614-555-0192');
INSERT INTO Person VALUES('100000094', 'Christine', 'Mason', 'B', '1450 Polaris Parkway Columbus OH 43240', 'christine.mason094@example.com', '614-555-0193');
INSERT INTO Person VALUES('100000095', 'Alan', 'Morales', 'K', '3200 Worthington Galena Road Columbus OH 43085', 'alan.morales095@example.com', '614-555-0194');
INSERT INTO Person VALUES('100000096', 'Teresa', 'Kennedy', 'F', '7500 High Cross Boulevard Columbus OH 43235', 'teresa.kennedy096@example.com', '614-555-0195');
INSERT INTO Person VALUES('100000097', 'Gregory', 'Warren', 'W', '1800 Polaris Parkway Columbus OH 43240', 'gregory.warren097@example.com', '614-555-0196');
INSERT INTO Person VALUES('100000098', 'Denise', 'Dixon', 'G', '2900 Snouffer Road Columbus OH 43235', 'denise.dixon098@example.com', '614-555-0197');
INSERT INTO Person VALUES('100000099', 'Peter', 'Ramos', 'N', '9500 Worthington Road Columbus OH 43085', 'peter.ramos099@example.com', '614-555-0198');
INSERT INTO Person VALUES('100000100', 'Angela', 'Reyes', 'O', '4100 Easton Way Columbus OH 43219', 'angela.reyes100@example.com', '614-555-0199');

-- Data for Manufacturer --
INSERT INTO Manufacturer VALUES('Manufacturer_01', 'OH', 'Columbus', '5000 Robotics Drive');
INSERT INTO Manufacturer VALUES('Manufacturer_02', 'OH', 'Cleveland', '1200 Manufacturing Way');
INSERT INTO Manufacturer VALUES('Manufacturer_03', 'MI', 'Detroit', '800 Automation Boulevard');
INSERT INTO Manufacturer VALUES('Manufacturer_04', 'PA', 'Pittsburgh', '2200 Industrial Avenue');
INSERT INTO Manufacturer VALUES('Manufacturer_05', 'IL', 'Chicago', '1500 Technology Parkway');
INSERT INTO Manufacturer VALUES('Manufacturer_06', 'IN', 'Indianapolis', '3100 Innovation Road');
INSERT INTO Manufacturer VALUES('Manufacturer_07', 'OH', 'Dayton', '4500 Engineering Lane');
INSERT INTO Manufacturer VALUES('Manufacturer_08', 'NY', 'Buffalo', '2700 Research Drive');

-- Data for Facility --
INSERT INTO Facility VALUES('OH', 'Columbus', '1000 Robot Way', '6145550101', 25, 50, '100000001');
INSERT INTO Facility VALUES('OH', 'Columbus', '2000 Automation Ave', '6145550102', 20, 40, '100000006');
INSERT INTO Facility VALUES('OH', 'Cleveland', '1500 Innovation Dr', '2165550103', 18, 35, '100000011');
INSERT INTO Facility VALUES('OH', 'Cincinnati', '2500 Robotics Blvd', '5135550104', 22, 45, '100000016');
INSERT INTO Facility VALUES('OH', 'Dayton', '3000 Warehouse Pkwy', '9375550105', 15, 30, '100000021');
INSERT INTO Facility VALUES('OH', 'Toledo', '3500 Tech Park Rd', '4195550106', 16, 32, '100000026');
INSERT INTO Facility VALUES('OH', 'Akron', '4000 Industrial Ave', '3305550107', 14, 28, '100000031');
INSERT INTO Facility VALUES('OH', 'Dublin', '4500 Research Loop', '6145550108', 20, 40, '100000036');

-- Data for Model --
INSERT INTO Model VALUES('MOD-001', 2023, 'HomeCare Companion', 12, 'Elderly companionship and daily activity assistance', NULL, NULL, NULL, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-002', 2024, 'LittleGuardian', 10, 'Childcare supervision and child safety monitoring', NULL, NULL, NULL, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-003', 2022, 'HealthMate', 8, 'Medication reminders and basic health monitoring', NULL, NULL, NULL, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-004', 2025, 'HomeClean Pro', 9.5, 'Automated home cleaning and vacuuming', NULL, NULL, NULL, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-005', 2024, 'KitchenAssist', 7.5, 'Meal preparation and cooking assistance', NULL, NULL, NULL, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-006', 2023, 'SafeHaven', 11, 'Home security monitoring and emergency alerts', NULL, NULL, NULL, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-007', 2025, 'SeniorSupport', 12, 'Assistance with mobility and daily living tasks', NULL, NULL, NULL, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-008', 2022, 'ChildWatch', 9, 'Child safety monitoring and interactive supervision', NULL, NULL, NULL, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-009', 2024, 'WellnessCheck', 10, 'Health readings and wellness check reminders', NULL, NULL, NULL, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-010', 2023, 'HouseholdHelper', 8.5, 'Laundry folding and household organization', NULL, NULL, NULL, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-011', 2024, 'CompanionPlus', 13, 'Social interaction and companionship for older adults', NULL, NULL, NULL, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-012', 2023, 'MealMaster', 9, 'Meal preparation and kitchen assistance', NULL, NULL, NULL, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-013', 2025, 'MedReminder', 11, 'Medication scheduling and reminder assistance', NULL, NULL, NULL, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-014', 2022, 'HomeSanitize', 7.5, 'Disinfection and surface sanitizing', NULL, NULL, NULL, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-015', 2024, 'PetCare Assistant', 8, 'Pet feeding and routine household pet care', NULL, NULL, NULL, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-016', 2023, 'FamilyGuardian', 12, 'Home security patrol and intrusion detection', NULL, NULL, NULL, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-017', 2025, 'MobilityMate', 10, 'Indoor mobility support and item retrieval', NULL, NULL, NULL, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-018', 2022, 'HealthMonitor Home', 9, 'Health monitoring and wellness notifications', NULL, NULL, NULL, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-019', 2024, 'SmartCook', 8.5, 'Cooking support and kitchen task assistance', NULL, NULL, NULL, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-020', 2023, 'NeatHome', 10, 'Floor cleaning and household tidying', NULL, NULL, NULL, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-021', 2024, 'ElderCare Connect', 12, 'Elderly care reminders and daily routine assistance', NULL, NULL, NULL, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-022', 2023, 'BabySafe Monitor', 10, 'Nursery monitoring and child safety alerts', NULL, NULL, NULL, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-023', 2025, 'HomeHealth Plus', 9, 'Non-diagnostic health monitoring and appointment reminders', NULL, NULL, NULL, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-024', 2022, 'KitchenCompanion', 8, 'Food preparation and cooking assistance', NULL, NULL, NULL, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-025', 2024, 'SecureHome Rover', 11, 'Indoor security patrol and hazard detection', NULL, NULL, NULL, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-026', 2023, 'DailyLiving Assistant', 13, 'Assistance with daily household activities', NULL, NULL, NULL, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-027', 2025, 'CleanSweep Home', 9, 'Vacuuming mopping and floor cleaning', NULL, NULL, NULL, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-028', 2022, 'SeniorWell Companion', 12, 'Companionship and scheduled wellness check-ins', NULL, NULL, NULL, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-029', 2024, 'ChildCare Buddy', 10, 'Child activity support and caregiver notifications', NULL, NULL, NULL, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-030', 2023, 'HomeChef Assistant', 8.5, 'Meal planning and cooking assistance', NULL, NULL, NULL, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-031', 2024, 'Guardian 360', 12, 'Home security surveillance and emergency notification', NULL, NULL, NULL, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-032', 2023, 'AccessibleHome Helper', 11, 'Mobility assistance and household item retrieval', NULL, NULL, NULL, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-033', 2025, 'Wellness Companion', 9.5, 'Daily health reminders and basic wellness tracking', NULL, NULL, NULL, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-034', 2022, 'FreshKitchen Robot', 8, 'Kitchen assistance and meal preparation', NULL, NULL, NULL, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-035', 2024, 'HomeCare Cleaner', 10, 'Floor cleaning and household sanitation', NULL, NULL, NULL, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-036', 2023, 'SeniorAssist Pro', 13, 'Senior daily living support and emergency alerts', NULL, NULL, NULL, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-037', 2025, 'FamilyWatch', 10, 'Child and household safety monitoring', NULL, NULL, NULL, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-038', 2022, 'HealthAssist Rover', 9, 'Health monitoring and medication reminders', NULL, NULL, NULL, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-039', 2024, 'HomeTask Companion', 8.5, 'Household organization and routine assistance', NULL, NULL, NULL, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-040', 2023, 'AllPurpose Home Assistant', 11, 'Multi-purpose home assistance for everyday tasks', NULL, NULL, NULL, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-041', 2025, 'Autonomous Delivery Van', NULL, NULL, 500, 150, 65, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-042', 2024, 'Robo-Taxi Urban', NULL, NULL, 400, 120, 60, 'Manufacturer_02');
INSERT INTO Model VALUES('MOD-043', 2025, 'Autonomous Shuttle', NULL, NULL, 800, 200, 55, 'Manufacturer_03');
INSERT INTO Model VALUES('MOD-044', 2023, 'Freight Rover Car', NULL, NULL, 600, 140, 50, 'Manufacturer_04');
INSERT INTO Model VALUES('MOD-045', 2024, 'Autonomous Courier', NULL, NULL, 300, 110, 65, 'Manufacturer_05');
INSERT INTO Model VALUES('MOD-046', 2025, 'Express Transit Pod', NULL, NULL, 450, 130, 60, 'Manufacturer_06');
INSERT INTO Model VALUES('MOD-047', 2023, 'Heavy Duty Transport Car', NULL, NULL, 1000, 250, 50, 'Manufacturer_07');
INSERT INTO Model VALUES('MOD-048', 2024, 'Smart Passenger Pod', NULL, NULL, 350, 125, 65, 'Manufacturer_08');
INSERT INTO Model VALUES('MOD-049', 2025, 'Autonomous Utility Car', NULL, NULL, 550, 160, 60, 'Manufacturer_01');
INSERT INTO Model VALUES('MOD-050', 2025, 'Long-Range Autonomous Cruiser', NULL, NULL, 400, 300, 75, 'Manufacturer_02');

-- Data for Employee --
INSERT INTO Employee VALUES('100000001', 'Facility Manager', 78000.00, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Employee VALUES('100000002', 'Robot Technician', 62000.00, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Employee VALUES('100000003', 'Delivery Coordinator', 54000.00, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Employee VALUES('100000004', 'Customer Service Representative', 46000.00, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Employee VALUES('100000005', 'Maintenance Specialist', 59000.00, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Employee VALUES('100000006', 'Facility Manager', 76000.00, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Employee VALUES('100000007', 'Robot Technician', 61000.00, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Employee VALUES('100000008', 'Delivery Coordinator', 53000.00, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Employee VALUES('100000009', 'Customer Service Representative', 45000.00, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Employee VALUES('100000010', 'Maintenance Specialist', 58000.00, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Employee VALUES('100000011', 'Facility Manager', 79000.00, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Employee VALUES('100000012', 'Robot Technician', 63000.00, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Employee VALUES('100000013', 'Delivery Coordinator', 55000.00, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Employee VALUES('100000014', 'Customer Service Representative', 47000.00, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Employee VALUES('100000015', 'Maintenance Specialist', 60000.00, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Employee VALUES('100000016', 'Facility Manager', 77000.00, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Employee VALUES('100000017', 'Robot Technician', 62000.00, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Employee VALUES('100000018', 'Delivery Coordinator', 54000.00, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Employee VALUES('100000019', 'Customer Service Representative', 46000.00, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Employee VALUES('100000020', 'Maintenance Specialist', 59000.00, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Employee VALUES('100000021', 'Facility Manager', 75000.00, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Employee VALUES('100000022', 'Robot Technician', 60000.00, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Employee VALUES('100000023', 'Delivery Coordinator', 52000.00, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Employee VALUES('100000024', 'Customer Service Representative', 44000.00, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Employee VALUES('100000025', 'Maintenance Specialist', 57000.00, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Employee VALUES('100000026', 'Facility Manager', 74000.00, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Employee VALUES('100000027', 'Robot Technician', 61000.00, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Employee VALUES('100000028', 'Delivery Coordinator', 53000.00, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Employee VALUES('100000029', 'Customer Service Representative', 45000.00, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Employee VALUES('100000030', 'Maintenance Specialist', 58000.00, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Employee VALUES('100000031', 'Facility Manager', 76000.00, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Employee VALUES('100000032', 'Robot Technician', 62000.00, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Employee VALUES('100000033', 'Delivery Coordinator', 54000.00, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Employee VALUES('100000034', 'Customer Service Representative', 46000.00, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Employee VALUES('100000035', 'Maintenance Specialist', 59000.00, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Employee VALUES('100000036', 'Facility Manager', 78000.00, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Employee VALUES('100000037', 'Robot Technician', 63000.00, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Employee VALUES('100000038', 'Delivery Coordinator', 55000.00, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Employee VALUES('100000039', 'Customer Service Representative', 47000.00, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Employee VALUES('100000040', 'Maintenance Specialist', 60000.00, 'OH', 'Dublin', '4500 Research Loop');

-- Data for Customer --
INSERT INTO Customer VALUES('100000041', '2025-01-15', 4, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000042', '2025-02-03', 7, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000043', '2025-02-18', 12, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000044', '2025-03-10', 3, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000045', '2025-03-22', 9, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000046', '2025-04-05', 15, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000047', '2025-04-19', 6, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000048', '2025-05-02', 5, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000049', '2025-05-16', 11, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000050', '2025-06-01', 8, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000051', '2025-06-14', 2, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000052', '2025-07-03', 14, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000053', '2025-07-20', 6, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000054', '2025-08-08', 10, 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Customer VALUES('100000055', '2025-08-22', 4, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000056', '2025-09-05', 9, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000057', '2025-09-19', 13, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000058', '2025-10-04', 3, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000059', '2025-10-18', 7, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000060', '2025-11-02', 16, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000061', '2025-11-16', 5, 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Customer VALUES('100000062', '2025-12-01', 6, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000063', '2025-12-15', 12, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000064', '2026-01-08', 8, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000065', '2026-01-22', 4, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000066', '2026-02-05', 15, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000067', '2026-02-19', 9, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000068', '2026-03-04', 3, 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Customer VALUES('100000069', '2026-03-18', 7, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000070', '2026-04-01', 11, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000071', '2026-04-15', 5, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000072', '2026-04-29', 14, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000073', '2026-05-13', 2, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000074', '2026-05-27', 8, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000075', '2026-06-10', 10, 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Customer VALUES('100000076', '2026-06-24', 6, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000077', '2026-07-08', 13, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000078', '2026-07-22', 4, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000079', '2026-08-05', 9, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000080', '2026-08-19', 15, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000081', '2026-09-02', 5, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000082', '2026-09-16', 11, 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Customer VALUES('100000083', '2026-01-12', 3, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000084', '2026-02-09', 8, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000085', '2026-03-09', 12, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000086', '2026-04-06', 6, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000087', '2026-05-04', 14, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000088', '2026-06-01', 4, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000089', '2026-06-29', 9, 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Customer VALUES('100000090', '2026-07-13', 5, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000091', '2026-07-27', 10, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000092', '2026-08-10', 3, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000093', '2026-08-24', 7, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000094', '2026-09-07', 13, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000095', '2026-09-21', 6, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000096', '2026-10-05', 11, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000097', '2026-10-12', 4, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000098', '2026-10-19', 8, 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Customer VALUES('100000099', '2026-10-22', 2, 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Customer VALUES('100000100', '2026-10-26', 9, 'OH', 'Cleveland', '1500 Innovation Dr');

-- Data for Driverless_Car --
INSERT INTO Driverless_Car VALUES('DC-001', 'OH-RNT-1001', 'Available', '2028-03-15', 'MOD-041');
INSERT INTO Driverless_Car VALUES('DC-002', 'OH-RNT-1002', 'Available', '2028-04-20', 'MOD-041');
INSERT INTO Driverless_Car VALUES('DC-003', 'OH-RNT-1003', 'Available', '2027-11-30', 'MOD-042');
INSERT INTO Driverless_Car VALUES('DC-004', 'OH-RNT-1004', 'Available', '2028-06-10', 'MOD-042');
INSERT INTO Driverless_Car VALUES('DC-005', 'OH-RNT-1005', 'Available', '2027-09-22', 'MOD-043');
INSERT INTO Driverless_Car VALUES('DC-006', 'OH-RNT-1006', 'Available', '2028-01-18', 'MOD-043');
INSERT INTO Driverless_Car VALUES('DC-007', 'OH-RNT-1007', 'Available', '2027-12-05', 'MOD-044');
INSERT INTO Driverless_Car VALUES('DC-008', 'OH-RNT-1008', 'Available', '2028-05-14', 'MOD-044');
INSERT INTO Driverless_Car VALUES('DC-009', 'OH-RNT-1009', 'Available', '2028-02-28', 'MOD-045');
INSERT INTO Driverless_Car VALUES('DC-010', 'OH-RNT-1010', 'Available', '2027-10-16', 'MOD-045');
INSERT INTO Driverless_Car VALUES('DC-011', 'OH-RNT-1011', 'Available', '2028-07-21', 'MOD-046');
INSERT INTO Driverless_Car VALUES('DC-012', 'OH-RNT-1012', 'Available', '2027-08-31', 'MOD-046');
INSERT INTO Driverless_Car VALUES('DC-013', 'OH-RNT-1013', 'Available', '2028-03-09', 'MOD-047');
INSERT INTO Driverless_Car VALUES('DC-014', 'OH-RNT-1014', 'Available', '2028-06-25', 'MOD-047');
INSERT INTO Driverless_Car VALUES('DC-015', 'OH-RNT-1015', 'Available', '2027-11-12', 'MOD-048');
INSERT INTO Driverless_Car VALUES('DC-016', 'OH-RNT-1016', 'Available', '2028-04-02', 'MOD-048');
INSERT INTO Driverless_Car VALUES('DC-017', 'OH-RNT-1017', 'Available', '2027-09-19', 'MOD-049');
INSERT INTO Driverless_Car VALUES('DC-018', 'OH-RNT-1018', 'Available', '2028-01-30', 'MOD-049');
INSERT INTO Driverless_Car VALUES('DC-019', 'OH-RNT-1019', 'Available', '2028-05-08', 'MOD-050');
INSERT INTO Driverless_Car VALUES('DC-020', 'OH-RNT-1020', 'Available', '2027-12-17', 'MOD-050');
INSERT INTO Driverless_Car VALUES('DC-021', 'OH-RNT-1021', 'Available', '2028-02-11', 'MOD-041');
INSERT INTO Driverless_Car VALUES('DC-022', 'OH-RNT-1022', 'Available', '2027-10-29', 'MOD-042');
INSERT INTO Driverless_Car VALUES('DC-023', 'OH-RNT-1023', 'Available', '2028-06-03', 'MOD-043');
INSERT INTO Driverless_Car VALUES('DC-024', 'OH-RNT-1024', 'Available', '2028-03-27', 'MOD-044');
INSERT INTO Driverless_Car VALUES('DC-025', 'OH-RNT-1025', 'Available', '2027-08-14', 'MOD-045');
INSERT INTO Driverless_Car VALUES('DC-026', 'OH-RNT-1026', 'Available', '2028-05-19', 'MOD-046');
INSERT INTO Driverless_Car VALUES('DC-027', 'OH-RNT-1027', 'Available', '2027-11-25', 'MOD-047');
INSERT INTO Driverless_Car VALUES('DC-028', 'OH-RNT-1028', 'Available', '2028-01-07', 'MOD-048');
INSERT INTO Driverless_Car VALUES('DC-029', 'OH-RNT-1029', 'Available', '2028-04-16', 'MOD-049');
INSERT INTO Driverless_Car VALUES('DC-030', 'OH-RNT-1030', 'Available', '2027-09-03', 'MOD-050');
INSERT INTO Driverless_Car VALUES('DC-031', 'OH-RNT-1031', 'Available', '2028-07-12', 'MOD-041');
INSERT INTO Driverless_Car VALUES('DC-032', 'OH-RNT-1032', 'Available', '2027-12-21', 'MOD-042');
INSERT INTO Driverless_Car VALUES('DC-033', 'OH-RNT-1033', 'Available', '2028-02-06', 'MOD-043');
INSERT INTO Driverless_Car VALUES('DC-034', 'OH-RNT-1034', 'Available', '2028-05-27', 'MOD-044');
INSERT INTO Driverless_Car VALUES('DC-035', 'OH-RNT-1035', 'Available', '2027-10-08', 'MOD-045');
INSERT INTO Driverless_Car VALUES('DC-036', 'OH-RNT-1036', 'Available', '2028-03-18', 'MOD-046');
INSERT INTO Driverless_Car VALUES('DC-037', 'OH-RNT-1037', 'Available', '2027-08-25', 'MOD-047');
INSERT INTO Driverless_Car VALUES('DC-038', 'OH-RNT-1038', 'Available', '2028-06-14', 'MOD-048');
INSERT INTO Driverless_Car VALUES('DC-039', 'OH-RNT-1039', 'Available', '2028-01-24', 'MOD-049');
INSERT INTO Driverless_Car VALUES('DC-040', 'OH-RNT-1040', 'Available', '2027-11-06', 'MOD-050');

-- Data for Facility_Assets --
INSERT INTO Facility_Assets VALUES('ROB-001', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-002', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-003', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-004', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-005', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-006', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-007', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-008', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-009', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-010', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-011', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-012', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-013', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-014', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-015', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-016', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-017', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-018', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-019', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-020', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-021', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-022', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-023', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-024', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-025', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-026', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-027', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-028', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-029', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-030', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-031', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-032', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-033', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-034', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-035', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-036', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-037', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-038', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-039', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-040', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-041', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-042', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-043', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('ROB-044', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-045', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-046', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('ROB-047', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-048', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-049', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('ROB-050', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-051', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-052', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('ROB-053', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-054', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('ROB-055', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-056', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('ROB-057', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-058', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('ROB-059', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('ROB-060', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('DC-001', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-002', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-003', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-004', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-005', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-006', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-007', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-008', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-009', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-010', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('DC-011', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('DC-012', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('DC-013', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('DC-014', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('DC-015', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('DC-016', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('DC-017', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('DC-018', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('DC-019', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('DC-020', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('DC-021', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-022', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-023', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-024', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-025', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-026', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-027', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('DC-028', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Facility_Assets VALUES('DC-029', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('DC-030', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Facility_Assets VALUES('DC-031', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('DC-032', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Facility_Assets VALUES('DC-033', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('DC-034', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Facility_Assets VALUES('DC-035', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('DC-036', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Facility_Assets VALUES('DC-037', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Facility_Assets VALUES('DC-038', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Facility_Assets VALUES('DC-039', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Facility_Assets VALUES('DC-040', 'OH', 'Cincinnati', '2500 Robotics Blvd');

-- Data for Robot_Model_Sensory_Suite --
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-001', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-001', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-002', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-002', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-003', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-003', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-004', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-004', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-005', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-005', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-006', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-006', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-007', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-007', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-008', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-008', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-009', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-009', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-010', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-010', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-011', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-011', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-012', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-012', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-013', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-013', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-014', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-014', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-015', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-015', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-016', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-016', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-017', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-017', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-018', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-018', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-019', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-019', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-020', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-020', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-021', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-022', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-023', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-024', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-025', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-026', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-027', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-028', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-029', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-030', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-031', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-032', 'Ultrasonic');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-033', 'Computer_Vision');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-034', 'Thermal_Imaging');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-035', 'Motion_Detection');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-036', 'Environmental_Sensing');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-037', 'Infrared');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-038', 'Depth_Camera');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-039', 'LiDAR');
INSERT INTO Robot_Model_Sensory_Suite VALUES('MOD-040', 'Ultrasonic');

-- Data for Robot --
INSERT INTO Robot VALUES('ROB-001', 'Available', '2028-03-15', 'MOD-001');
INSERT INTO Robot VALUES('ROB-002', 'In Use', '2028-03-20', 'MOD-001');
INSERT INTO Robot VALUES('ROB-003', 'Available', '2028-04-20', 'MOD-002');
INSERT INTO Robot VALUES('ROB-004', 'Maintenance', '2027-11-30', 'MOD-003');
INSERT INTO Robot VALUES('ROB-005', 'Available', '2028-06-10', 'MOD-004');
INSERT INTO Robot VALUES('ROB-006', 'Available', '2028-06-12', 'MOD-004');
INSERT INTO Robot VALUES('ROB-007', 'Available', '2027-09-22', 'MOD-005');
INSERT INTO Robot VALUES('ROB-008', 'Available', '2028-01-18', 'MOD-006');
INSERT INTO Robot VALUES('ROB-009', 'In Use', '2027-12-05', 'MOD-007');
INSERT INTO Robot VALUES('ROB-010', 'Available', '2028-05-14', 'MOD-008');
INSERT INTO Robot VALUES('ROB-011', 'Available', '2028-02-28', 'MOD-009');
INSERT INTO Robot VALUES('ROB-012', 'Available', '2027-10-16', 'MOD-010');
INSERT INTO Robot VALUES('ROB-013', 'Available', '2028-07-21', 'MOD-011');
INSERT INTO Robot VALUES('ROB-014', 'In Use', '2028-07-25', 'MOD-011');
INSERT INTO Robot VALUES('ROB-015', 'Available', '2027-08-31', 'MOD-012');
INSERT INTO Robot VALUES('ROB-016', 'Available', '2028-03-09', 'MOD-013');
INSERT INTO Robot VALUES('ROB-017', 'Available', '2028-06-25', 'MOD-014');
INSERT INTO Robot VALUES('ROB-018', 'Available', '2027-11-12', 'MOD-015');
INSERT INTO Robot VALUES('ROB-019', 'Available', '2028-04-02', 'MOD-016');
INSERT INTO Robot VALUES('ROB-020', 'In Use', '2028-04-05', 'MOD-016');
INSERT INTO Robot VALUES('ROB-021', 'Available', '2027-09-19', 'MOD-017');
INSERT INTO Robot VALUES('ROB-022', 'Available', '2028-01-30', 'MOD-018');
INSERT INTO Robot VALUES('ROB-023', 'Available', '2028-05-08', 'MOD-019');
INSERT INTO Robot VALUES('ROB-024', 'Available', '2027-12-17', 'MOD-020');
INSERT INTO Robot VALUES('ROB-025', 'Maintenance', '2027-12-20', 'MOD-020');
INSERT INTO Robot VALUES('ROB-026', 'Available', '2028-02-11', 'MOD-021');
INSERT INTO Robot VALUES('ROB-027', 'Available', '2027-10-29', 'MOD-022');
INSERT INTO Robot VALUES('ROB-028', 'Available', '2028-06-03', 'MOD-023');
INSERT INTO Robot VALUES('ROB-029', 'Available', '2028-03-27', 'MOD-024');
INSERT INTO Robot VALUES('ROB-030', 'Available', '2027-08-14', 'MOD-025');
INSERT INTO Robot VALUES('ROB-031', 'In Use', '2028-05-19', 'MOD-026');
INSERT INTO Robot VALUES('ROB-032', 'Available', '2027-11-25', 'MOD-027');
INSERT INTO Robot VALUES('ROB-033', 'Available', '2028-01-07', 'MOD-028');
INSERT INTO Robot VALUES('ROB-034', 'Available', '2028-04-16', 'MOD-029');
INSERT INTO Robot VALUES('ROB-035', 'Available', '2027-09-03', 'MOD-030');
INSERT INTO Robot VALUES('ROB-036', 'Available', '2028-07-12', 'MOD-031');
INSERT INTO Robot VALUES('ROB-037', 'In Use', '2028-07-15', 'MOD-031');
INSERT INTO Robot VALUES('ROB-038', 'Available', '2027-12-21', 'MOD-032');
INSERT INTO Robot VALUES('ROB-039', 'Available', '2028-02-06', 'MOD-033');
INSERT INTO Robot VALUES('ROB-040', 'Available', '2028-05-27', 'MOD-034');
INSERT INTO Robot VALUES('ROB-041', 'Available', '2027-10-08', 'MOD-035');
INSERT INTO Robot VALUES('ROB-042', 'Available', '2028-03-18', 'MOD-036');
INSERT INTO Robot VALUES('ROB-043', 'Available', '2027-08-25', 'MOD-037');
INSERT INTO Robot VALUES('ROB-044', 'Available', '2028-06-14', 'MOD-038');
INSERT INTO Robot VALUES('ROB-045', 'Available', '2028-01-24', 'MOD-039');
INSERT INTO Robot VALUES('ROB-046', 'Available', '2027-11-06', 'MOD-040');
INSERT INTO Robot VALUES('ROB-047', 'In Use', '2028-03-16', 'MOD-001');
INSERT INTO Robot VALUES('ROB-048', 'Available', '2028-04-22', 'MOD-002');
INSERT INTO Robot VALUES('ROB-049', 'Available', '2028-06-11', 'MOD-004');
INSERT INTO Robot VALUES('ROB-050', 'Available', '2027-12-06', 'MOD-007');
INSERT INTO Robot VALUES('ROB-051', 'Available', '2028-07-22', 'MOD-011');
INSERT INTO Robot VALUES('ROB-052', 'Available', '2028-04-03', 'MOD-016');
INSERT INTO Robot VALUES('ROB-053', 'Available', '2027-12-18', 'MOD-020');
INSERT INTO Robot VALUES('ROB-054', 'Available', '2028-08-15', 'MOD-025');
INSERT INTO Robot VALUES('ROB-055', 'Available', '2028-05-20', 'MOD-026');
INSERT INTO Robot VALUES('ROB-056', 'Available', '2028-07-13', 'MOD-031');
INSERT INTO Robot VALUES('ROB-057', 'Available', '2028-03-19', 'MOD-036');
INSERT INTO Robot VALUES('ROB-058', 'Available', '2028-01-25', 'MOD-039');
INSERT INTO Robot VALUES('ROB-059', 'Available', '2027-11-07', 'MOD-040');
INSERT INTO Robot VALUES('ROB-060', 'Available', '2028-06-15', 'MOD-038');

-- Data for Supply_Order --
INSERT INTO Supply_Order VALUES(1001, 'Robot Parts', 2450.00, 'Delivered', 'Manufacturer_01', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Supply_Order VALUES(1002, 'Sensory Equipment', 1875.50, 'Delivered', 'Manufacturer_02', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Supply_Order VALUES(1003, 'Replacement Batteries', 3200.00, 'Pending', 'Manufacturer_03', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Supply_Order VALUES(1004, 'Maintenance Supplies', 950.75, 'Delivered', 'Manufacturer_04', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Supply_Order VALUES(1005, 'Robot Accessories', 1425.00, 'Processing', 'Manufacturer_05', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Supply_Order VALUES(1006, 'Robot Parts', 2750.00, 'Delivered', 'Manufacturer_06', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Supply_Order VALUES(1007, 'Sensory Equipment', 2100.00, 'Delivered', 'Manufacturer_07', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Supply_Order VALUES(1008, 'Replacement Batteries', 3650.00, 'Pending', 'Manufacturer_08', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Supply_Order VALUES(1009, 'Maintenance Supplies', 1125.25, 'Delivered', 'Manufacturer_01', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Supply_Order VALUES(1010, 'Robot Accessories', 1675.00, 'Delivered', 'Manufacturer_02', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Supply_Order VALUES(1011, 'Robot Parts', 2950.00, 'Processing', 'Manufacturer_03', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Supply_Order VALUES(1012, 'Sensory Equipment', 2350.00, 'Delivered', 'Manufacturer_04', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Supply_Order VALUES(1013, 'Replacement Batteries', 3400.00, 'Delivered', 'Manufacturer_05', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Supply_Order VALUES(1014, 'Maintenance Supplies', 875.50, 'Pending', 'Manufacturer_06', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Supply_Order VALUES(1015, 'Robot Accessories', 1550.00, 'Delivered', 'Manufacturer_07', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Supply_Order VALUES(1016, 'Robot Parts', 3100.00, 'Delivered', 'Manufacturer_08', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Supply_Order VALUES(1017, 'Sensory Equipment', 1925.00, 'Processing', 'Manufacturer_01', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Supply_Order VALUES(1018, 'Replacement Batteries', 3850.00, 'Delivered', 'Manufacturer_02', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Supply_Order VALUES(1019, 'Maintenance Supplies', 1025.00, 'Delivered', 'Manufacturer_03', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Supply_Order VALUES(1020, 'Robot Accessories', 1800.75, 'Pending', 'Manufacturer_04', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Supply_Order VALUES(1021, 'Robot Parts', 2650.00, 'Delivered', 'Manufacturer_05', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Supply_Order VALUES(1022, 'Sensory Equipment', 2200.00, 'Delivered', 'Manufacturer_06', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Supply_Order VALUES(1023, 'Replacement Batteries', 3550.00, 'Processing', 'Manufacturer_07', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Supply_Order VALUES(1024, 'Maintenance Supplies', 975.00, 'Delivered', 'Manufacturer_08', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Supply_Order VALUES(1025, 'Robot Accessories', 1625.50, 'Delivered', 'Manufacturer_01', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Supply_Order VALUES(1026, 'Robot Parts', 2850.00, 'Pending', 'Manufacturer_02', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Supply_Order VALUES(1027, 'Sensory Equipment', 2050.00, 'Delivered', 'Manufacturer_03', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Supply_Order VALUES(1028, 'Replacement Batteries', 3900.00, 'Delivered', 'Manufacturer_04', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Supply_Order VALUES(1029, 'Maintenance Supplies', 1175.00, 'Processing', 'Manufacturer_05', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Supply_Order VALUES(1030, 'Robot Accessories', 1725.00, 'Delivered', 'Manufacturer_06', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Supply_Order VALUES(1031, 'Robot Parts', 3050.00, 'Delivered', 'Manufacturer_07', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Supply_Order VALUES(1032, 'Sensory Equipment', 2400.00, 'Pending', 'Manufacturer_08', 'OH', 'Dublin', '4500 Research Loop');
INSERT INTO Supply_Order VALUES(1033, 'Replacement Batteries', 3300.00, 'Delivered', 'Manufacturer_01', 'OH', 'Columbus', '1000 Robot Way');
INSERT INTO Supply_Order VALUES(1034, 'Maintenance Supplies', 925.00, 'Delivered', 'Manufacturer_02', 'OH', 'Columbus', '2000 Automation Ave');
INSERT INTO Supply_Order VALUES(1035, 'Robot Accessories', 1900.00, 'Processing', 'Manufacturer_03', 'OH', 'Cleveland', '1500 Innovation Dr');
INSERT INTO Supply_Order VALUES(1036, 'Robot Parts', 2750.50, 'Delivered', 'Manufacturer_04', 'OH', 'Cincinnati', '2500 Robotics Blvd');
INSERT INTO Supply_Order VALUES(1037, 'Sensory Equipment', 2150.00, 'Delivered', 'Manufacturer_05', 'OH', 'Dayton', '3000 Warehouse Pkwy');
INSERT INTO Supply_Order VALUES(1038, 'Replacement Batteries', 3750.00, 'Pending', 'Manufacturer_06', 'OH', 'Toledo', '3500 Tech Park Rd');
INSERT INTO Supply_Order VALUES(1039, 'Maintenance Supplies', 1075.00, 'Delivered', 'Manufacturer_07', 'OH', 'Akron', '4000 Industrial Ave');
INSERT INTO Supply_Order VALUES(1040, 'Robot Accessories', 1850.00, 'Delivered', 'Manufacturer_08', 'OH', 'Dublin', '4500 Research Loop');

-- Data for Maintenance_Request --
INSERT INTO Maintenance_Request VALUES(2001, 'Repair', 'Robot navigation sensor requires recalibration', '100000002', '100000041', 'ROB-001');
INSERT INTO Maintenance_Request VALUES(2002, 'Inspection', 'Inspect companion robot after reported mobility issue', '100000007', '100000042', 'ROB-002');
INSERT INTO Maintenance_Request VALUES(2003, 'Repair', 'Replace worn cleaning brushes and motor belt', '100000012', '100000043', 'ROB-003');
INSERT INTO Maintenance_Request VALUES(2004, 'Maintenance', 'Perform routine battery health inspection', '100000017', '100000044', 'ROB-004');
INSERT INTO Maintenance_Request VALUES(2005, 'Repair', 'Repair malfunctioning infrared sensor', '100000022', '100000045', 'ROB-005');
INSERT INTO Maintenance_Request VALUES(2006, 'Inspection', 'Inspect security robot camera and motion detection system', '100000027', '100000046', 'ROB-006');
INSERT INTO Maintenance_Request VALUES(2007, 'Repair', 'Replace damaged robotic arm attachment', '100000032', '100000047', 'ROB-007');
INSERT INTO Maintenance_Request VALUES(2008, 'Maintenance', 'Update robot software and test connectivity', '100000037', '100000048', 'ROB-008');
INSERT INTO Maintenance_Request VALUES(2009, 'Repair', 'Investigate unusual noise from mobility motor', '100000003', '100000049', 'ROB-009');
INSERT INTO Maintenance_Request VALUES(2010, 'Inspection', 'Check medication reminder robot speaker and display', '100000008', '100000050', 'ROB-010');
INSERT INTO Maintenance_Request VALUES(2011, 'Repair', 'Replace faulty ultrasonic proximity sensor', '100000013', '100000051', 'ROB-011');
INSERT INTO Maintenance_Request VALUES(2012, 'Maintenance', 'Clean and inspect kitchen assistance robot components', '100000018', '100000052', 'ROB-012');
INSERT INTO Maintenance_Request VALUES(2013, 'Repair', 'Repair damaged charging connector', '100000023', '100000053', 'ROB-013');
INSERT INTO Maintenance_Request VALUES(2014, 'Inspection', 'Inspect child monitoring robot camera alignment', '100000028', '100000054', 'ROB-014');
INSERT INTO Maintenance_Request VALUES(2015, 'Maintenance', 'Perform scheduled wheel and caster inspection', '100000033', '100000055', 'ROB-015');
INSERT INTO Maintenance_Request VALUES(2016, 'Repair', 'Replace malfunctioning thermal sensor', '100000038', '100000056', 'ROB-016');
INSERT INTO Maintenance_Request VALUES(2017, 'Repair', 'Resolve robot communication failure with home hub', '100000004', '100000057', 'ROB-017');
INSERT INTO Maintenance_Request VALUES(2018, 'Inspection', 'Inspect mobility assistance controls and safety sensors', '100000009', '100000058', 'ROB-018');
INSERT INTO Maintenance_Request VALUES(2019, 'Maintenance', 'Perform routine software update and diagnostics', '100000014', '100000059', 'ROB-019');
INSERT INTO Maintenance_Request VALUES(2020, 'Repair', 'Repair vacuum motor and suction assembly', '100000019', '100000060', 'ROB-020');
INSERT INTO Maintenance_Request VALUES(2021, 'Inspection', 'Check emergency alert system and speaker volume', '100000024', '100000061', 'ROB-021');
INSERT INTO Maintenance_Request VALUES(2022, 'Repair', 'Replace worn wheel assembly on delivery robot', '100000029', '100000062', 'ROB-022');
INSERT INTO Maintenance_Request VALUES(2023, 'Maintenance', 'Inspect battery charging performance and capacity', '100000034', '100000063', 'ROB-023');
INSERT INTO Maintenance_Request VALUES(2024, 'Repair', 'Repair faulty depth camera used for room mapping', '100000039', '100000064', 'ROB-024');
INSERT INTO Maintenance_Request VALUES(2025, 'Inspection', 'Inspect pet care robot feeding mechanism', '100000005', '100000065', 'ROB-025');
INSERT INTO Maintenance_Request VALUES(2026, 'Repair', 'Replace damaged robotic gripper used for item retrieval', '100000010', '100000066', 'ROB-026');
INSERT INTO Maintenance_Request VALUES(2027, 'Maintenance', 'Perform scheduled cleaning and sanitation', '100000015', '100000067', 'ROB-027');
INSERT INTO Maintenance_Request VALUES(2028, 'Repair', 'Investigate intermittent loss of wireless connectivity', '100000020', '100000068', 'ROB-028');
INSERT INTO Maintenance_Request VALUES(2029, 'Inspection', 'Inspect home security robot motion detection system', '100000025', '100000069', 'ROB-029');
INSERT INTO Maintenance_Request VALUES(2030, 'Repair', 'Replace defective medication dispensing component', '100000030', '100000070', 'ROB-030');
INSERT INTO Maintenance_Request VALUES(2031, 'Maintenance', 'Perform preventive maintenance on drive motors', '100000035', '100000071', 'ROB-031');
INSERT INTO Maintenance_Request VALUES(2032, 'Repair', 'Repair malfunctioning navigation and obstacle avoidance', '100000040', '100000072', 'ROB-032');
INSERT INTO Maintenance_Request VALUES(2033, 'Inspection', 'Inspect health monitoring sensors for accuracy', '100000001', '100000073', 'ROB-033');
INSERT INTO Maintenance_Request VALUES(2034, 'Maintenance', 'Test cooking assistance robot safety interlocks', '100000006', '100000074', 'ROB-034');
INSERT INTO Maintenance_Request VALUES(2035, 'Repair', 'Replace damaged cleaning brush assembly', '100000011', '100000075', 'ROB-035');
INSERT INTO Maintenance_Request VALUES(2036, 'Inspection', 'Inspect elderly care robot emergency notification system', '100000016', '100000076', 'ROB-036');
INSERT INTO Maintenance_Request VALUES(2037, 'Repair', 'Repair faulty microphone and voice recognition system', '100000021', '100000077', 'ROB-037');
INSERT INTO Maintenance_Request VALUES(2038, 'Maintenance', 'Perform scheduled battery replacement and testing', '100000026', '100000078', 'ROB-038');
INSERT INTO Maintenance_Request VALUES(2039, 'Repair', 'Resolve robot overheating during extended operation', '100000031', '100000079', 'ROB-039');
INSERT INTO Maintenance_Request VALUES(2040, 'Inspection', 'Inspect household assistance robot sensors and controls', '100000036', '100000080', 'ROB-040');
INSERT INTO Maintenance_Request VALUES(2041, 'Repair', 'Replace damaged charging station contacts', '100000002', '100000081', 'ROB-001');
INSERT INTO Maintenance_Request VALUES(2042, 'Maintenance', 'Perform routine calibration of health monitoring sensors', '100000007', '100000082', 'ROB-002');
INSERT INTO Maintenance_Request VALUES(2043, 'Inspection', 'Inspect cleaning robot water tank and pump', '100000012', '100000083', 'ROB-003');
INSERT INTO Maintenance_Request VALUES(2044, 'Repair', 'Repair faulty obstacle detection sensor', '100000017', '100000084', 'ROB-004');
INSERT INTO Maintenance_Request VALUES(2045, 'Maintenance', 'Perform scheduled inspection of security camera system', '100000022', '100000085', 'ROB-005');
INSERT INTO Maintenance_Request VALUES(2046, 'Repair', 'Replace worn drive wheels and suspension components', '100000027', '100000086', 'ROB-006');
INSERT INTO Maintenance_Request VALUES(2047, 'Inspection', 'Test child safety alerts and caregiver notification functions', '100000032', '100000087', 'ROB-007');
INSERT INTO Maintenance_Request VALUES(2048, 'Maintenance', 'Perform software diagnostics and firmware update', '100000037', '100000088', 'ROB-008');
INSERT INTO Maintenance_Request VALUES(2049, 'Repair', 'Repair malfunctioning robotic arm movement controls', '100000003', '100000089', 'ROB-009');
INSERT INTO Maintenance_Request VALUES(2050, 'Inspection', 'Perform final safety inspection before returning robot to rental service', '100000008', '100000090', 'ROB-010');

-- Data for Rental_Order --
INSERT INTO Rental_Order VALUES(3001, '2025-01-08', '2025-01-22', '2025-01-20', 'Returned', 125.00, '100000041', 'ROB-001', 'DC-001', 'DC-002');
INSERT INTO Rental_Order VALUES(3002, '2025-01-15', '2025-01-29', '2025-01-29', 'Returned', 95.00, '100000042', 'ROB-002', 'DC-002', 'DC-004');
INSERT INTO Rental_Order VALUES(3003, '2025-01-22', '2025-02-05', '2025-02-09', 'Returned', 165.00, '100000043', 'ROB-003', 'DC-003', 'DC-006');
INSERT INTO Rental_Order VALUES(3004, '2025-02-03', '2025-02-17', '2025-02-15', 'Returned', 110.00, '100000044', 'ROB-004', 'DC-004', 'DC-008');
INSERT INTO Rental_Order VALUES(3005, '2025-02-11', '2025-02-25', '2025-02-25', 'Returned', 145.00, '100000045', 'ROB-005', 'DC-005', 'DC-010');
INSERT INTO Rental_Order VALUES(3006, '2025-02-19', '2025-03-05', '2025-03-08', 'Returned', 180.00, '100000046', 'ROB-006', 'DC-006', 'DC-012');
INSERT INTO Rental_Order VALUES(3007, '2025-03-02', '2025-03-16', '2025-03-14', 'Returned', 85.00, '100000047', 'ROB-007', 'DC-007', 'DC-014');
INSERT INTO Rental_Order VALUES(3008, '2025-03-10', '2025-03-24', '2025-03-24', 'Returned', 135.00, '100000048', 'ROB-008', 'DC-008', 'DC-016');
INSERT INTO Rental_Order VALUES(3009, '2025-03-18', '2025-04-01', '2025-04-04', 'Returned', 155.00, '100000049', 'ROB-009', 'DC-009', 'DC-018');
INSERT INTO Rental_Order VALUES(3010, '2025-03-27', '2025-04-10', '2025-04-08', 'Returned', 105.00, '100000050', 'ROB-010', 'DC-010', 'DC-020');
INSERT INTO Rental_Order VALUES(3011, '2025-04-05', '2025-04-19', '2025-04-19', 'Returned', 120.00, '100000051', 'ROB-011', 'DC-011', 'DC-022');
INSERT INTO Rental_Order VALUES(3012, '2025-04-14', '2025-04-28', '2025-05-02', 'Returned', 175.00, '100000052', 'ROB-012', 'DC-012', 'DC-024');
INSERT INTO Rental_Order VALUES(3013, '2025-04-22', '2025-05-06', '2025-05-04', 'Returned', 90.00, '100000053', 'ROB-013', 'DC-013', 'DC-026');
INSERT INTO Rental_Order VALUES(3014, '2025-05-01', '2025-05-15', '2025-05-15', 'Returned', 140.00, '100000054', 'ROB-014', 'DC-014', 'DC-028');
INSERT INTO Rental_Order VALUES(3015, '2025-05-09', '2025-05-23', '2025-05-27', 'Returned', 160.00, '100000055', 'ROB-015', 'DC-015', 'DC-030');
INSERT INTO Rental_Order VALUES(3016, '2025-05-18', '2025-06-01', '2025-05-30', 'Returned', 115.00, '100000056', 'ROB-016', 'DC-016', 'DC-032');
INSERT INTO Rental_Order VALUES(3017, '2025-05-26', '2025-06-09', '2025-06-09', 'Returned', 130.00, '100000057', 'ROB-017', 'DC-017', 'DC-034');
INSERT INTO Rental_Order VALUES(3018, '2025-06-04', '2025-06-18', '2025-06-21', 'Returned', 185.00, '100000058', 'ROB-018', 'DC-018', 'DC-036');
INSERT INTO Rental_Order VALUES(3019, '2025-06-12', '2025-06-26', '2025-06-24', 'Returned', 100.00, '100000059', 'ROB-019', 'DC-019', 'DC-038');
INSERT INTO Rental_Order VALUES(3020, '2025-06-21', '2025-07-05', '2025-07-05', 'Returned', 150.00, '100000060', 'ROB-020', 'DC-020', 'DC-040');
INSERT INTO Rental_Order VALUES(3021, '2025-07-02', '2025-07-16', '2025-07-20', 'Returned', 170.00, '100000061', 'ROB-021', 'DC-021', 'DC-039');
INSERT INTO Rental_Order VALUES(3022, '2025-07-10', '2025-07-24', '2025-07-22', 'Returned', 95.00, '100000062', 'ROB-022', 'DC-022', 'DC-037');
INSERT INTO Rental_Order VALUES(3023, '2025-07-19', '2025-08-02', '2025-08-02', 'Returned', 125.00, '100000063', 'ROB-023', 'DC-023', 'DC-035');
INSERT INTO Rental_Order VALUES(3024, '2025-07-28', '2025-08-11', '2025-08-14', 'Returned', 165.00, '100000064', 'ROB-024', 'DC-024', 'DC-033');
INSERT INTO Rental_Order VALUES(3025, '2025-08-05', '2025-08-19', '2025-08-17', 'Returned', 110.00, '100000065', 'ROB-025', 'DC-025', 'DC-031');
INSERT INTO Rental_Order VALUES(3026, '2025-08-14', '2025-08-28', '2025-08-28', 'Returned', 145.00, '100000066', 'ROB-026', 'DC-026', 'DC-029');
INSERT INTO Rental_Order VALUES(3027, '2025-08-23', '2025-09-06', '2025-09-10', 'Returned', 180.00, '100000067', 'ROB-027', 'DC-027', 'DC-027');
INSERT INTO Rental_Order VALUES(3028, '2025-09-01', '2025-09-15', '2025-09-13', 'Returned', 85.00, '100000068', 'ROB-028', 'DC-028', 'DC-025');
INSERT INTO Rental_Order VALUES(3029, '2025-09-09', '2025-09-23', '2025-09-23', 'Returned', 135.00, '100000069', 'ROB-029', 'DC-029', 'DC-023');
INSERT INTO Rental_Order VALUES(3030, '2025-09-18', '2025-10-02', '2025-10-05', 'Returned', 155.00, '100000070', 'ROB-030', 'DC-030', 'DC-021');
INSERT INTO Rental_Order VALUES(3031, '2025-09-27', '2025-10-11', '2025-10-09', 'Returned', 105.00, '100000071', 'ROB-031', 'DC-031', 'DC-019');
INSERT INTO Rental_Order VALUES(3032, '2025-10-06', '2025-10-20', '2025-10-20', 'Returned', 120.00, '100000072', 'ROB-032', 'DC-032', 'DC-017');
INSERT INTO Rental_Order VALUES(3033, '2025-10-15', '2025-10-29', '2025-11-02', 'Returned', 175.00, '100000073', 'ROB-033', 'DC-033', 'DC-015');
INSERT INTO Rental_Order VALUES(3034, '2025-10-24', '2025-11-07', '2025-11-05', 'Returned', 90.00, '100000074', 'ROB-034', 'DC-034', 'DC-013');
INSERT INTO Rental_Order VALUES(3035, '2025-11-02', '2025-11-16', '2025-11-16', 'Returned', 140.00, '100000075', 'ROB-035', 'DC-035', 'DC-011');
INSERT INTO Rental_Order VALUES(3036, '2025-11-11', '2025-11-25', '2025-11-29', 'Returned', 160.00, '100000076', 'ROB-036', 'DC-036', 'DC-009');
INSERT INTO Rental_Order VALUES(3037, '2025-11-20', '2025-12-04', '2025-12-02', 'Returned', 115.00, '100000077', 'ROB-037', 'DC-037', 'DC-007');
INSERT INTO Rental_Order VALUES(3038, '2025-11-29', '2025-12-13', '2025-12-13', 'Returned', 130.00, '100000078', 'ROB-038', 'DC-038', 'DC-005');
INSERT INTO Rental_Order VALUES(3039, '2025-12-08', '2025-12-22', '2025-12-26', 'Returned', 185.00, '100000079', 'ROB-039', 'DC-039', 'DC-003');
INSERT INTO Rental_Order VALUES(3040, '2025-12-17', '2025-12-31', '2025-12-29', 'Returned', 100.00, '100000080', 'ROB-040', 'DC-040', 'DC-001');
INSERT INTO Rental_Order VALUES(3041, '2026-01-05', '2026-01-19', '2026-01-18', 'Returned', 135.00, '100000041', 'ROB-011', 'DC-001', 'DC-001');
INSERT INTO Rental_Order VALUES(3042, '2026-02-02', '2026-02-16', '2026-02-16', 'Returned', 150.00, '100000041', 'ROB-021', 'DC-002', 'DC-011');
INSERT INTO Rental_Order VALUES(3043, '2026-01-08', '2026-01-22', '2026-01-20', 'Returned', 110.00, '100000042', 'ROB-012', 'DC-003', 'DC-021');
INSERT INTO Rental_Order VALUES(3044, '2026-02-05', '2026-02-19', '2026-02-19', 'Returned', 145.00, '100000042', 'ROB-022', 'DC-004', 'DC-031');
INSERT INTO Rental_Order VALUES(3045, '2026-01-11', '2026-01-25', '2026-01-25', 'Returned', 160.00, '100000043', 'ROB-013', 'DC-005', 'DC-002');
INSERT INTO Rental_Order VALUES(3046, '2026-02-08', '2026-02-22', '2026-02-24', 'Returned', 175.00, '100000043', 'ROB-023', 'DC-006', 'DC-012');
INSERT INTO Rental_Order VALUES(3047, '2026-01-14', '2026-01-28', '2026-01-27', 'Returned', 125.00, '100000044', 'ROB-014', 'DC-007', 'DC-022');
INSERT INTO Rental_Order VALUES(3048, '2026-02-11', '2026-02-25', '2026-02-25', 'Returned', 155.00, '100000044', 'ROB-024', 'DC-008', 'DC-032');
INSERT INTO Rental_Order VALUES(3049, '2026-01-17', '2026-01-31', '2026-01-31', 'Returned', 140.00, '100000045', 'ROB-015', 'DC-009', 'DC-003');
INSERT INTO Rental_Order VALUES(3050, '2026-02-14', '2026-02-28', '2026-02-27', 'Returned', 165.00, '100000045', 'ROB-025', 'DC-010', 'DC-013');
INSERT INTO Rental_Order VALUES(3051, '2026-01-20', '2026-02-03', '2026-02-05', 'Returned', 180.00, '100000046', 'ROB-016', 'DC-001', 'DC-023');
INSERT INTO Rental_Order VALUES(3052, '2026-02-17', '2026-03-03', '2026-03-03', 'Returned', 130.00, '100000046', 'ROB-026', 'DC-002', 'DC-033');
INSERT INTO Rental_Order VALUES(3053, '2026-01-23', '2026-02-06', '2026-02-06', 'Returned', 115.00, '100000047', 'ROB-017', 'DC-003', 'DC-004');
INSERT INTO Rental_Order VALUES(3054, '2026-02-20', '2026-03-06', '2026-03-08', 'Returned', 150.00, '100000047', 'ROB-027', 'DC-004', 'DC-014');
INSERT INTO Rental_Order VALUES(3055, '2026-01-26', '2026-02-09', '2026-02-08', 'Returned', 145.00, '100000048', 'ROB-018', 'DC-005', 'DC-024');
INSERT INTO Rental_Order VALUES(3056, '2026-02-23', '2026-03-09', '2026-03-09', 'Returned', 170.00, '100000048', 'ROB-028', 'DC-006', 'DC-034');
INSERT INTO Rental_Order VALUES(3057, '2026-01-29', '2026-02-12', '2026-02-12', 'Returned', 155.00, '100000049', 'ROB-019', 'DC-007', 'DC-005');
INSERT INTO Rental_Order VALUES(3058, '2026-02-26', '2026-03-12', '2026-03-14', 'Returned', 185.00, '100000049', 'ROB-029', 'DC-008', 'DC-015');
INSERT INTO Rental_Order VALUES(3059, '2026-02-01', '2026-02-15', '2026-02-14', 'Returned', 120.00, '100000050', 'ROB-020', 'DC-009', 'DC-025');
INSERT INTO Rental_Order VALUES(3060, '2026-03-01', '2026-03-15', '2026-03-15', 'Returned', 160.00, '100000050', 'ROB-030', 'DC-010', 'DC-035');

-- Data for First_Delivery_Case --
INSERT INTO First_Delivery_Case VALUES('2025-01-08', 34.50, 'Strong', 15.00, 'Living room; Bedroom', 'Single-story home with open living room and hallway', 'ROB-001', '100000003');
INSERT INTO First_Delivery_Case VALUES('2025-01-15', 32.00, 'Moderate', 12.00, 'Child bedroom; Home office', 'Two-story home with stairs and child safety zones', 'ROB-002', '100000008');
INSERT INTO First_Delivery_Case VALUES('2025-01-22', 36.00, 'Strong', 15.00, 'Bedroom; Bathroom', 'Single-story home with accessible bedroom and bathroom', 'ROB-003', '100000013');
INSERT INTO First_Delivery_Case VALUES('2025-02-03', 35.00, 'Strong', 20.00, 'Kitchen; Living room', 'Open-plan home with tiled kitchen and carpeted living area', 'ROB-004', '100000018');
INSERT INTO First_Delivery_Case VALUES('2025-02-11', 33.50, 'Strong', 20.00, 'Kitchen; Dining room', 'Residential kitchen with counter workspace and dining area', 'ROB-005', '100000023');
INSERT INTO First_Delivery_Case VALUES('2025-02-19', 34.00, 'Moderate', 15.00, 'Front entry; Bedroom', 'Single-family home with front entry and multiple ground-floor rooms', 'ROB-006', '100000028');
INSERT INTO First_Delivery_Case VALUES('2025-03-02', 38.00, 'Strong', 12.00, 'Bedroom; Bathroom', 'Accessible home with wide hallways and mobility support areas', 'ROB-007', '100000033');
INSERT INTO First_Delivery_Case VALUES('2025-03-10', 32.50, 'Moderate', 15.00, 'Child bedroom; Playroom', 'Family home with designated child-safe play area', 'ROB-008', '100000038');
INSERT INTO First_Delivery_Case VALUES('2025-03-18', 35.00, 'Strong', 12.00, 'Bedroom; Living room', 'Single-story home with wellness monitoring areas', 'ROB-009', '100000003');
INSERT INTO First_Delivery_Case VALUES('2025-03-27', 34.00, 'Strong', 18.00, 'Laundry room; Bedroom', 'Two-bedroom home with laundry and storage areas', 'ROB-010', '100000008');
INSERT INTO First_Delivery_Case VALUES('2025-04-05', 36.50, 'Strong', 15.00, 'Living room; Dining room', 'Open-plan apartment with accessible common areas', 'ROB-011', '100000013');
INSERT INTO First_Delivery_Case VALUES('2025-04-14', 33.00, 'Strong', 20.00, 'Kitchen; Dining room', 'Residential kitchen with standard appliances and dining space', 'ROB-012', '100000018');
INSERT INTO First_Delivery_Case VALUES('2025-04-22', 35.50, 'Moderate', 12.00, 'Medicine storage; Bedroom', 'Single-story home with designated medication storage area', 'ROB-013', '100000023');
INSERT INTO First_Delivery_Case VALUES('2025-05-01', 34.00, 'Strong', 15.00, 'Bedroom; Bathroom', 'Home with hard flooring and separate bathroom areas', 'ROB-014', '100000028');
INSERT INTO First_Delivery_Case VALUES('2025-05-09', 37.00, 'Strong', 12.00, 'Pet feeding area; Living room', 'Pet-friendly home with designated feeding and activity spaces', 'ROB-015', '100000033');
INSERT INTO First_Delivery_Case VALUES('2025-05-18', 33.50, 'Strong', 15.00, 'Front entry; Living room', 'Two-story home with monitored entrances and shared living space', 'ROB-016', '100000038');
INSERT INTO First_Delivery_Case VALUES('2025-05-26', 38.50, 'Strong', 15.00, 'Bedroom; Hallway', 'Accessible home with wide hallways and item retrieval areas', 'ROB-017', '100000003');
INSERT INTO First_Delivery_Case VALUES('2025-06-04', 35.00, 'Strong', 12.00, 'Bedroom; Bathroom', 'Home with private bedroom and bathroom monitoring zones', 'ROB-018', '100000008');
INSERT INTO First_Delivery_Case VALUES('2025-06-12', 34.50, 'Moderate', 20.00, 'Kitchen; Dining room', 'Apartment with compact kitchen and dining area', 'ROB-019', '100000013');
INSERT INTO First_Delivery_Case VALUES('2025-06-21', 36.00, 'Strong', 18.00, 'Living room; Hallway', 'Single-story home with mixed flooring and open common areas', 'ROB-020', '100000018');
INSERT INTO First_Delivery_Case VALUES('2025-07-02', 35.00, 'Strong', 12.00, 'Bedroom; Living room', 'Home with dedicated senior companionship areas', 'ROB-021', '100000023');
INSERT INTO First_Delivery_Case VALUES('2025-07-10', 32.00, 'Moderate', 15.00, 'Nursery; Playroom', 'Family home with nursery and child-safe play space', 'ROB-022', '100000028');
INSERT INTO First_Delivery_Case VALUES('2025-07-19', 34.00, 'Strong', 12.00, 'Bedroom; Bathroom', 'Home with accessible health monitoring locations', 'ROB-023', '100000033');
INSERT INTO First_Delivery_Case VALUES('2025-07-28', 36.50, 'Strong', 20.00, 'Kitchen; Dining room', 'Open kitchen with nearby dining and food preparation areas', 'ROB-024', '100000038');
INSERT INTO First_Delivery_Case VALUES('2025-08-05', 35.50, 'Strong', 15.00, 'Front entry; Living room', 'Single-family home with monitored doors and common areas', 'ROB-025', '100000003');
INSERT INTO First_Delivery_Case VALUES('2025-08-14', 37.00, 'Strong', 12.00, 'Bedroom; Bathroom', 'Accessible home with clear paths between bedroom and bathroom', 'ROB-026', '100000008');
INSERT INTO First_Delivery_Case VALUES('2025-08-23', 34.00, 'Moderate', 20.00, 'Kitchen; Living room', 'Home with mixed flooring and designated cleaning zones', 'ROB-027', '100000013');
INSERT INTO First_Delivery_Case VALUES('2025-09-01', 38.00, 'Strong', 12.00, 'Bedroom; Living room', 'Single-story home with senior activity and rest areas', 'ROB-028', '100000018');
INSERT INTO First_Delivery_Case VALUES('2025-09-09', 33.00, 'Moderate', 15.00, 'Child bedroom; Playroom', 'Family home with child-safe play and monitoring zones', 'ROB-029', '100000023');
INSERT INTO First_Delivery_Case VALUES('2025-09-18', 35.00, 'Strong', 20.00, 'Kitchen; Dining room', 'Residential kitchen with standard electrical outlets and dining area', 'ROB-030', '100000028');
INSERT INTO First_Delivery_Case VALUES('2025-09-27', 36.00, 'Strong', 15.00, 'Front entry; Garage', 'Home with monitored exterior entrances and garage access', 'ROB-031', '100000033');
INSERT INTO First_Delivery_Case VALUES('2025-10-06', 37.50, 'Strong', 12.00, 'Bedroom; Hallway', 'Accessible home with wide doorways and clear walking paths', 'ROB-032', '100000038');
INSERT INTO First_Delivery_Case VALUES('2025-10-15', 34.50, 'Strong', 12.00, 'Bedroom; Living room', 'Home with wellness check areas and shared living space', 'ROB-033', '100000003');
INSERT INTO First_Delivery_Case VALUES('2025-10-24', 35.00, 'Strong', 20.00, 'Kitchen; Dining room', 'Home with open kitchen and fresh food preparation area', 'ROB-034', '100000008');
INSERT INTO First_Delivery_Case VALUES('2025-11-02', 36.00, 'Strong', 18.00, 'Living room; Bedroom', 'Single-story home with hard floors and carpeted bedroom', 'ROB-035', '100000013');
INSERT INTO First_Delivery_Case VALUES('2025-11-11', 34.00, 'Moderate', 12.00, 'Bedroom; Bathroom', 'Home with senior assistance and accessible bathroom layout', 'ROB-036', '100000018');
INSERT INTO First_Delivery_Case VALUES('2025-11-20', 33.50, 'Strong', 15.00, 'Front entry; Child bedroom', 'Family home with monitored entry and child safety zones', 'ROB-037', '100000023');
INSERT INTO First_Delivery_Case VALUES('2025-11-29', 35.50, 'Strong', 12.00, 'Bedroom; Living room', 'Home with health monitoring and companion interaction areas', 'ROB-038', '100000028');
INSERT INTO First_Delivery_Case VALUES('2025-12-08', 36.00, 'Strong', 15.00, 'Laundry room; Living room', 'Residential home with laundry and household task areas', 'ROB-039', '100000033');
INSERT INTO First_Delivery_Case VALUES('2025-12-17', 34.50, 'Strong', 20.00, 'Kitchen; Living room', 'Single-story home with open kitchen and shared living space', 'ROB-040', '100000038');

-- Data for Maintenance_Case
INSERT INTO Maintenance_Case VALUES(4001, '2025-01-12', '2025-01-14', 125.00, 2001, '100000002');
INSERT INTO Maintenance_Case VALUES(4002, '2025-01-19', '2025-01-20', 85.50, 2002, '100000007');
INSERT INTO Maintenance_Case VALUES(4003, '2025-01-27', '2025-01-30', 210.00, 2003, '100000012');
INSERT INTO Maintenance_Case VALUES(4004, '2025-02-05', '2025-02-07', 145.75, 2004, '100000017');
INSERT INTO Maintenance_Case VALUES(4005, '2025-02-14', '2025-02-15', 95.00, 2005, '100000022');
INSERT INTO Maintenance_Case VALUES(4006, '2025-02-22', '2025-02-26', 275.00, 2006, '100000027');
INSERT INTO Maintenance_Case VALUES(4007, '2025-03-04', '2025-03-05', 110.00, 2007, '100000032');
INSERT INTO Maintenance_Case VALUES(4008, '2025-03-13', '2025-03-16', 185.50, 2008, '100000037');
INSERT INTO Maintenance_Case VALUES(4009, '2025-03-21', '2025-03-23', 160.00, 2009, '100000004');
INSERT INTO Maintenance_Case VALUES(4010, '2025-03-30', '2025-04-01', 135.25, 2010, '100000009');
INSERT INTO Maintenance_Case VALUES(4011, '2025-04-08', '2025-04-09', 75.00, 2011, '100000014');
INSERT INTO Maintenance_Case VALUES(4012, '2025-04-17', '2025-04-21', 320.00, 2012, '100000019');
INSERT INTO Maintenance_Case VALUES(4013, '2025-04-25', '2025-04-27', 155.50, 2013, '100000024');
INSERT INTO Maintenance_Case VALUES(4014, '2025-05-04', '2025-05-06', 190.00, 2014, '100000029');
INSERT INTO Maintenance_Case VALUES(4015, '2025-05-12', '2025-05-13', 90.00, 2015, '100000034');
INSERT INTO Maintenance_Case VALUES(4016, '2025-05-21', '2025-05-25', 285.75, 2016, '100000039');
INSERT INTO Maintenance_Case VALUES(4017, '2025-05-29', '2025-05-31', 145.00, 2017, '100000002');
INSERT INTO Maintenance_Case VALUES(4018, '2025-06-07', '2025-06-08', 105.50, 2018, '100000007');
INSERT INTO Maintenance_Case VALUES(4019, '2025-06-15', '2025-06-18', 235.00, 2019, '100000012');
INSERT INTO Maintenance_Case VALUES(4020, '2025-06-24', '2025-06-26', 175.25, 2020, '100000017');
INSERT INTO Maintenance_Case VALUES(4021, '2025-07-05', '2025-07-06', 80.00, 2021, '100000022');
INSERT INTO Maintenance_Case VALUES(4022, '2025-07-13', '2025-07-17', 310.00, 2022, '100000027');
INSERT INTO Maintenance_Case VALUES(4023, '2025-07-22', '2025-07-24', 165.75, 2023, '100000032');
INSERT INTO Maintenance_Case VALUES(4024, '2025-07-31', '2025-08-02', 195.00, 2024, '100000037');
INSERT INTO Maintenance_Case VALUES(4025, '2025-08-08', '2025-08-09', 95.50, 2025, '100000004');
INSERT INTO Maintenance_Case VALUES(4026, '2025-08-17', '2025-08-21', 295.00, 2026, '100000009');
INSERT INTO Maintenance_Case VALUES(4027, '2025-08-25', '2025-08-27', 150.00, 2027, '100000014');
INSERT INTO Maintenance_Case VALUES(4028, '2025-09-03', '2025-09-04', 115.25, 2028, '100000019');
INSERT INTO Maintenance_Case VALUES(4029, '2025-09-12', '2025-09-15', 225.00, 2029, '100000024');
INSERT INTO Maintenance_Case VALUES(4030, '2025-09-20', '2025-09-22', 180.50, 2030, '100000029');
INSERT INTO Maintenance_Case VALUES(4031, '2025-09-29', '2025-09-30', 85.00, 2031, '100000034');
INSERT INTO Maintenance_Case VALUES(4032, '2025-10-08', '2025-10-12', 330.00, 2032, '100000039');
INSERT INTO Maintenance_Case VALUES(4033, '2025-10-16', '2025-10-18', 155.00, 2033, '100000002');
INSERT INTO Maintenance_Case VALUES(4034, '2025-10-25', '2025-10-27', 205.75, 2034, '100000007');
INSERT INTO Maintenance_Case VALUES(4035, '2025-11-03', '2025-11-04', 100.00, 2035, '100000012');
INSERT INTO Maintenance_Case VALUES(4036, '2025-11-12', '2025-11-16', 285.00, 2036, '100000017');
INSERT INTO Maintenance_Case VALUES(4037, '2025-11-20', '2025-11-22', 170.50, 2037, '100000022');
INSERT INTO Maintenance_Case VALUES(4038, '2025-11-29', '2025-12-01', 140.00, 2038, '100000027');
INSERT INTO Maintenance_Case VALUES(4039, '2025-12-07', '2025-12-08', 90.75, 2039, '100000032');
INSERT INTO Maintenance_Case VALUES(4040, '2025-12-16', '2025-12-20', 345.00, 2040, '100000037');
INSERT INTO Maintenance_Case VALUES(4041, '2026-01-08', '2026-01-10', 160.00, 2041, '100000004');
INSERT INTO Maintenance_Case VALUES(4042, '2026-01-17', '2026-01-18', 105.00, 2042, '100000009');
INSERT INTO Maintenance_Case VALUES(4043, '2026-02-02', '2026-02-05', 245.50, 2043, '100000014');
INSERT INTO Maintenance_Case VALUES(4044, '2026-02-14', '2026-02-16', 185.00, 2044, '100000019');
INSERT INTO Maintenance_Case VALUES(4045, '2026-03-03', '2026-03-04', 95.00, 2045, '100000024');
INSERT INTO Maintenance_Case VALUES(4046, '2026-03-19', '2026-03-23', 315.75, 2046, '100000029');
INSERT INTO Maintenance_Case VALUES(4047, '2026-04-07', '2026-04-09', 175.00, 2047, '100000034');
INSERT INTO Maintenance_Case VALUES(4048, '2026-05-11', '2026-05-12', 120.50, 2048, '100000039');
INSERT INTO Maintenance_Case VALUES(4049, '2026-07-06', '2026-07-09', 260.00, 2049, '100000002');
INSERT INTO Maintenance_Case VALUES(4050, '2026-09-14', '2026-09-16', 195.25, 2050, '100000007');

-- Data for Review --
INSERT INTO Review VALUES('REV-001', 'The companion robot is easy to use and provides helpful daily reminders.', 5, '100000041', 'ROB-001');
INSERT INTO Review VALUES('REV-002', 'The robot keeps an eye on the children and sends useful safety alerts.', 5, '100000042', 'ROB-006');
INSERT INTO Review VALUES('REV-003', 'Medication reminders are reliable and help keep the daily routine organized.', 4, '100000043', 'ROB-011');
INSERT INTO Review VALUES('REV-004', 'The cleaning robot works well on hardwood floors but occasionally misses corners.', 4, '100000044', 'ROB-016');
INSERT INTO Review VALUES('REV-005', 'Meal preparation assistance saves time and makes cooking less stressful.', 5, '100000045', 'ROB-021');
INSERT INTO Review VALUES('REV-006', 'The home security alerts are helpful, although the notifications can be delayed.', 4, '100000046', 'ROB-026');
INSERT INTO Review VALUES('REV-007', 'The mobility assistance features make it easier to move around the house.', 5, '100000047', 'ROB-031');
INSERT INTO Review VALUES('REV-008', 'The child monitoring system is useful and gives our family extra peace of mind.', 5, '100000048', 'ROB-036');
INSERT INTO Review VALUES('REV-009', 'The wellness checks are convenient and the readings are easy to understand.', 4, '100000049', 'ROB-002');
INSERT INTO Review VALUES('REV-010', 'The robot folds laundry well, but it sometimes needs help with larger items.', 4, '100000050', 'ROB-007');
INSERT INTO Review VALUES('REV-011', 'The companion robot is friendly and provides enjoyable conversation throughout the day.', 5, '100000051', 'ROB-012');
INSERT INTO Review VALUES('REV-012', 'Meal preparation is more efficient, and the robot is simple to operate.', 5, '100000052', 'ROB-017');
INSERT INTO Review VALUES('REV-013', 'The medication schedule is easy to customize and the reminders are consistent.', 4, '100000053', 'ROB-022');
INSERT INTO Review VALUES('REV-014', 'The sanitizing feature is convenient and covers the main living areas effectively.', 5, '100000054', 'ROB-027');
INSERT INTO Review VALUES('REV-015', 'The pet care robot reliably handles feeding while we are away from home.', 5, '100000055', 'ROB-032');
INSERT INTO Review VALUES('REV-016', 'The security monitoring works well, but setup took longer than expected.', 4, '100000056', 'ROB-037');
INSERT INTO Review VALUES('REV-017', 'The robot helps retrieve household items and makes daily tasks easier.', 5, '100000057', 'ROB-003');
INSERT INTO Review VALUES('REV-018', 'Health monitoring is convenient, and the reminders help us stay on schedule.', 4, '100000058', 'ROB-008');
INSERT INTO Review VALUES('REV-019', 'The cooking assistant is useful for basic meal preparation and kitchen tasks.', 4, '100000059', 'ROB-013');
INSERT INTO Review VALUES('REV-020', 'The robot keeps floors clean and navigates around furniture reliably.', 5, '100000060', 'ROB-018');
INSERT INTO Review VALUES('REV-021', 'The senior companionship features are thoughtful and easy to use.', 5, '100000061', 'ROB-023');
INSERT INTO Review VALUES('REV-022', 'The nursery monitoring provides clear alerts and is reassuring for new parents.', 5, '100000062', 'ROB-028');
INSERT INTO Review VALUES('REV-023', 'The home health assistant makes it easier to keep track of daily wellness routines.', 4, '100000063', 'ROB-033');
INSERT INTO Review VALUES('REV-024', 'The kitchen companion is helpful, although it needs occasional assistance with complex tasks.', 4, '100000064', 'ROB-038');
INSERT INTO Review VALUES('REV-025', 'The security rover detects activity near the entrances and sends timely notifications.', 5, '100000065', 'ROB-004');
INSERT INTO Review VALUES('REV-026', 'The daily living assistant is useful for simple household tasks and mobility support.', 5, '100000066', 'ROB-009');
INSERT INTO Review VALUES('REV-027', 'The cleaning robot is quiet and does a good job maintaining the floors.', 5, '100000067', 'ROB-014');
INSERT INTO Review VALUES('REV-028', 'The companion features are helpful, and the controls are straightforward.', 4, '100000068', 'ROB-019');
INSERT INTO Review VALUES('REV-029', 'The childcare buddy provides useful monitoring, but the camera setup was confusing.', 4, '100000069', 'ROB-024');
INSERT INTO Review VALUES('REV-030', 'The home chef assistant makes meal preparation more organized and convenient.', 5, '100000070', 'ROB-029');
INSERT INTO Review VALUES('REV-031', 'The security system works consistently and gives us confidence when away.', 5, '100000071', 'ROB-034');
INSERT INTO Review VALUES('REV-032', 'The accessible home helper is responsive and makes reaching everyday items easier.', 5, '100000072', 'ROB-039');
INSERT INTO Review VALUES('REV-033', 'The wellness companion gives helpful reminders and is easy for older family members to operate.', 4, '100000073', 'ROB-005');
INSERT INTO Review VALUES('REV-034', 'The fresh kitchen robot is useful for routine food preparation and cleanup.', 4, '100000074', 'ROB-010');
INSERT INTO Review VALUES('REV-035', 'The home care cleaner handles most rooms well but occasionally gets stuck on rugs.', 4, '100000075', 'ROB-015');
INSERT INTO Review VALUES('REV-036', 'The senior assistance features are dependable and have made daily routines easier.', 5, '100000076', 'ROB-020');
INSERT INTO Review VALUES('REV-037', 'The family monitoring system is simple to configure and sends helpful alerts.', 5, '100000077', 'ROB-025');
INSERT INTO Review VALUES('REV-038', 'The health assistant is convenient, although some readings require manual confirmation.', 4, '100000078', 'ROB-030');
INSERT INTO Review VALUES('REV-039', 'The household task companion saves time and navigates the home smoothly.', 5, '100000079', 'ROB-035');
INSERT INTO Review VALUES('REV-040', 'The all-purpose assistant is versatile and provides good value for the rental cost.', 5, '100000080', 'ROB-040');
