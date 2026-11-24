/*
====================================================================
Script Name: EC_IT143_W5.2_Angolan_Football_CB.sql
Author: Carlos Braga
Date: [Insert Today's Date]
Purpose: Answers to four questions regarding the Angolan Football data set.
====================================================================
*/

-- ==================================================================
-- Question 1
-- Author: Carlos Braga (Me)
-- Question: How many players are currently registered on each Angolan football team?
-- ==================================================================
SELECT 
    T.TeamName, 
    COUNT(P.PlayerID) AS PlayerCount
FROM Angolan_Teams T
LEFT JOIN Angolan_Players P ON T.TeamID = P.TeamID
GROUP BY T.TeamName;

-- ==================================================================
-- Question 2
-- Author: Carlos Braga (Me)
-- Question: What is the breakdown of player positions for each specific team?
-- ==================================================================
SELECT 
    T.TeamName, 
    P.Position, 
    COUNT(P.PlayerID) AS PositionCount
FROM Angolan_Teams T
JOIN Angolan_Players P ON T.TeamID = P.TeamID
GROUP BY T.TeamName, P.Position
ORDER BY T.TeamName, P.Position;

-- ==================================================================
-- Question 3
-- Author: Carlos Braga (Me)
-- Question: Can you provide a list of all players along with the city their team is based in?
-- ==================================================================
SELECT 
    P.PlayerName, 
    P.Position, 
    T.TeamName, 
    T.City
FROM Angolan_Players P
JOIN Angolan_Teams T ON P.TeamID = T.TeamID;

-- ==================================================================
-- Question 4
-- Author: Nsima John (Peer from Discussion Board)
-- Question: For the Angolan Football data, which players are playing as 'Forward' for a team based in Luanda?
-- ==================================================================
SELECT 
    P.PlayerName, 
    P.Position, 
    T.TeamName, 
    T.City
FROM Angolan_Players P
JOIN Angolan_Teams T ON P.TeamID = T.TeamID
WHERE P.Position = 'Forward' AND T.City = 'Luanda';