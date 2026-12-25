-- Fyller tabellerna med testdata.

USE Festivalen_Alvljud;
GO

-- 1. Besökare
INSERT INTO Customer (Name, Email, Phone)
VALUES
(N'Anna Svensson', N'anna@email.com', N'0701111111'),
(N'Erik Johansson', N'erik@email.com', N'0702222222'),
(N'Sara Andersson', N'sara@email.com', N'0703333333'),
(N'Johan Nilsson', N'johan@email.com', N'0704444444'),
(N'Emma Karlsson', N'emma@email.com', N'0705555555');
GO

-- 2. Biljettyper
INSERT INTO Ticket_Type (Name, Price, TotalTickets)
VALUES
(N'Festivalpass', 1299.00, 800),
(N'Dagspass fredag', 499.00, 300),
(N'Dagspass lördag', 599.00, 400),
(N'Dagspass söndag', 399.00, 300),
(N'VIP-pass', 1999.00, 200);
GO

-- 3. Artister
INSERT INTO Artist (Name, Country)
VALUES
(N'Zara Larsson', N'Sverige'),
(N'Veronica Maggio', N'Sverige'),
(N'Kygo', N'Norge'),
(N'MØ', N'Danmark'),
(N'Benjamin Ingrosso', N'Sverige');
GO

-- 4. Musikgenrer
INSERT INTO Genre (Name)
VALUES
(N'Pop'),
(N'House'),
(N'Electronic'),
(N'Indie Pop'),
(N'Dance Pop');
GO

-- 5. Scener
INSERT INTO Stage (Name, Capacity)
VALUES
(N'Stora Scenen', 1000),
(N'Lilla Scenen', 400),
(N'Elektroniska Scenen', 600),
(N'Parkscenen', 300),
(N'Klubbscenen', 200);
GO

-- 6. Beställningar
INSERT INTO Customer_Order (CustomerId, OrderDate)
VALUES
(1, '2027-06-01'),
(2, '2027-06-03'),
(3, '2027-06-05'),
(4, '2027-06-07'),
(5, '2027-06-10');
GO

-- 7. Biljetter
INSERT INTO Ticket (CustomerOrderId, TicketTypeId, PricePaid, ScannedAt)
VALUES
(1, 1, 1299.00, '2027-07-10 12:15:00'),
(1, 5, 1999.00, NULL),
(2, 2, 499.00, '2027-07-09 13:20:00'),
(2, 3, 599.00, NULL),
(3, 1, 1299.00, NULL),
(3, 4, 399.00, '2027-07-11 11:30:00'),
(4, 5, 1999.00, NULL),
(4, 2, 499.00, '2027-07-09 14:10:00'),
(5, 3, 599.00, NULL),
(5, 4, 399.00, NULL);
GO

-- 8. Koppling mellan artister och genrer
INSERT INTO Artist_Genre (ArtistId, GenreId)
VALUES
(1, 1),
(1, 5),
(2, 1),
(2, 4),
(3, 2),
(3, 3),
(4, 3),
(4, 4),
(5, 1),
(5, 5);
GO

-- 9. Artisternas framträdanden
INSERT INTO Performance (ArtistId, StageId, StartTime, EndTime)
VALUES
-- Fredag 9 juli
(1, 1, '2027-07-09 18:00:00', '2027-07-09 19:00:00'),
(3, 2, '2027-07-09 18:00:00', '2027-07-09 19:00:00'),
(4, 3, '2027-07-09 18:00:00', '2027-07-09 19:00:00'),
(5, 4, '2027-07-09 18:00:00', '2027-07-09 19:00:00'),
(2, 5, '2027-07-09 19:10:00', '2027-07-09 20:10:00'),

-- Lördag 10 juli
(1, 1, '2027-07-10 12:00:00', '2027-07-10 13:00:00'),
(3, 1, '2027-07-10 13:10:00', '2027-07-10 14:10:00'),
(3, 2, '2027-07-10 12:00:00', '2027-07-10 13:00:00'),
(1, 2, '2027-07-10 13:10:00', '2027-07-10 14:10:00'),
(4, 3, '2027-07-10 12:00:00', '2027-07-10 13:00:00'),
(2, 4, '2027-07-10 13:10:00', '2027-07-10 14:10:00'),
(5, 5, '2027-07-10 13:10:00', '2027-07-10 14:10:00'),

-- Söndag 11 juli
(1, 1, '2027-07-11 12:00:00', '2027-07-11 13:00:00'),
(3, 2, '2027-07-11 12:00:00', '2027-07-11 13:00:00'),
(4, 3, '2027-07-11 12:00:00', '2027-07-11 13:00:00');
GO

-- 10. Volontärer
INSERT INTO Volunteer (Name, Phone)
VALUES
(N'Lisa Berg', N'0706666666'),
(N'Marcus Lind', N'0707777777'),
(N'Elin Holm', N'0708888888'),
(N'Oskar Ek', N'0709999999'),
(N'Julia Lund', N'0701234567');
GO


-- 11. Arbetspass
INSERT INTO Shift (StageId, StartTime, EndTime)
VALUES
-- Fredag 9 juli
(1, '2027-07-09 17:30:00', '2027-07-09 21:30:00'),
(2, '2027-07-09 17:30:00', '2027-07-09 21:30:00'),

-- Lördag 10 juli
(1, '2027-07-10 10:00:00', '2027-07-10 14:00:00'),
(3, '2027-07-10 11:30:00', '2027-07-10 15:00:00'),
(4, '2027-07-10 12:30:00', '2027-07-10 15:00:00'),

-- Söndag 11 juli
(1, '2027-07-11 11:30:00', '2027-07-11 14:00:00');
GO


-- 12. Koppling mellan volontärer och arbetspass
INSERT INTO Volunteer_Shift (VolunteerId, ShiftId)
VALUES
(1, 1),
(2, 1),
(2, 2),
(3, 2),
(3, 3),
(4, 3),
(4, 4),
(5, 4),
(5, 5),
(1, 5),
(1, 6);
GO
