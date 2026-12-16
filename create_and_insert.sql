CREATE TABLE Country (
    ID INTEGER PRIMARY KEY,
    Name VARCHAR2(50) NOT NULL
);

CREATE TABLE Genre (
    ID INTEGER PRIMARY KEY,
    Name VARCHAR2(50) NOT NULL
);

CREATE TABLE Subscription_Type (
    ID INTEGER PRIMARY KEY,
    Name VARCHAR2(50) NOT NULL
);

CREATE TABLE Users (
    ID INTEGER PRIMARY KEY,
    Username VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) NOT NULL,
    Registration_Date DATE,
    Country_ID INTEGER,
    FOREIGN KEY (Country_ID) REFERENCES Country(ID)
);

CREATE TABLE Artist (
    ID INTEGER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Country_ID INTEGER,
    FOREIGN KEY (Country_ID) REFERENCES Country(ID)
);

CREATE TABLE Album (
    ID INTEGER PRIMARY KEY,
    Title VARCHAR2(100) NOT NULL,
    Release_Year INTEGER,
    Artist_ID INTEGER,
    FOREIGN KEY (Artist_ID) REFERENCES Artist(ID)
);

CREATE TABLE Song (
    ID INTEGER PRIMARY KEY,
    Title VARCHAR2(100) NOT NULL,
    Duration INTEGER,
    Album_ID INTEGER,
    Genre_ID INTEGER,
    FOREIGN KEY (Album_ID) REFERENCES Album(ID),
    FOREIGN KEY (Genre_ID) REFERENCES Genre(ID)
);

CREATE TABLE Playlist (
    ID INTEGER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Creation_Date DATE,
    User_ID INTEGER,
    FOREIGN KEY (User_ID) REFERENCES Users(ID)
);

CREATE TABLE Subscription (
    ID INTEGER PRIMARY KEY,
    Start_Date DATE,
    End_Date DATE,
    User_ID INTEGER,
    Subscription_Type_ID INTEGER,
    FOREIGN KEY (User_ID) REFERENCES Users(ID),
    FOREIGN KEY (Subscription_Type_ID) REFERENCES Subscription_Type(ID)
);

CREATE TABLE Payment (
    ID INTEGER PRIMARY KEY,
    Payment_Date DATE,
    Amount NUMBER(10,2),
    Method VARCHAR2(30),
    User_ID INTEGER,
    Subscription_ID INTEGER,
    FOREIGN KEY (User_ID) REFERENCES Users(ID),
    FOREIGN KEY (Subscription_ID) REFERENCES Subscription(ID)
);

CREATE TABLE ListeningHistory (
    ID INTEGER PRIMARY KEY,
    Listen_Date DATE,
    Listened_Duration INTEGER,
    User_ID INTEGER,
    Song_ID INTEGER,
    FOREIGN KEY (User_ID) REFERENCES Users(ID),
    FOREIGN KEY (Song_ID) REFERENCES Song(ID)
);

CREATE TABLE Podcast (
    ID INTEGER PRIMARY KEY,
    Title VARCHAR2(100),
    Release_Date DATE,
    Duration INTEGER,
    Description VARCHAR2(100),
    Artist_ID INTEGER,
    Genre_ID INTEGER,
    FOREIGN KEY (Artist_ID) REFERENCES Artist(ID),
    FOREIGN KEY (Genre_ID) REFERENCES Genre(ID)
);

CREATE TABLE Playlist_Song (
    Playlist_ID INTEGER,
    Song_ID INTEGER,
    PRIMARY KEY (Playlist_ID, Song_ID),
    FOREIGN KEY (Playlist_ID) REFERENCES Playlist(ID),
    FOREIGN KEY (Song_ID) REFERENCES Song(ID)
);

CREATE TABLE Playlist_User (
    Playlist_ID INTEGER,
    User_ID INTEGER,
    PRIMARY KEY (Playlist_ID, User_ID),
    FOREIGN KEY (Playlist_ID) REFERENCES Playlist(ID),
    FOREIGN KEY (User_ID) REFERENCES Users(ID)
);

CREATE TABLE Liked_Song (
    User_ID INTEGER,
    Song_ID INTEGER,
    Liked_Date DATE,
    PRIMARY KEY (User_ID, Song_ID),
    FOREIGN KEY (User_ID) REFERENCES Users(ID),
    FOREIGN KEY (Song_ID) REFERENCES Song(ID)
);

CREATE TABLE Followed_Artist (
    User_ID INTEGER,
    Artist_ID INTEGER,
    Follow_Date DATE,
    PRIMARY KEY (User_ID, Artist_ID),
    FOREIGN KEY (User_ID) REFERENCES Users(ID),
    FOREIGN KEY (Artist_ID) REFERENCES Artist(ID)
);

