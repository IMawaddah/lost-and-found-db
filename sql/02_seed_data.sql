-- Lost and Found DB: sample data (5 rows per table)
USE UQU_LostAndFound_DB;

-- Insert 5 records into Staff
INSERT INTO Staff (Staff_ID, Staff_Name, Staff_Email) VALUES
(101, 'Alex Morgan', 'alex.morgan@example.edu'),
(102, 'Sam Carter', 'sam.carter@example.edu'),
(103, 'Drew Hayes', 'drew.hayes@example.edu'),
(104, 'Robin Quinn', 'robin.quinn@example.edu'),
(105, 'Jamie Foster', 'jamie.foster@example.edu');

-- Insert 5 records into User
INSERT INTO User (User_ID, Name, Email) VALUES
(201, 'Taylor Brooks', 'taylor.brooks@student.example.edu'),
(202, 'Jordan Lee', 'jordan.lee@student.example.edu'),
(203, 'Casey Rivera', 'casey.rivera@student.example.edu'),
(204, 'Riley Chen', 'riley.chen@example.edu'),
(205, 'Morgan Patel', 'morgan.patel@student.example.edu');

-- Insert 5 records into User_Role
INSERT INTO User_Role (User_ID, Role) VALUES
(201, 'Reporter'),
(201, 'Registrar'), -- Taylor has two roles
(202, 'Reporter'),
(203, 'Registrar'),
(204, 'Reporter');

-- Insert 5 records into Lost_Item (Note: Item 303 is not approved yet)
INSERT INTO Lost_Item (Item_ID, Item_Name, Description, Location_Lost, Date_Lost, Status, User_ID, Staff_ID) VALUES
(301, 'Blue Bag', 'Small backpack with university logo', 'Library 1st floor', '2025-11-01', 'Approved', 201, 101),
(302, 'ID Card', 'Student ID for Jordan Lee', 'Cafeteria', '2025-11-05', 'Approved', 202, 102),
(303, 'Black Umbrella', 'Large black folding umbrella', 'Gate 1 main entrance', '2025-11-08', 'Reported', 201, NULL), 
(304, 'Glasses', 'Rayban prescription glasses', 'Lecture Hall 5', '2025-10-25', 'Approved', 204, 103),
(305, 'Flash Drive', '8GB USB drive, blue', 'Computer Lab C', '2025-11-10', 'Approved', 205, 101);

-- Insert 5 records into Found_Item (Note: Item 404 is not verified yet)
INSERT INTO Found_Item (Found_ID, Item_Name, Description, Location_Found, Date_Found, Status, User_ID, Staff_ID) VALUES
(401, 'Blue Backpack', 'Small backpack, empty', 'Library entrance desk', '2025-11-02', 'Verified', 203, 101), -- Matches 301
(402, 'Student Card', 'University ID for Jordan Lee', 'Security Office', '2025-11-05', 'Verified', 203, 102), -- Matches 302
(403, 'Wallet', 'Brown leather wallet with cash', 'Parking Lot B', '2025-11-06', 'Verified', 205, 103),
(404, 'Keys', 'Set of 3 keys on a red keychain', 'Admin Building', '2025-11-09', 'Registered', 201, NULL), 
(405, 'Prescription Glasses', 'Black frame glasses', 'Lecture Hall 5', '2025-10-27', 'Verified', 202, 104); -- Matches 304

-- Insert 5 records into Match_Record (Linking the found and lost items)
INSERT INTO Match_Record (Match_ID, Match_Date, Match_Status, Found_ID, Item_ID, Staff_ID) VALUES
(501, '2025-11-03', 'Confirmed', 401, 301, 101), -- Match: Blue Bag (301) & Blue Backpack (401)
(502, '2025-11-06', 'Confirmed', 402, 302, 102), -- Match: ID Card (302) & Student Card (402)
(503, '2025-10-28', 'Confirmed', 405, 304, 103), -- Match: Glasses (304) & Prescription Glasses (405)
(504, '2025-11-11', 'Pending', 403, 305, 104), -- Test Match: Wallet (403) & Flash Drive (305) - Pending
(505, '2025-11-12', 'Pending', 404, 303, 105); -- Test Match: Keys (404) & Umbrella (303) - Pending
