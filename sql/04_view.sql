-- Lost and Found DB: view of approved lost items still waiting for a confirmed match
USE UQU_LostAndFound_DB;

-- Query 7: Create a VIEW that lists all Lost Items that are 'Approved' but not yet part of any Confirmed Match Record. This is a simple report of pending returns.
CREATE VIEW Unmatched_Approved_Lost_Items AS
SELECT 
    Item_ID,
    Item_Name,
    Description,
    Location_Lost,
    Date_Lost
FROM Lost_Item 
WHERE Status = 'Approved'
AND Item_ID NOT IN (SELECT Item_ID FROM Match_Record WHERE Match_Status = 'Confirmed');

-- Select data from the generated VIEW (Run this to see the report)
SELECT * FROM Unmatched_Approved_Lost_Items;