INSERT INTO Country VALUES (1, 'Sweden');
INSERT INTO Country VALUES (2, 'Turkey');
INSERT INTO Country VALUES (3, 'South Korea');
INSERT INTO Country VALUES (4, 'United Kingdom');
INSERT INTO Country VALUES (5, 'Japan');
INSERT INTO Country VALUES (6, 'France');
INSERT INTO Country VALUES (7, 'USA');

INSERT INTO Genre VALUES (1, 'Pop');
INSERT INTO Genre VALUES (2, 'K-Pop');
INSERT INTO Genre VALUES (3, 'Rock');
INSERT INTO Genre VALUES (4, 'Dance');
INSERT INTO Genre VALUES (5, 'J-Pop');
INSERT INTO Genre VALUES (6, 'Rap');

INSERT INTO Subscription_Type VALUES (1, 'Free');
INSERT INTO Subscription_Type VALUES (2, 'Premium');
INSERT INTO Subscription_Type VALUES (3, 'Family');

INSERT INTO Users VALUES (1, 'user01', 'user01@example.com', DATE '2024-01-10', 2);
INSERT INTO Users VALUES (2, 'user02', 'user02@example.com', DATE '2024-01-12', 2);
INSERT INTO Users VALUES (3, 'user03', 'user03@example.com', DATE '2024-01-15', 2);
INSERT INTO Users VALUES (4, 'user04', 'user04@example.com', DATE '2024-01-18', 2);
INSERT INTO Users VALUES (5, 'user05', 'user05@example.com', DATE '2024-01-20', 2);
INSERT INTO Users VALUES (6, 'user06', 'user06@example.com', DATE '2024-01-22', 2);
INSERT INTO Users VALUES (7, 'user07', 'user07@example.com', DATE '2024-01-25', 2);
INSERT INTO Users VALUES (8, 'user08', 'user08@example.com', DATE '2024-01-27', 2);
INSERT INTO Users VALUES (9, 'user09', 'user09@example.com', DATE '2024-01-30', 1);
INSERT INTO Users VALUES (10, 'user10', 'user10@example.com', DATE '2024-02-02', 1);
INSERT INTO Users VALUES (11, 'user11', 'user11@example.com', DATE '2024-02-04', 1);
INSERT INTO Users VALUES (12, 'user12', 'user12@example.com', DATE '2024-02-06', 1);
INSERT INTO Users VALUES (13, 'user13', 'user13@example.com', DATE '2024-02-08', 1);
INSERT INTO Users VALUES (14, 'user14', 'user14@example.com', DATE '2024-02-10', 4);
INSERT INTO Users VALUES (15, 'user15', 'user15@example.com', DATE '2024-02-12', 4);
INSERT INTO Users VALUES (16, 'user16', 'user16@example.com', DATE '2024-02-14', 4);
INSERT INTO Users VALUES (17, 'user17', 'user17@example.com', DATE '2024-02-16', 4);
INSERT INTO Users VALUES (18, 'user18', 'user18@example.com', DATE '2024-02-18', 4);
INSERT INTO Users VALUES (19, 'user19', 'user19@example.com', DATE '2024-02-20', 7);
INSERT INTO Users VALUES (20, 'user20', 'user20@example.com', DATE '2024-02-22', 5);

INSERT INTO Artist VALUES (1, 'Zara Larsson', 1);
INSERT INTO Artist VALUES (2, 'Manifest', 2);
INSERT INTO Artist VALUES (3, 'Jennie', 3);
INSERT INTO Artist VALUES (4, 'RAYE', 4);
INSERT INTO Artist VALUES (5, 'Fujii Kaze', 5);
INSERT INTO Artist VALUES (6, 'ITZY', 3);
INSERT INTO Artist VALUES (7, 'Pamela', 2);
INSERT INTO Artist VALUES (8, 'Cortis', 3);
INSERT INTO Artist VALUES (9, 'NewJeans', 3);
INSERT INTO Artist VALUES (10, 'LE SSERAFIM', 3);
INSERT INTO Artist VALUES (11, 'PSY', 3);
INSERT INTO Artist VALUES (12, 'Enhypen', 3);
INSERT INTO Artist VALUES (13, 'Manga', 2);
INSERT INTO Artist VALUES (14, 'Dolu Kadehi Ters Tut', 2);
INSERT INTO Artist VALUES (15, 'Tarkan', 2);
INSERT INTO Artist VALUES (16, 'Stromae', 6);
INSERT INTO Artist VALUES (17, 'Shakira', 7);
INSERT INTO Artist VALUES (18, 'Rammstein', 4);
INSERT INTO Artist VALUES (19, 'Maneskin', 1);
INSERT INTO Artist VALUES (20, 'Indila', 6);

