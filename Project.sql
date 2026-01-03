CREATE DATABASE Pet_Adoption_System;
USE Pet_Adoption_System;

CREATE TABLE Persons (
			PID INT AUTO_INCREMENT PRIMARY KEY,
			Role ENUM('User','Admin') NOT NULL
    );
    
 CREATE TABLE Users (
			UID INT AUTO_INCREMENT PRIMARY KEY,
			PersonID INT,
			name VARCHAR(50) NOT NULL,
			Password VARCHAR(20) NOT NULL,
			Email VARCHAR(30) NOT NULL,
			fName VARCHAR(50),
			lName VARCHAR(50),
            locationID INT,
			RegDate DATETIME DEFAULT CURRENT_TIMESTAMP,
			FOREIGN KEY (PersonID) REFERENCES Persons(PID)
    );
    
 CREATE TABLE Admins (
            AID INT PRIMARY KEY,
            PersonID INT,
            name VARCHAR(50) NOT NULL,
            Password VARCHAR(20) NOT NULL,
            Email VARCHAR(30) NOT NULL,
            fName VARCHAR(50),
            lName VARCHAR(50),
            FOREIGN KEY (PersonID) REFERENCES Persons(PID)
    );   
    
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(15) UNIQUE
);
    
CREATE TABLE Pets (
			PetID INT AUTO_INCREMENT PRIMARY KEY,
            AnimalName VARCHAR(30),
            CategoryID INT(15),
			Breed VARCHAR(15),
			Colour VARCHAR(15),
			Weight VARCHAR(25),
			AGE VARCHAR(20),
			Potty_trained VARCHAR(10),
			Dietary VARCHAR(60),
			Adoption_status VARCHAR(10),
			ownerID INT,
			FOREIGN KEY (ownerID) REFERENCES Users (UID),
            FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
   
CREATE TABLE PetImages (
			ImageID INT AUTO_INCREMENT PRIMARY KEY,
			PetID INT,
			imageURL VARCHAR(100),
			FOREIGN KEY (PetID) REFERENCES Pets(PetID)
);

CREATE TABLE Adoption (
			aID INT AUTO_INCREMENT PRIMARY KEY,
            pID INT,
            adopterID INT,
            dateOfAdoption DATE,
            FOREIGN KEY (pID) REFERENCES Pets(PetID),
            FOREIGN KEY (adopterID) REFERENCES Users(UID)
            );
            
CREATE TABLE Shelters (
			SID INT AUTO_INCREMENT PRIMARY KEY,
            name VARCHAR(50),
            capacity VARCHAR(30),
            availablePets INT,
            FOREIGN KEY (availablePets) REFERENCES Pets(PetID)
            );
            
CREATE TABLE UserLocation (
			LocID INT AUTO_INCREMENT PRIMARY KEY,
            uID INT,
			City VARCHAR(30),
            Country VARCHAR(30),
			FOREIGN KEY (uID) REFERENCES Users(UID)
			);

            
CREATE TABLE ShelterLocation (
			LocID INT AUTO_INCREMENT PRIMARY KEY,
            uID INT,
            sID INT,
			City VARCHAR(30),
            Country VARCHAR(30),
			FOREIGN KEY (uID) REFERENCES Users(UID),
            FOREIGN KEY (sID) REFERENCES Shelters(SID)
            );
            
ALTER TABLE Shelters
ADD location INT;
ALTER TABLE Shelters
ADD FOREIGN KEY (location) REFERENCES ShelterLocation(LocID);

CREATE TABLE UserRatings (
			rID INT AUTO_INCREMENT PRIMARY KEY,
            uID INT,
            pID INT,
            Rating FLOAT,
            Review VARCHAR(200),
            Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
            FOREIGN KEY (uID) REFERENCES Users(UID),
            FOREIGN KEY (pID) REFERENCES Pets(PetID)
            );
            
CREATE TABLE SearchCriteria (
			SearchID INT AUTO_INCREMENT PRIMARY KEY,
            adopterID INT,
            CategoryID INT,
            criteriaType VARCHAR(100),
            FOREIGN KEY (adopterID) REFERENCES Users(UID),
            FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
            );
            

INSERT INTO Persons (Role) VALUES ('User');

SET @PID = LAST_INSERT_ID();
SET @UID = LAST_INSERT_ID();
INSERT INTO Users (UID, PersonID, name, Password, Email, fName, lName) 
VALUES (@UID,@PID, 'Nabil', '000', 'nazibul.nabil@gmail.com', 'Nazibul', 'Islam');


SELECT 
    CASE
        WHEN Users.PersonID IS NULL AND Admins.PersonID IS NULL THEN 'Incorrect credentials'
        ELSE Persons.PID
    END AS PID,
    CASE
        WHEN Users.PersonID IS NULL AND Admins.PersonID IS NULL THEN NULL
        ELSE Persons.Role
    END AS Role,
    CASE
        WHEN Users.PersonID IS NULL AND Admins.PersonID IS NULL THEN NULL
        ELSE users.fName
    END AS fName,
    CASE
        WHEN Persons.Role = 'User' THEN Users.UID
		WHEN Persons.Role = 'Admin' THEN Admins.AID
        ELSE NULL
    END AS IdentityID
FROM Persons
LEFT JOIN Users ON Persons.PID = Users.PersonID
LEFT JOIN Admins ON Persons.PID = Admins.PersonID
WHERE
    (Users.Email = 'nazibul.nabil@gmail.com' OR Admins.Email = 'nazibul.nabil@gmail.com') AND
    (Users.Password = '000' OR Admins.Password = '000');
		
            
INSERT INTO Persons (Role) VALUES ('User');

SET @PID = LAST_INSERT_ID();
SET @UID = LAST_INSERT_ID();
INSERT INTO Users (PersonID, name, Password, Email, fName, lName, locationID)
VALUES 
(@PID, 'masud', '152436', 'tom@gmail.com', 'Tom', 'holand', 1),
(@PID, 'mahbub', '1215553', 'mahbub@gmail.com', 'mahbub', 'ahmed', 2),
(@PID, 'ahmed', '15253123', 'ahmed@gmail.com', 'ahmed', 'turza', 3),
(@PID, 'tonmay', '11521223', 'tonmay@example.com', 'tonmay', 'bissas', 4),
(@PID, 'rahul', '12asda3', 'rahul@gmail.com', 'mahfuz', 'rahul', 5),
(@PID, 'ruman', '12243@3', 'ruman@gmail.com', 'ruman', 'sarkar', 6),
(@PID, 'shejan', '12ww3afa', 'shejan@gmail.com', 'abu', 'sayeam', 7),
(@PID, 'dipu', '1fagahwh23', 'dipu@gmail.com', 'maqsud', 'jamil', 8),
(@PID, 'arif', '12awgbui3', 'arif@gmail.com', 'arif', 'hasan', 9),
(@PID, 'tahsin', '1uGSu23', 'tahsin@gmail.com', 'tahsin', 'hasan', 10),
(@PID, 'jane_smith', 'pasadqfs123', 'jane.smith@example.com', 'Jane', 'Smith', 11),
(@PID, 'william_miller', 'wilgqgl123', 'william.miller@example.com', 'William', 'Miller', 12),
(@PID, 'sophia_carter', 'sophiaqgq456', 'sophia.carter@example.com', 'Sophia', 'Carter', 13),
(@PID, 'emily', 'passaword1wqq23', 'emily@gmail.com', 'Emily', 'Wilson', 14),
(@PID, 'michael', 'paswswohjyrd456', 'michael@gmail.com', 'Michael', 'Brown', 15),
(@PID, 'sophie', 'passworddh789', 'sophie@gmail.com', 'Sophie', 'Taylor', 16),
(@PID, 'alexander', 'passwoaafsrd123', 'alexander@gmail.com', 'Alexander', 'Clark', 17),
(@PID, 'olivia', 'pasa215thsword456', 'olivia@gmail.com', 'Olivia', 'Martinez', 18),
(@PID, 'jacob', 'passwogsd1rd789', 'jacob@gmail.com', 'Jacob', 'Lee', 19),
(@PID, 'emma', 'passw1ty2hord123', 'emma@gmail.com', 'Emma', 'Garcia', 20),
(@PID, 'ava', 'passw1t1tord789', 'ava@gmail.com', 'Ava', 'Lopez', 21),
(@PID, 'ethan', 'pasajrgfdasword123', 'ethan@gmail.com', 'Ethan', 'Gonzalez', 22),
(@PID, 'james', 'pas@#$$sword789', 'james@gmail.com', 'James', 'Hernandez', 23),
(@PID, 'lucas', 'password123', 'lucas@gmail.com', 'Lucas', 'Garcia', 24),
(@PID, 'natalie', 'password123', 'natalie@gmail.com', 'Natalie', 'Portman', 25),
(@PID, 'isabella', 'password456', 'isabella@gmail.com', 'Isabella', 'Martinez', 26);


INSERT INTO Categories (CategoryName)
VALUES 
('Dog'),
('Cat'),
('Bird'),
('Fish'),
('Reptile'),
('Rabbit'),
('Hamster'),
('Horse'),
('Ferret'),
('Guinea Pig');

INSERT INTO Pets (AnimalName, CategoryID, Breed, Colour, Weight, AGE, Potty_trained, Dietary, Adoption_status, ownerID)
VALUES
('Max', 1, 'Golden Retriever', 'Golden', '30kg', '5', 'Yes', 'Chicken, Rice', 'Available', 1), 
('Bella', 1, 'Labrador', 'Black', '32kg', '3', 'Yes', 'Beef, Carrots', 'Adopted', 2), 
('Whiskers', 2, 'Persian', 'White', '4kg', '2', 'Yes', 'Fish, Chicken', 'Available', 3), 
('Mittens', 2, 'Maine Coon', 'Gray', '5kg', '4', 'Yes', 'Chicken, Tuna', 'Adopted', 4),  
('Tweety', 3, 'Canary', 'Yellow', '0.1kg', '1', 'Yes', 'Seeds', 'Available', 5), 
('Sky', 3, 'Parrot', 'Green', '0.3kg', '2', 'Yes', 'Seeds, Fruits', 'Adopted', 6),  
('Goldie', 4, 'Goldfish', 'Orange', '0.2kg', '1', 'No', 'Fish Flakes', 'Available', 7),  
('Guppy', 4, 'Guppy Fish', 'Blue', '0.05kg', '1', 'No', 'Fish Food', 'Adopted', 8),  
('Leo', 5, 'Iguana', 'Green', '4kg', '3', 'Yes', 'Insects, Vegetables', 'Available', 9), 
('Cleo', 5, 'Chameleon', 'Green', '0.2kg', '2', 'Yes', 'Insects, Vegetables', 'Adopted', 10),  
('Bunny', 6, 'Holland Lop', 'White', '2kg', '2', 'Yes', 'Carrots, Lettuce', 'Available', 11),  
('Peanut', 6, 'Mini Lop', 'Brown', '1.5kg', '1', 'Yes', 'Lettuce, Carrots', 'Adopted', 12), 
('Fuzz', 7, 'Syrian', 'Brown', '0.5kg', '1', 'Yes', 'Seeds, Fruits', 'Available', 13),  
('Nibbles', 7, 'Dwarf', 'White', '0.2kg', '1', 'Yes', 'Seeds, Veggies', 'Adopted', 14), 
('Spirit', 8, 'Arabian', 'Brown', '450kg', '7', 'No', 'Hay, Grass', 'Adopted', 15),  
('Thunder', 8, 'Arabian', 'Black', '500kg', '8', 'Yes', 'Hay, Oats', 'Available', 16),  
('Ziggy', 9, 'Macaw', 'Blue', '1.2kg', '3', 'Yes', 'Nuts, Fruits', 'Adopted', 17),  
('Fluffy', 9, 'Cockatoo', 'White', '0.8kg', '4', 'Yes', 'Seeds, Fruits', 'Available', 18),  
('Fury', 10, 'Tiger', 'Orange', '200kg', '5', 'No', 'Meat', 'Available', 19),  
('Simba', 10, 'Lion', 'Golden', '250kg', '6', 'No', 'Meat, Bones', 'Adopted', 20);  

INSERT INTO PetImages (PetID, imageURL)
VALUES
(1, 'https://example.com/images/max_dog.jpg'), 
(2, 'https://example.com/images/bella_labrador.jpg'), 
(3, 'https://example.com/images/whiskers_persian.jpg'), 
(4, 'https://example.com/images/mittens_mainecoon.jpg'), 
(5, 'https://example.com/images/tweety_canary.jpg'), 
(6, 'https://example.com/images/sky_parrot.jpg'), 
(7, 'https://example.com/images/goldie_goldfish.jpg'),  
(8, 'https://example.com/images/guppy_guppyfish.jpg'), 
(9, 'https://example.com/images/leo_iguana.jpg'),  
(10, 'https://example.com/images/cleo_chameleon.jpg'),  
(11, 'https://example.com/images/bunny_hollandlop.jpg'),  
(12, 'https://example.com/images/peanut_minilop.jpg'),  
(13, 'https://example.com/images/fuzz_syriamhamster.jpg'), 
(14, 'https://example.com/images/nibbles_dwarfc.jpg'), 
(15, 'https://example.com/images/spirit_arabianhorse.jpg'),  
(16, 'https://example.com/images/thunder_arabianhorse.jpg'),  
(17, 'https://example.com/images/ziggy_macaw.jpg'),  
(18, 'https://example.com/images/fluffy_cockatoo.jpg'),  
(19, 'https://example.com/images/fury_tiger.jpg'), 
(20, 'https://example.com/images/simba_lion.jpg');  

INSERT INTO Adoption (pID, adopterID, dateOfAdoption)
VALUES
(1, 2, '2024-03-10'),
(3, 4, '2024-03-15'),
(5, 6, '2024-04-01'),
(7, 8, '2024-04-07'),
(9, 10, '2024-05-05'),
(11, 12, '2024-05-20'),
(13, 14, '2024-06-10'),
(15, 16, '2024-06-15'),
(17, 18, '2024-07-01'),
(19, 20, '2024-07-10');


INSERT INTO Shelters (name, capacity, availablePets)
VALUES
('Dhaka Animal Rescue', '100', 10),
('Chittagong Pet Shelter', '50', 5),
('Sylhet Animal Care', '70', 8),
('Khulna Rescue Center', '40', 4),
('Rajshahi Pet Haven', '80', 12),
('Barisal Animal Shelter', '60', 6),
('Comilla Pet Protection', '30', 3),
('Mymensingh Animal Care', '90', 15),
('Jessore Pet Adoption Center', '120', 20),
('Rangpur Pet Shelter', '150', 11);

INSERT INTO UserLocation (uID, City, Country)
VALUES
(1, 'Dhaka', 'Bangladesh'),
(2, 'Chittagong', 'Bangladesh'),
(3, 'Sylhet', 'Bangladesh'),
(4, 'Khulna', 'Bangladesh'),
(5, 'Rajshahi', 'Bangladesh'),
(6, 'Barisal', 'Bangladesh'),
(7, 'Comilla', 'Bangladesh'),
(8, 'Mymensingh', 'Bangladesh'),
(9, 'Jessore', 'Bangladesh'),
(10, 'Rangpur', 'Bangladesh'),
(11, 'Narayanganj', 'Bangladesh'),
(12, 'Bogura', 'Bangladesh'),
(13, 'Feni', 'Bangladesh'),
(14, 'Tangail', 'Bangladesh'),
(15, 'Magura', 'Bangladesh'),
(16, 'Madaripur', 'Bangladesh'),
(17, 'Noakhali', 'Bangladesh'),
(18, 'Moulvibazar', 'Bangladesh'),
(19, 'Dinajpur', 'Bangladesh'),
(20, 'Kushtia', 'Bangladesh'),
(21, 'Patuakhali', 'Bangladesh'),
(22, 'Shariatpur', 'Bangladesh'),
(23, 'Khagrachari', 'Bangladesh'),
(24, 'Meherpur', 'Bangladesh'),
(25, 'Jessore', 'Bangladesh'),
(26, 'Rajbari', 'Bangladesh'),
(27, 'Satkhira', 'Bangladesh');

INSERT INTO ShelterLocation (uID, sID, City, Country)
VALUES
(2, 4, 'Khulna', 'Bangladesh'),
(4, 8, 'Mymensingh', 'Bangladesh'),
(6, 1, 'Dhaka', 'Bangladesh'),
(8, 5, 'Rajshahi', 'Bangladesh'),
(9, 7, 'Comilla', 'Bangladesh'),
(13, 9, 'Jessore', 'Bangladesh'),
(15, 2, 'Chittagong', 'Bangladesh'),
(17, 6, 'Barisal', 'Bangladesh'),
(18, 3, 'Sylhet', 'Bangladesh'),
(20, 10, 'Rangpur', 'Bangladesh'),
(21, 1, 'Dhaka', 'Bangladesh'),
(23, 4, 'Khulna', 'Bangladesh'),
(25, 8, 'Mymensingh', 'Bangladesh'),
(26, 5, 'Rajshahi', 'Bangladesh');

INSERT INTO UserRatings (uID, pID, Rating, Review)
VALUES
(1, 1, 4.5, 'Max is a great dog! Very friendly and playful.'),
(2, 3, 5.0, 'Whiskers is very active and healthy. Adopted him last month and he\'s been great!'),
(3, 5, 3.0, 'Tweety is cute but has some health issues. Needs regular vet visits.'),
(4, 7, 4.0, 'Goldy is sweet but very shy. Still getting used to new people.'),
(5, 9, 4.8, 'Leo is very energetic and loves to play fetch. Great companion!'),
(6, 2, 2.5, 'Bella is a bit aggressive and has trouble socializing with other pets.'),
(7, 4, 4.7, 'Mittens is very intelligent and quickly learned new tricks.'),
(8, 6, 5.0, 'Sky is the best! Extremely loving and calm, perfect family dog.'),
(9, 8, 3.8, 'Guppy is friendly but needs more training. Still very playful though!'),
(10, 10, 4.2, 'Cleo is fun to be around. Loves walks and playing in the park.'),
(11, 11, 4.9, 'Bunny is amazing! Very well-trained and friendly to everyone.'),
(12, 12, 3.5, 'Peanut is cute, but he is still adjusting to life at home.'),
(13, 13, 4.1, 'Fuzz is very playful and loves attention. Needs more socialization with other dogs.'),
(14, 14, 4.3, 'Nibbles is a great dog, but she tends to be a little anxious in new environments.');


INSERT INTO SearchCriteria (adopterID, CategoryID, criteriaType)
VALUES
(1, 1, 'Looking for a medium-sized dog that is potty trained'),
(2, 2, 'Looking for a cat that is hypoallergenic'),
(3, 1, 'Looking for a large dog with short fur'),
(4, 4, 'Looking for a fish under 6 months old'),
(5, 7, 'Looking for a hamster for adoption'),
(6, 8, 'Looking for a horse that is good looking'),
(7, 1, 'Looking for a dog with a calm temperament'),
(8, 3, 'Looking for a small bird for apartment living'),
(9, 6, 'Looking for a rabbit with good grooming habits'),
(10, 9, 'Looking for a ferret with a playful personality');

CREATE TABLE Booking(
BID INT AUTO_INCREMENT PRIMARY KEY,
UserID INT,
PID INT,
Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (UserID) REFERENCES Users(UID),
FOREIGN KEY (PID) REFERENCES Pets(PetID)
);
INSERT INTO Booking(UserID,PID)
SELECT 
1,
p.PetID
FROM Pets p
WHERE p.PetID = '5';
SELECT *
FROM Booking
WHERE UserID = 1;
SELECT *
FROM Booking
WHERE BID = 1;
ALTER TABLE UserRatings
ADD BID INT;
ALTER TABLE UserRatings
ADD FOREIGN KEY(BID) REFERENCES Booking(BID);

SELECT *
FROM Users u,UserLocation ul
WHERE City = 'Dhaka' and u.locationID = ul.LocID;

UPDATE Pets SET Adoption_status = 'Available'
WHERE PetID = '3';
UPDATE Pets SET Adoption_status = 'Unavailable'
WHERE PetID = '8';
DELETE FROM UserRatings
WHERE rating<3.0;
SELECT Review
FROM UserRatings
WHERE Rating>4;
SELECT *
FROM Users;