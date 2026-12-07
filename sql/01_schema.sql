-- Lost and Found DB: database and tables

-- 1. Create the Database
CREATE DATABASE UQU_LostAndFound_DB;
USE UQU_LostAndFound_DB;

-- 2. Create Staff Table (Personnel responsible for approvals/verification)
CREATE TABLE Staff (
    Staff_ID INT PRIMARY KEY,               -- Primary Key: Unique Staff Identifier
    Staff_Name VARCHAR(100) NOT NULL,       -- Staff Name (Mandatory)
    Staff_Email VARCHAR(100) UNIQUE NOT NULL -- Staff Email (Must be unique and mandatory)
);

-- 3. Create User Table (Users responsible for reporting/registering items)
CREATE TABLE User (
    User_ID INT PRIMARY KEY,                -- Primary Key: Unique User Identifier
    Name VARCHAR(100) NOT NULL,             -- User Name (Mandatory)
    Email VARCHAR(100) UNIQUE NOT NULL      -- User Email (Must be unique and mandatory)
);

-- 4. Create User_Role Table (Junction table for User M:N Role relationship)
-- Note: This table implements the required composite Primary Key (Role, User_ID)
CREATE TABLE User_Role (
    User_ID INT NOT NULL,
    Role VARCHAR(50) NOT NULL,              -- e.g., 'Reporter', 'Registrar'
    
    -- Applying the required composite Primary Key
    PRIMARY KEY (User_ID, Role),
    
    -- Foreign Key reference to the User table
    FOREIGN KEY (User_ID) REFERENCES User(User_ID)
        ON DELETE CASCADE,

    -- CONSTRAINT: Ensure the role is restricted to specific valid types
    CONSTRAINT CHK_User_Role CHECK (Role IN ('Reporter', 'Registrar'))
);

-- 5. Create Lost_Item Table (Items reported as lost)
CREATE TABLE Lost_Item (
    Item_ID INT PRIMARY KEY,
    Item_Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Location_Lost VARCHAR(100) NOT NULL,
    Date_Lost DATE NOT NULL,
    Status VARCHAR(50) NOT NULL,            -- e.g., 'Reported', 'Approved', 'Matched'
    User_ID INT NOT NULL,                   -- Foreign Key: User who reported the item
    Staff_ID INT,                           -- Foreign Key: Staff who approved the report (can be NULL initially)
    
    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID),

    -- CONSTRAINT: Ensure the status is one of the valid workflow steps
    CONSTRAINT CHK_Lost_Status CHECK (Status IN ('Reported', 'Approved', 'Matched'))
);

-- 6. Create Found_Item Table (Items registered as found)
CREATE TABLE Found_Item (
    Found_ID INT PRIMARY KEY,
    Item_Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Location_Found VARCHAR(100) NOT NULL,
    Date_Found DATE NOT NULL,
    Status VARCHAR(50) NOT NULL,            -- e.g., 'Registered', 'Verified', 'Matched'
    User_ID INT NOT NULL,                   -- Foreign Key: User who registered the item
    Staff_ID INT,                           -- Foreign Key: Staff who verified the item (can be NULL initially)

    FOREIGN KEY (User_ID) REFERENCES User(User_ID),
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID),

    -- CONSTRAINT: Ensure the status is one of the valid workflow steps
    CONSTRAINT CHK_Found_Status CHECK (Status IN ('Registered', 'Verified', 'Matched'))
);

-- 7. Create Match_Record Table (Record of successful item matches)
CREATE TABLE Match_Record (
    Match_ID INT PRIMARY KEY,
    Match_Date DATE NOT NULL,
    Match_Status VARCHAR(50) NOT NULL,      -- e.g., 'Confirmed', 'Pending'
    Found_ID INT NOT NULL UNIQUE,           -- Foreign Key: Linked Found Item (UNIQUE as a found item is part of only one definitive match record)
    Item_ID INT NOT NULL UNIQUE,            -- Foreign Key: Linked Lost Item (UNIQUE as a lost item is part of only one definitive match record)
    Staff_ID INT NOT NULL,                  -- Foreign Key: Staff who confirmed the match

    FOREIGN KEY (Found_ID) REFERENCES Found_Item(Found_ID),
    FOREIGN KEY (Item_ID) REFERENCES Lost_Item(Item_ID),
    FOREIGN KEY (Staff_ID) REFERENCES Staff(Staff_ID)
);
