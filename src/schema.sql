-- 1. Initialize Database
DROP DATABASE IF EXISTS mini_world_db;
CREATE DATABASE mini_world_db;
USE mini_world_db;
-- 2. Independent Tables
-- Territory [cite: 490]
CREATE TABLE Territory (
    Territory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Sea_Name ENUM(
        'East Blue',
        'West Blue',
        'North Blue',
        'South Blue',
        'Grand Line',
        'New World'
    ) NOT NULL,
    Political_Status ENUM(
        'Affiliated',
        'Independent',
        'Lawless',
        'Nonexistent'
    ) NOT NULL,
    Latitude DECIMAL(10, 6) CHECK (
        Latitude BETWEEN -90 AND 90
    ),
    Longitude DECIMAL(10, 6) CHECK (
        Longitude BETWEEN -180 AND 180
    )
);
-- Threat_Level (Domain Entity) [cite: 450]
CREATE TABLE Threat_Level (
    Level INT PRIMARY KEY,
    Threat_Description TEXT
);
-- Historical_Event [cite: 497]
CREATE TABLE Historical_Event (
    Event_Name VARCHAR(100),
    Event_Date DATE,
    Event_Description TEXT,
    PRIMARY KEY (Event_Name, Event_Date)
);
-- 3. The Superclass: Person
-- Person [cite: 470]
CREATE TABLE Person (
    Person_ID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    D_Initial_Flag BOOLEAN DEFAULT FALSE,
    Date_of_Birth DATE NOT NULL,
    Status ENUM('Active', 'Deceased', 'Incapacitated', 'Erased') DEFAULT 'Active',
    Is_Awakened BOOLEAN DEFAULT FALSE,
    Home_Territory_ID INT,
    FOREIGN KEY (Home_Territory_ID) REFERENCES Territory(Territory_ID) ON DELETE
    SET NULL
);
-- Person_Haki (Multivalued Attribute) [cite: 418]
CREATE TABLE Person_Haki (
    Person_ID INT,
    Haki_Type VARCHAR(50),
    PRIMARY KEY (Person_ID, Haki_Type),
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE
);
-- 4. Person Subclasses (1:1 Relationships)
-- Pirate [cite: 428]
CREATE TABLE Pirate (
    Person_ID INT PRIMARY KEY,
    Epithet VARCHAR(100),
    Crew_Role VARCHAR(50),
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE
);
-- Marine [cite: 438]
CREATE TABLE Marine (
    Person_ID INT PRIMARY KEY,
    Rank_Title VARCHAR(50),
    -- Renamed from Rank to avoid keyword conflict
    Justice_Type VARCHAR(100),
    Supervisor_ID INT,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE,
    FOREIGN KEY (Supervisor_ID) REFERENCES Marine(Person_ID) ON DELETE
    SET NULL
);
-- Revolutionary [cite: 422]
CREATE TABLE Revolutionary (
    Person_ID INT PRIMARY KEY,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE
);
-- Celestial_Dragon [cite: 424]
CREATE TABLE Celestial_Dragon (
    Person_ID INT PRIMARY KEY,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE
);
-- 5. Major Entities dependent on Person
-- Organization [cite: 465]
CREATE TABLE Organization (
    Org_ID INT AUTO_INCREMENT PRIMARY KEY,
    Org_Name VARCHAR(100) NOT NULL UNIQUE,
    Org_Type ENUM(
        'Pirate Crew',
        'Kingdom',
        'Marine Division',
        'Revolutionary Army'
    ) NOT NULL,
    Leader_ID INT,
    FOREIGN KEY (Leader_ID) REFERENCES Person(Person_ID) ON DELETE
    SET NULL
);
-- Devil_Fruit [cite: 458]
CREATE TABLE Devil_Fruit (
    Fruit_ID VARCHAR(10) PRIMARY KEY,
    -- Format XX-NNN
    Official_Name VARCHAR(100) NOT NULL UNIQUE,
    True_Name VARCHAR(100),
    Type ENUM(
        'Paramecia',
        'Zoan',
        'Logia',
        'Ancient Zoan',
        'Mythical Zoan'
    ) NOT NULL,
    Description TEXT,
    Current_User_ID INT UNIQUE,
    FOREIGN KEY (Current_User_ID) REFERENCES Person(Person_ID) ON DELETE
    SET NULL
);
-- Sword [cite: 443]
CREATE TABLE Sword (
    Sword_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Grade ENUM(
        'Supreme Grade',
        'Great Grade',
        'Skillful Grade',
        'Grade Sword',
        'Ungraded'
    ) NOT NULL,
    Blade_Status ENUM('Normal', 'Cursed', 'Black Blade') DEFAULT 'Normal',
    Current_Wielder_ID INT,
    FOREIGN KEY (Current_Wielder_ID) REFERENCES Person(Person_ID) ON DELETE
    SET NULL
);
-- 6. Weak Entities & Relationships
-- Bounty (Weak to Pirate) [cite: 426]
CREATE TABLE Bounty (
    Pirate_ID INT,
    Date_Issued DATE,
    Amount BIGINT NOT NULL CHECK (Amount > 0),
    PRIMARY KEY (Pirate_ID, Date_Issued),
    FOREIGN KEY (Pirate_ID) REFERENCES Pirate(Person_ID) ON DELETE CASCADE
);
-- Intel_Report (Weak to Person/Agent) [cite: 431]
CREATE TABLE Intel_Report (
    Filing_Agent_ID INT,
    Report_SNo INT,
    Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    Report_Text TEXT,
    Subject_Person_ID INT,
    Subject_Territory_ID INT,
    PRIMARY KEY (Filing_Agent_ID, Report_SNo),
    FOREIGN KEY (Filing_Agent_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE,
    FOREIGN KEY (Subject_Person_ID) REFERENCES Person(Person_ID) ON DELETE
    SET NULL,
        FOREIGN KEY (Subject_Territory_ID) REFERENCES Territory(Territory_ID) ON DELETE
    SET NULL
);
-- 7. Many-to-Many Linking Tables
-- Affiliation (Person <-> Organization) [cite: 479]
CREATE TABLE Affiliation (
    Person_ID INT,
    Org_ID INT,
    Role VARCHAR(100),
    Start_Date DATE,
    End_Date DATE,
    PRIMARY KEY (Person_ID, Org_ID, Start_Date),
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE,
    FOREIGN KEY (Org_ID) REFERENCES Organization(Org_ID) ON DELETE CASCADE
);
-- Controls (Organization <-> Territory) [cite: 485]
CREATE TABLE Controls (
    Org_ID INT,
    Territory_ID INT,
    PRIMARY KEY (Org_ID, Territory_ID),
    FOREIGN KEY (Org_ID) REFERENCES Organization(Org_ID) ON DELETE CASCADE,
    FOREIGN KEY (Territory_ID) REFERENCES Territory(Territory_ID) ON DELETE CASCADE
);
-- Threat_Assessment (Quaternary) [cite: 449]
CREATE TABLE Threat_Assessment (
    Person_ID INT,
    Fruit_ID VARCHAR(10),
    Org_ID INT,
    Level INT,
    Assessment_Date DATE,
    PRIMARY KEY (Person_ID, Fruit_ID, Org_ID, Level),
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE,
    FOREIGN KEY (Fruit_ID) REFERENCES Devil_Fruit(Fruit_ID) ON DELETE CASCADE,
    FOREIGN KEY (Org_ID) REFERENCES Organization(Org_ID) ON DELETE CASCADE,
    FOREIGN KEY (Level) REFERENCES Threat_Level(Level) ON DELETE CASCADE
);
-- Major_Incident (Quaternary) [cite: 488]
CREATE TABLE Major_Incident (
    Event_Name VARCHAR(100),
    Event_Date DATE,
    Person_ID INT,
    Org_ID INT,
    Territory_ID INT,
    PRIMARY KEY (
        Event_Name,
        Event_Date,
        Person_ID,
        Org_ID,
        Territory_ID
    ),
    FOREIGN KEY (Event_Name, Event_Date) REFERENCES Historical_Event(Event_Name, Event_Date) ON DELETE CASCADE,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE,
    FOREIGN KEY (Org_ID) REFERENCES Organization(Org_ID) ON DELETE CASCADE,
    FOREIGN KEY (Territory_ID) REFERENCES Territory(Territory_ID) ON DELETE CASCADE
);