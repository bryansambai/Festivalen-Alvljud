-- Svarar på casets frågor och visar CRUD.

USE Festivalen_Alvljud;
GO

-- Fråga 1: Lördagens spelschema per scen.
SELECT
Stage.Name AS Scen,
Artist.Name AS Artist,
Performance.StartTime,
Performance.EndTime 
FROM Performance
INNER JOIN Artist
    ON Performance.ArtistId = Artist.ArtistId
INNER JOIN Stage
    ON Performance.StageId = Stage.StageId
WHERE Performance.StartTime >= '2027-07-10'
    AND Performance.StartTime < '2027-07-11'
ORDER BY
    Stage.Name,
    Performance.StartTime,
    Artist.Name;
GO

-- Fråga 2: Artister som spelar mer än en gång.
SELECT
Artist.Name AS Artist,
COUNT(*) AS AntalSpelningar
FROM Performance
INNER JOIN Artist
    ON Performance.ArtistId = Artist.ArtistId
GROUP BY Artist.Name
HAVING COUNT(*) > 1
ORDER BY AntalSpelningar DESC;
GO

-- Fråga 3: Sålda biljetter per biljettyp och antal kvarvarande.
SELECT
Ticket_Type.Name AS Biljettyp,
Ticket_Type.TotalTickets,
COUNT(Ticket.TicketId) AS SåldaBiljetter,
Ticket_Type.TotalTickets - COUNT(Ticket.TicketId) AS KvarvarandeBiljett
FROM Ticket_Type
LEFT JOIN Ticket
    ON Ticket_Type.TicketTypeId = Ticket.TicketTypeId
GROUP BY
Ticket_Type.Name,
Ticket_Type.TotalTickets
ORDER BY Ticket_Type.Name;
GO

-- Biljetter som har sålts men aldrig skannats.
SELECT
Ticket.TicketId,
Ticket_Type.Name AS Biljettyp,
Ticket.ScannedAt
FROM Ticket
INNER JOIN Ticket_Type
    ON Ticket.TicketTypeId = Ticket_Type.TicketTypeId
WHERE Ticket.ScannedAt is NULL;
GO

-- Den totala intäkten per biljettyp.
SELECT
Ticket_Type.Name AS Biljettyp,
SUM(Ticket.PricePaid) AS TotalaIntäkten
FROM Ticket_Type
LEFT JOIN Ticket
    ON Ticket.TicketTypeId = Ticket_Type.TicketTypeId
GROUP BY 
Ticket_Type.Name;
GO