INSERT INTO Album VALUES (1, 'Midnight Sun', 2024, 1);
INSERT INTO Album VALUES (2, 'Manifest Hits', 2024, 2);
INSERT INTO Album VALUES (3, 'Ruby', 2025, 3);
INSERT INTO Album VALUES (4, 'This Music May Contain Hope', 2026, 4);
INSERT INTO Album VALUES (5, 'Help Ever Hurt Never', 2020, 5);
INSERT INTO Album VALUES (6, 'ITz ME', 2020, 6);
INSERT INTO Album VALUES (7, 'Sehir Rehberi', 2004, 7);
INSERT INTO Album VALUES (8, 'GREENGREEN', 2025, 8);
INSERT INTO Album VALUES (9, 'NJWMX', 2023, 9);
INSERT INTO Album VALUES (10, 'Crazy', 2024, 10);
INSERT INTO Album VALUES (11, 'PSY 7TH', 2015, 11);
INSERT INTO Album VALUES (12, 'Border Carnival', 2021, 12);
INSERT INTO Album VALUES (13, 'NewJeans 1st EP', 2022, 9);
INSERT INTO Album VALUES (14, 'e-akustik', 2012, 13);
INSERT INTO Album VALUES (15, 'Sehr-i Huzun', 2009, 13);
INSERT INTO Album VALUES (16, 'Karanlik', 2021, 14);
INSERT INTO Album VALUES (17, 'Olurum Sana', 1997, 15);
INSERT INTO Album VALUES (18, 'Dudu', 2003, 15);
INSERT INTO Album VALUES (19, 'Karma', 2001, 15);
INSERT INTO Album VALUES (20, 'Racine Carree', 2013, 16);
INSERT INTO Album VALUES (21, 'Oral Fixation', 2005, 17);
INSERT INTO Album VALUES (22, 'Sehnsucht', 1997, 18);
INSERT INTO Album VALUES (23, 'Il Ballo Della Vita', 2018, 19);
INSERT INTO Album VALUES (24, 'Mini World', 2014, 20);

INSERT INTO Song VALUES (1, 'Midnight Sun', 189, 1, 4);
INSERT INTO Song VALUES (2, 'Hileli', 202, 2, 1);
INSERT INTO Song VALUES (3, 'Like Jennie', 123, 3, 2);
INSERT INTO Song VALUES (4, 'Where Is My Husband', 197, 4, 3);
INSERT INTO Song VALUES (5, 'Shinunoga E-Wa', 185, 5, 5);
INSERT INTO Song VALUES (6, 'Thats No No', 180, 6, 2);
INSERT INTO Song VALUES (7, 'Istanbul', 263, 7, 1);
INSERT INTO Song VALUES (8, 'REDRED', 163, 8, 2);
INSERT INTO Song VALUES (9, 'Super Shy', 154, 9, 2);
INSERT INTO Song VALUES (10, 'Crazy', 164, 10, 2);
INSERT INTO Song VALUES (11, 'Gangnam Style', 219, 11, 2);
INSERT INTO Song VALUES (12, 'Drunk-Dazed', 193, 12, 2);
INSERT INTO Song VALUES (13, 'New Jeans', 108, 13, 2);
INSERT INTO Song VALUES (14, 'Attention', 180, 13, 2);
INSERT INTO Song VALUES (15, 'Hype Boy', 179, 13, 2);
INSERT INTO Song VALUES (16, 'Cookie', 235, 13, 2);
INSERT INTO Song VALUES (17, 'Hurt', 177, 13, 2);
INSERT INTO Song VALUES (18, 'Seoul City', 164, 3, 2);
INSERT INTO Song VALUES (19, 'Beni Benimle Birak', 266, 14, 1);
INSERT INTO Song VALUES (20, 'Hayat Bu Iste', 331, 14, 1);
INSERT INTO Song VALUES (21, 'Dursun Zaman', 287, 14, 1);
INSERT INTO Song VALUES (22, 'Dunyanin Sonunda Dogmusum', 260, 15, 1);
INSERT INTO Song VALUES (23, 'Gun Batimi', 413, 15, 1);
INSERT INTO Song VALUES (24, 'Beyler', 237, 16, 1);
INSERT INTO Song VALUES (25, 'Yalan', 219, 16, 1);
INSERT INTO Song VALUES (26, 'Madem', 246, 16, 1);
INSERT INTO Song VALUES (27, 'Simarik', 235, 17, 1);
INSERT INTO Song VALUES (28, 'Dudu', 277, 18, 1);
INSERT INTO Song VALUES (29, 'Kuzu Kuzu', 233, 19, 1);
INSERT INTO Song VALUES (30, 'Uzak', 296, 19, 1);
INSERT INTO Song VALUES (31, 'Alors On Danse', 227, 20, 4);
INSERT INTO Song VALUES (32, 'Hips Dont Lie', 218, 21, 6);
INSERT INTO Song VALUES (33, 'Du Hast', 234, 22, 3);
INSERT INTO Song VALUES (34, 'ZITTI E BUONI', 193, 23, 3);
INSERT INTO Song VALUES (35, 'Derniere Danse', 211, 24, 4);

