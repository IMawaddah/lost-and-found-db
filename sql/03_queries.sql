-- Lost and Found DB: example queries 1-6
USE UQU_LostAndFound_DB;

-- Query 1: Retrieve all Lost Items reported in November (Month 11)
SELECT Item_Name, Location_Lost, Date_Lost 
FROM Lost_Item 
WHERE MONTH(Date_Lost) = 11;

-- Query 2: Retrieve the names and emails of Users who have the 'Reporter' role
SELECT Name, Email
FROM User
WHERE User_ID IN (SELECT User_ID FROM User_Role WHERE Role = 'Reporter');

-- Query 3: Count the number of Lost Items approved by each Staff member, showing only those with more than one approval
SELECT S.Staff_Name, COUNT(L.Item_ID) AS Approved_Reports_Count
FROM Staff S
JOIN Lost_Item L ON S.Staff_ID = L.Staff_ID
WHERE L.Status = 'Approved'
GROUP BY S.Staff_Name
HAVING COUNT(L.Item_ID) > 1;

-- Query 4: Calculate the average number of days it took for a confirmed match after the item was found
SELECT AVG(DATEDIFF(M.Match_Date, F.Date_Found)) AS Average_Days_To_Match
FROM Match_Record M
JOIN Found_Item F ON M.Found_ID = F.Found_ID
WHERE M.Match_Status = 'Confirmed';

-- Query 5: Show confirmed matches, including the name of the lost item, the name of the user who reported it, and the staff member who confirmed the match.
SELECT 
    M.Match_ID,
    LI.Item_Name AS Lost_Item_Name,
    U.Name AS Reported_By_User,
    S.Staff_Name AS Match_Confirmed_By_Staff,
    M.Match_Date
FROM Match_Record M
JOIN Lost_Item LI ON M.Item_ID = LI.Item_ID  -- Join with Lost Item
JOIN User U ON LI.User_ID = U.User_ID        -- Join with User who reported it
JOIN Staff S ON M.Staff_ID = S.Staff_ID      -- Join with Staff who confirmed it
WHERE M.Match_Status = 'Confirmed';

-- Query 6: Find the names of Staff members who have verified a Found Item that is NOT part of a Confirmed Match Record.
SELECT Staff_Name
FROM Staff
WHERE Staff_ID IN (
    SELECT Staff_ID
    FROM Found_Item
    WHERE Status = 'Verified' 
      AND Found_ID NOT IN (SELECT Found_ID FROM Match_Record WHERE Match_Status = 'Confirmed')
);