INSERT INTO Playlist VALUES (1, 'Liked Songs', DATE '2024-04-01', 1);
INSERT INTO Playlist VALUES (2, 'Gym Mix', DATE '2024-04-05', 2);
INSERT INTO Playlist VALUES (3, 'Chill Vibes', DATE '2024-04-10', 3);
INSERT INTO Playlist VALUES (4, 'K-Pop Favorites', DATE '2024-04-15', 4);
INSERT INTO Playlist VALUES (5, 'Night Drive', DATE '2024-04-20', 5);

INSERT INTO Subscription VALUES (1, DATE '2024-01-01', DATE '2025-01-01', 1, 2);
INSERT INTO Subscription VALUES (2, DATE '2024-02-01', DATE '2025-02-01', 2, 1);
INSERT INTO Subscription VALUES (3, DATE '2024-03-01', DATE '2025-03-01', 3, 3);
INSERT INTO Subscription VALUES (4, DATE '2024-01-15', DATE '2025-01-15', 4, 2);
INSERT INTO Subscription VALUES (5, DATE '2024-02-10', DATE '2025-02-10', 5, 2);

INSERT INTO Payment VALUES (1, DATE '2024-01-01', 29.99, 'Credit Card', 1, 1);
INSERT INTO Payment VALUES (2, DATE '2024-02-01', 0.00, 'None', 2, 2);
INSERT INTO Payment VALUES (3, DATE '2024-03-01', 49.99, 'PayPal', 3, 3);
INSERT INTO Payment VALUES (4, DATE '2024-01-15', 29.99, 'Credit Card', 4, 4);
INSERT INTO Payment VALUES (5, DATE '2024-02-10', 29.99, 'Debit Card', 5, 5);

INSERT INTO ListeningHistory VALUES (1, DATE '2024-05-01', 180, 1, 1);
INSERT INTO ListeningHistory VALUES (2, DATE '2024-05-02', 190, 1, 2);
INSERT INTO ListeningHistory VALUES (3, DATE '2024-05-03', 120, 2, 3);
INSERT INTO ListeningHistory VALUES (4, DATE '2024-05-04', 197, 3, 4);
INSERT INTO ListeningHistory VALUES (5, DATE '2024-05-05', 185, 3, 5);

INSERT INTO Podcast VALUES (1, 'Music Talks', DATE '2024-01-15', 1800, 'Podcast about music', 1, 1);
INSERT INTO Podcast VALUES (2, 'K-pop World', DATE '2024-02-10', 2400, 'K-pop culture and news', 9, 2);
INSERT INTO Podcast VALUES (3, 'Modern Music', DATE '2024-03-05', 2000, 'Music trends and news', 4, 1);

INSERT INTO Playlist_Song VALUES (1, 1);
INSERT INTO Playlist_Song VALUES (1, 2);
INSERT INTO Playlist_Song VALUES (1, 3);
INSERT INTO Playlist_Song VALUES (1, 4);
INSERT INTO Playlist_Song VALUES (1, 5);
INSERT INTO Playlist_Song VALUES (2, 6);
INSERT INTO Playlist_Song VALUES (2, 8);
INSERT INTO Playlist_Song VALUES (2, 10);
INSERT INTO Playlist_Song VALUES (2, 11);
INSERT INTO Playlist_Song VALUES (2, 12);

INSERT INTO Playlist_User VALUES (1, 1);
INSERT INTO Playlist_User VALUES (2, 2);
INSERT INTO Playlist_User VALUES (3, 3);
INSERT INTO Playlist_User VALUES (4, 4);
INSERT INTO Playlist_User VALUES (5, 5);

INSERT INTO Liked_Song VALUES (1, 1, DATE '2024-05-01');
INSERT INTO Liked_Song VALUES (1, 2, DATE '2024-05-02');
INSERT INTO Liked_Song VALUES (2, 3, DATE '2024-05-03');
INSERT INTO Liked_Song VALUES (3, 5, DATE '2024-05-04');
INSERT INTO Liked_Song VALUES (4, 11, DATE '2024-05-05');

INSERT INTO Followed_Artist VALUES (1, 1, DATE '2024-04-01');
INSERT INTO Followed_Artist VALUES (1, 2, DATE '2024-04-02');
INSERT INTO Followed_Artist VALUES (2, 3, DATE '2024-04-03');
INSERT INTO Followed_Artist VALUES (2, 4, DATE '2024-04-04');
INSERT INTO Followed_Artist VALUES (3, 5, DATE '2024-04-05');

