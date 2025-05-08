IF NOT EXISTS(SELECT * FROM sys.databases WHERE name = 'Wedstrijden')
BEGIN
CREATE DATABASE [Wedstrijden]
END

GO
USE [Wedstrijden]
GO

SET NOCOUNT ON;
GO

drop table if exists TeamTrainer;
drop table if exists Trainer;
drop table if exists SpelerPloeg;
drop table if exists Wedstrijd;
drop table if exists Ploeg;
drop table if exists Categorie;
drop table if exists Club;
drop table if exists Sport;
drop table if exists Speler;

GO

create table Speler (
	id INT IDENTITY(1,1) PRIMARY KEY,
	voornaam VARCHAR(50),
	naam VARCHAR(50),
	straat VARCHAR(50),
	huisnummer VARCHAR(50),
	gemeente VARCHAR(50),
	postcode VARCHAR(50),
	land VARCHAR(50),
	geboortedatum DATE,
	geslacht VARCHAR(50)
);

SET IDENTITY_INSERT Speler ON;
GO

insert into Speler (id, voornaam, naam, straat, huisnummer, gemeente, postcode, land, geboortedatum, geslacht) values
(1, 'Erik', 'Maes', 'Kerkstraat', '1', 'Antwerpen', '2000', 'België', '1990-05-15', 'Man'),
(2, 'Sophie', 'De Smet', 'Dorpsweg', '2', 'Antwerpen', '2000', 'België', '1985-08-21', 'Vrouw'),
(3, 'Jan', 'Peeters', 'Stationsstraat', '3', 'Brussel', '1000', 'België', '1978-03-10', 'Andere'),
(4, 'Annelies', 'Claes', 'Schoolstraat', '4', 'Brussel', '1000', 'België', '1995-11-28', 'Vrouw'),
(5, 'Luc', 'Vermeulen', 'Parklaan', '5', 'Gent', '9000', 'België', '1982-07-04', 'Man'),
(6, 'Karen', 'Willems', 'Bosstraat', '6', 'Gent', '9000', 'België', '1993-02-18', 'Vrouw'),
(7, 'Tom', 'Jacobs', 'Kerkplein', '7', 'Leuven', '3000', 'België', '1976-09-30', 'Man'),
(8, 'Inge', 'Martens', 'Marktstraat', '8', 'Leuven', '3000', 'België', '1988-12-25', 'Vrouw'),
(9, 'Jeroen', 'Verbeke', 'Grote Steenweg', '9', 'Mechelen', '2800', 'België', '1980-04-14', 'Man'),
(10, 'Sofie', 'Vandenberghe', 'Kanaalstraat', '10', 'Mechelen', '2800', 'België', '1991-08-08', 'Vrouw'),
(11, 'Kurt', 'Desmet', 'Havenlaan', '11', 'Brugge', '8000', 'België', '1983-06-02', 'Man'),
(12, 'Liesbeth', 'Dirkx', 'Kasteelstraat', '12', 'Brugge', '8000', 'België', '1997-01-20', 'Vrouw'),
(13, 'Kris', 'Van Dyck', 'Zuidstraat', '13', 'Aalst', '9300', 'België', '1979-10-11', 'Man'),
(14, 'Nathalie', 'Lambrechts', 'Steenweg', '14', 'Aalst', '9300', 'België', '1994-09-05', 'Vrouw'),
(15, 'Bart', 'Vanderheyden', 'Ooststraat', '15', 'Hasselt', '3500', 'België', '1986-07-17', 'Man'),
(16, 'Ellen', 'Cools', 'Noordlaan', '16', 'Hasselt', '3500', 'België', '1981-04-30', 'Andere'),
(17, 'Peter', 'Wouters', 'Weststraat', '17', 'Kortrijk', '8500', 'België', '1990-02-14', 'Man'),
(18, 'Mieke', 'Verschueren', 'Oostendestraat', '18', 'Kortrijk', '8500', 'België', '1977-11-08', 'Vrouw'),
(19, 'Wim', 'Verheyen', 'Zuidlaan', '19', 'Genk', '3600', 'België', '1992-08-23', 'Man'),
(20, 'Caroline', 'Devos', 'Noordstraat', '20', 'Genk', '3600', 'België', '1984-05-27', 'Vrouw'),
(21, 'Stijn', 'Janssens', 'Zuidlaan', '21', 'Sint-Niklaas', '9100', 'België', '1996-03-13', 'Man'),
(22, 'An', 'De Cock', 'Dorpsstraat', '22', 'Sint-Niklaas', '9100', 'België', '1978-09-02', 'Vrouw'),
(23, 'Bart', 'Van Hoof', 'Kerkweg', '23', 'Oostende', '8400', 'België', '1993-12-18', 'Man'),
(24, 'Ingrid', 'Vandenbossche', 'Noordlaan', '24', 'Oostende', '8400', 'België', '1980-07-24', 'Vrouw'),
(25, 'Wouter', 'Maertens', 'Kerkstraat', '25', 'Genk', '3600', 'België', '1989-11-05', 'Man'),
(26, 'Elke', 'De Bruyne', 'Stationsplein', '26', 'Genk', '3600', 'België', '1982-10-17', 'Vrouw'),
(27, 'Koen', 'Vermeersch', 'Dorpsstraat', '27', 'Roeselare', '8800', 'België', '1995-06-20', 'Man'),
(28, 'Nele', 'Verstraeten', 'Marktplein', '28', 'Roeselare', '8800', 'België', '1976-03-30', 'Vrouw'),
(29, 'Bart', 'Vanhove', 'Kerkplein', '29', 'Mechelen', '2800', 'België', '1991-01-08', 'Man'),
(30, 'Lies', 'Janssen', 'Stationsstraat', '30', 'Mechelen', '2800', 'België', '1984-07-15', 'Vrouw'),
(31, 'Pieter', 'Dewitte', 'Marktstraat', '31', 'Brugge', '8000', 'België', '1997-04-11', 'Andere'),
(32, 'Sara', 'Van Nieuwenhove', 'Dorpsplein', '32', 'Brugge', '8000', 'België', '1979-03-22', 'Vrouw'),
(33, 'Mohamed', 'Abdullahi', 'Rue de la Gare', '33', 'Brussel', '1000', 'België', '1992-09-09', 'Man'),
(34, 'Anne', 'Dupont', 'Avenue des Roses', '34', 'Brussel', '1000', 'België', '1987-12-12', 'Vrouw'),
(35, 'Jean-Pierre', 'Leclercq', 'Rue de la Paix', '35', 'Luik', '4000', 'België', '1980-04-25', 'Man'),
(36, 'Marie', 'Lambert', 'Avenue Louise', '36', 'Luik', '4000', 'België', '1995-03-17', 'Vrouw'),
(37, 'Ahmed', 'El Mansour', 'Rue de la Liberté', '37', 'Charleroi', '6000', 'België', '1983-10-08', 'Man'),
(38, 'Agnieszka', 'Nowak', 'Rue du Commerce', '38', 'Charleroi', '6000', 'België', '1989-06-30', 'Vrouw'),
(39, 'Jens', 'Andersen', 'Rue Royale', '39', 'Namen', '5000', 'België', '1976-01-21', 'Man'),
(40, 'Sofia', 'Gonzalez', 'Calle de la Playa', '40', 'Namen', '5000', 'België', '1990-08-14', 'Vrouw'),
(50, 'Emma', 'Janssens', 'Kerkstraat', '1', 'Antwerpen', '2000', 'België', '2007-03-15', 'Vrouw'),
(51, 'Lucas', 'Maes', 'Dorpstraat', '2', 'Brugge', '8000', 'België', '2006-05-22', 'Man'),
(52, 'Lotte', 'Jacobs', 'Stationsstraat', '3', 'Gent', '9000', 'België', '2008-09-10', 'Vrouw'),
(53, 'Seppe', 'De Smet', 'Kerkplein', '4', 'Brussel', '1000', 'België', '2005-11-03', 'Man'),
(54, 'Fien', 'Claes', 'Steenweg', '5', 'Leuven', '3000', 'België', '2007-07-18', 'Vrouw'),
(55, 'Matteo', 'Van Damme', 'Bosstraat', '6', 'Mechelen', '2800', 'België', '2006-02-28', 'Man'),
(56, 'Charlotte', 'Willems', 'Kerkweg', '7', 'Kortrijk', '8500', 'België', '2005-12-09', 'Vrouw'),
(57, 'Jules', 'Lambert', 'Schoolstraat', '8', 'Genk', '3600', 'België', '2008-04-27', 'Man'),
(58, 'Eline', 'Martens', 'Havenlaan', '9', 'Oostende', '8400', 'België', '2007-01-14', 'Vrouw'),
(59, 'Thijs', 'Hendrickx', 'Dijkstraat', '10', 'Hasselt', '3500', 'België', '2006-08-30', 'Man'),
(60, 'Eva', 'Wouters', 'Kanaalstraat', '11', 'Sint-Niklaas', '9100', 'België', '2005-10-07', 'Vrouw'),
(61, 'Tibo', 'Verstraeten', 'Lindenlaan', '12', 'Brugge', '8000', 'België', '2008-06-19', 'Man'),
(62, 'Amber', 'De Vos', 'Marktplein', '13', 'Aalst', '9300', 'België', '2007-09-25', 'Vrouw'),
(63, 'Brent', 'Vandenberghe', 'Kerkplein', '14', 'Gent', '9000', 'België', '2006-03-11', 'Man'),
(64, 'Nina', 'Cools', 'Stationsplein', '15', 'Brussel', '1000', 'België', '2005-05-28', 'Vrouw'),
(65, 'Robbe', 'Lauwers', 'Steenweg', '16', 'Leuven', '3000', 'België', '2008-12-04', 'Man'),
(66, 'Eline', 'Vandamme', 'Bosstraat', '17', 'Mechelen', '2800', 'België', '2007-02-21', 'Vrouw'),
(67, 'Maxime', 'Dewitte', 'Kerkweg', '18', 'Kortrijk', '8500', 'België', '2006-11-17', 'Man'),
(68, 'Lisa', 'Lemmens', 'Schoolstraat', '19', 'Genk', '3600', 'België', '2005-07-23', 'Vrouw'),
(69, 'Noah', 'Vermeulen', 'Havenlaan', '20', 'Oostende', '8400', 'België', '2008-10-10', 'Man'),
(70, 'Laura', 'Hermans', 'Dijkstraat', '21', 'Hasselt', '3500', 'België', '2007-04-16', 'Vrouw'),
(71, 'Victor', 'De Pauw', 'Kanaalstraat', '22', 'Sint-Niklaas', '9100', 'België', '2006-01-03', 'Man'),
(72, 'Anouk', 'Willems', 'Lindenlaan', '23', 'Brugge', '8000', 'België', '2005-08-29', 'Vrouw'),
(73, 'Tomas', 'Martens', 'Marktplein', '24', 'Aalst', '9300', 'België', '2008-11-14', 'Man'),
(74, 'Emma', 'Vandeweghe', 'Kerkplein', '25', 'Gent', '9000', 'België', '2007-06-12', 'Vrouw'),
(75, 'Simon', 'Vandecasteele', 'Stationsplein', '26', 'Brussel', '1000', 'België', '2006-09-20', 'Man'),
(76, 'Eva', 'Vermeersch', 'Steenweg', '27', 'Leuven', '3000', 'België', '2005-02-06', 'Vrouw'),
(77, 'Kobe', 'Claes', 'Bosstraat', '28', 'Mechelen', '2800', 'België', '2008-07-01', 'Man'),
(78, 'Julie', 'Peeters', 'Kerkweg', '29', 'Kortrijk', '8500', 'België', '2007-10-26', 'Vrouw'),
(79, 'Matthias', 'De Cock', 'Schoolstraat', '30', 'Genk', '3600', 'België', '2006-12-22', 'Man'),
(80, 'Femke', 'Jacobs', 'Havenlaan', '31', 'Oostende', '8400', 'België', '2005-04-09', 'Vrouw'),
(81, 'Bram', 'Hendrickx', 'Dijkstraat', '32', 'Hasselt', '3500', 'België', '2008-09-04', 'Man'),
(82, 'Lise', 'Wouters', 'Kanaalstraat', '33', 'Sint-Niklaas', '9100', 'België', '2007-07-31', 'Vrouw'),
(83, 'Arne', 'Verheyen', 'Lindenlaan', '34', 'Brugge', '8000', 'België', '2006-02-16', 'Man'),
(84, 'Luna', 'Hermans', 'Marktplein', '35', 'Aalst', '9300', 'België', '2005-12-13', 'Vrouw'),
(85, 'Seppe', 'Martens', 'Kerkplein', '36', 'Gent', '9000', 'België', '2008-05-01', 'Man'),
(86, 'Lotte', 'Van de Velde', 'Stationsplein', '37', 'Brussel', '1000', 'België', '2007-08-26', 'Vrouw'),
(87, 'Maarten', 'Lauwers', 'Steenweg', '38', 'Leuven', '3000', 'België', '2006-11-21', 'Man'),
(88, 'Emma', 'Vandenberghe', 'Bosstraat', '39', 'Mechelen', '2800', 'België', '2005-05-17', 'Vrouw'),
(89, 'Wout', 'Dewitte', 'Kerkweg', '40', 'Kortrijk', '8500', 'België', '2008-02-12', 'Man'),
(90, 'Lara', 'Lemmens', 'Schoolstraat', '41', 'Genk', '3600', 'België', '2007-10-09', 'Vrouw'),
(91, 'Lars', 'Vermeulen', 'Havenlaan', '42', 'Oostende', '8400', 'België', '2006-03-06', 'Man'),
(92, 'Amelie', 'Hermans', 'Dijkstraat', '43', 'Hasselt', '3500', 'België', '2005-01-29', 'Vrouw'),
(93, 'Milan', 'De Pauw', 'Kanaalstraat', '44', 'Sint-Niklaas', '9100', 'België', '2008-06-24', 'Man'),
(94, 'Jana', 'Willems', 'Lindenlaan', '45', 'Brugge', '8000', 'België', '2007-09-20', 'Vrouw'),
(95, 'Ruben', 'Martens', 'Marktplein', '46', 'Aalst', '9300', 'België', '2006-12-17', 'Man'),
(96, 'Floor', 'Vandeweghe', 'Kerkplein', '47', 'Gent', '9000', 'België', '2005-08-14', 'Vrouw'),
(97, 'Jens', 'Vandecasteele', 'Stationsplein', '48', 'Brussel', '1000', 'België', '2008-11-09', 'Man'),
(98, 'Lotte', 'Vermeersch', 'Steenweg', '49', 'Leuven', '3000', 'België', '2007-04-04', 'Vrouw'),
(99, 'Tuur', 'Claes', 'Bosstraat', '50', 'Mechelen', '2800', 'België', '2006-01-27', 'Man'),
(100, 'Lisa', 'Peeters', 'Kerkweg', '51', 'Kortrijk', '8500', 'België', '2005-10-22', 'Vrouw'),
(101, 'Liam', 'Johnson', 'Hoofdstraat', '123', 'Brussel', '1000', 'België', '2008-02-15', 'Man'),
(102, 'Emma', 'Williams', 'Eikenlaan', '456', 'Antwerpen', '2000', 'België', '2008-04-23', 'Vrouw'),
(103, 'Noah', 'Brown', 'Elmweg', '1', 'Gent', '9000', 'België', '2008-06-11', 'Man'),
(104, 'Olivia', 'Jones', 'Cederlaan', '45', 'Brugge', '8000', 'België', '2008-08-07', 'Vrouw'),
(105, 'William', 'Davis', 'Dennenstraat', '20', 'Leuven', '3000', 'België', '2008-10-30', 'Man'),
(106, 'Ava', 'Garcia', 'Esdoornweg', '17', 'Mechelen', '2800', 'België', '2009-01-02', 'Vrouw'),
(107, 'James', 'Rodriguez', 'Platanendreef', '19', 'Luik', '4000', 'België', '2009-03-18', 'Man'),
(108, 'Lotte', 'Vermeulen', 'Eikenlaan', '123', 'Gent', '9000', 'België', '2008-07-14', 'Vrouw'),
(109, 'Senne', 'Peeters', 'Acacialaan', '125', 'Antwerpen', '2000', 'België', '2008-09-30', 'Man'),
(110, 'Eline', 'Janssens', 'Berkendreef', '127', 'Leuven', '3000', 'België', '2008-12-15', 'Vrouw'),
(111, 'Seppe', 'Van Damme', 'Lindeweg', '129', 'Mechelen', '2800', 'België', '2009-02-28', 'Man'),
(112, 'Jolien', 'Maes', 'Kastanjelaan', '131', 'Brugge', '8000', 'België', '2009-05-10', 'Vrouw'),
(113, 'Robbe', 'Jacobs', 'Beukenstraat', '133', 'Kortrijk', '8500', 'België', '2009-08-23', 'Man'),
(114, 'Fien', 'Willems', 'Dennenweg', '135', 'Oostende', '8400', 'België', '2009-11-15', 'Vrouw'),
(115, 'Simon', 'Claes', 'Esdoornlaan', '137', 'Genk', '3600', 'België', '2010-03-01', 'Man'),
(116, 'Amber', 'Wouters', 'Vlierweg', '139', 'Hasselt', '3500', 'België', '2010-06-14', 'Vrouw'),
(117, 'Jens', 'Goossens', 'Wilgenlaan', '141', 'Turnhout', '2300', 'België', '2010-09-27', 'Man'),
(118, 'Laura', 'Martens', 'Dennenlaan', '143', 'Lokeren', '9160', 'België', '2010-12-10', 'Vrouw'),
(119, 'Arne', 'Hendrickx', 'Bosstraat', '145', 'Dendermonde', '9200', 'België', '2011-02-23', 'Man'),
(120, 'Anouk', 'Verhaeghe', 'Beekstraat', '147', 'Sint-Niklaas', '9100', 'België', '2011-06-08', 'Vrouw'),
(121, 'Tibo', 'Verhoeven', 'Kastanjelaan', '149', 'Deinze', '9800', 'België', '2011-09-21', 'Man'),
(122, 'Femke', 'Declercq', 'Populierenweg', '151', 'Geraardsbergen', '9500', 'België', '2011-12-04', 'Vrouw'),
(123, 'Matthias', 'Lemmens', 'Lindenstraat', '153', 'Ronse', '9600', 'België', '2012-03-18', 'Man'),
(124, 'Noor', 'Cools', 'Esdoornweg', '155', 'Aalst', '9300', 'België', '2012-06-01', 'Vrouw'),
(125, 'Brent', 'Desmet', 'Berkendreef', '157', 'Zottegem', '9620', 'België', '2012-09-14', 'Man'),
(126, 'Lara', 'Smet', 'Kastanjelaan', '159', 'Oudenaarde', '9700', 'België', '2012-12-27', 'Vrouw'),
(127, 'Ruben', 'Vandamme', 'Beukenweg', '161', 'Ninove', '9400', 'België', '2013-04-11', 'Man'),
(128, 'Silke', 'De Smedt', 'Dennenlaan', '163', 'Gent', '9000', 'België', '2013-07-25', 'Vrouw'),
(129, 'Thomas', 'Vermeersch', 'Eikenstraat', '165', 'De Pinte', '9840', 'België', '2013-11-07', 'Man'),
(130, 'Emma', 'Maertens', 'Acacialaan', '167', 'Merelbeke', '9820', 'België', '2014-02-20', 'Vrouw'),
(131, 'Kobe', 'Verschueren', 'Beeklaan', '169', 'Zwijnaarde', '9052', 'België', '2010-06-05', 'Man'),
(132, 'Luna', 'Vandenberghe', 'Wilgenweg', '171', 'Evergem', '9940', 'België', '2010-09-18', 'Vrouw'),
(133, 'Mathis', 'Maes', 'Lindenlaan', '173', 'Destelbergen', '9070', 'België', '2010-12-31', 'Man'),
(134, 'Marie', 'Coppens', 'Populierenlaan', '175', 'Wachtebeke', '9185', 'België', '2010-04-15', 'Vrouw'),
(135, 'Michiel', 'Willems', 'Esdoornlaan', '177', 'Lochristi', '9080', 'België', '2010-07-29', 'Man'),
(136, 'Lisa', 'Vermeiren', 'Eikenweg', '179', 'Zelzate', '9060', 'België', '2010-11-11', 'Vrouw'),
(137, 'Wout', 'Van Dyck', 'Acaciaweg', '181', 'Assenede', '9960', 'België', '2010-02-24', 'Man'),
(138, 'Flore', 'Bogaert', 'Beukenlaan', '183', 'Kaprijke', '9970', 'België', '2010-06-08', 'Vrouw'),
(139, 'Daan', 'Vandenberghe', 'Dennenweg', '185', 'Maldegem', '9990', 'België', '2010-09-21', 'Man'),
(140, 'Eva', 'Vandamme', 'Kastanjeweg', '187', 'Eeklo', '9900', 'België', '2010-12-04', 'Vrouw'),
(141, 'Bram', 'Van de Velde', 'Beukweg', '189', 'Aalter', '9880', 'België', '2010-03-19', 'Man'),
(142, 'Lore', 'Jacobs', 'Wilgenstraat', '191', 'Nevele', '9850', 'België', '2010-06-01', 'Vrouw'),
(143, 'Ruben', 'De Meyer', 'Lindenweg', '193', 'Deinze', '9800', 'België', '2010-09-14', 'Man'),
(144, 'Nina', 'Martens', 'Populierenstraat', '195', 'Nazareth', '9810', 'België', '2010-12-27', 'Vrouw'),
(145, 'Thibault', 'Goossens', 'Esdoornstraat', '197', 'Zulte', '9870', 'België', '2010-04-11', 'Man'),
(146, 'Emma', 'Vandenberghe', 'Eikenlaan', '199', 'Waregem', '8790', 'België', '2010-07-25', 'Vrouw'),
(147, 'Finn', 'Coppens', 'Acacialaan', '201', 'Wielsbeke', '8710', 'België', '2010-11-07', 'Man'),
(148, 'Luna', 'Vermeulen', 'Beukenweg', '203', 'Oostrozebeke', '8780', 'België', '2010-02-20', 'Vrouw'),
(149, 'Milan', 'Willems', 'Dennenlaan', '205', 'Ingelmunster', '8770', 'België', '2010-06-05', 'Man'),
(150, 'Louise', 'Jacobs', 'Kastanjelaan', '207', 'Lendelede', '8860', 'België', '2010-09-18', 'Vrouw'),
(151, 'Noah', 'Desmet', 'Wilgenweg', '209', 'Kuurne', '8520', 'België', '2010-12-31', 'Man'),
(152, 'Emma', 'Maes', 'Esdoornstraat', '211', 'Harelbeke', '8530', 'België', '2010-04-15', 'Vrouw'),
(153, 'Lars', 'Cools', 'Beukenlaan', '213', 'Anzegem', '8570', 'België', '2010-07-29', 'Man'),
(154, 'Amelie', 'Martens', 'Lindenlaan', '215', 'Zwevegem', '8550', 'België', '2010-11-11', 'Vrouw'),
(155, 'Wout', 'Vermeersch', 'Populierenweg', '217', 'Spiere-Helkijn', '8587', 'België', '2010-02-24', 'Man'),
(156, 'Lotte', 'Wouters', 'Eikenweg', '219', 'Kortrijk', '8500', 'België', '2010-06-08', 'Vrouw'),
(157, 'Sem', 'Verhaeghe', 'Acaciaweg', '221', 'Menen', '8930', 'België', '2010-09-21', 'Man'),
(158, 'Elise', 'Verschueren', 'Beeklaan', '223', 'Wevelgem', '8560', 'België', '2010-12-04', 'Vrouw'),
(159, 'Siebe', 'Vandamme', 'Wilgenweg', '225', 'Wervik', '8940', 'België', '2010-03-19', 'Man'),
(160, 'Louise', 'Maes', 'Dennenlaan', '227', 'Ieper', '8900', 'België', '2010-07-04', 'Vrouw'),
(161, 'Ferre', 'Declercq', 'Kastanjelaan', '229', 'Poperinge', '8970', '2010', '2010-10-17', 'Man'),
(162, 'Lotte', 'Lemmens', 'Esdoornweg', '231', 'Veurne', '8630', 'België', '2010-01-30', 'Vrouw'),
(163, 'Jasper', 'Van Dyck', 'Beuklaan', '233', 'Diksmuide', '8600', 'België', '2010-05-16', 'Man'),
(164, 'Amelie', 'Bogaert', 'Lindenstraat', '235', 'Nieuwpoort', '8620', 'België', '2010-08-29', 'Vrouw'),
(165, 'Stijn', 'Vermeiren', 'Populierenlaan', '237', 'Oudenburg', '8460', 'België', '2010-12-12', 'Man'),
(166, 'Fien', 'Van de Velde', 'Esdoornstraat', '239', 'Gistel', '8470', 'België', '2010-03-26', 'Vrouw'),
(167, 'Tibo', 'Jacobs', 'Eikenlaan', '241', 'Jabbeke', '8490', 'België', '2010-07-08', 'Man'),
(168, 'Emma', 'De Meyer', 'Acacialaan', '243', 'Zedelgem', '8210', 'België', '2010-10-21', 'Vrouw'),
(169, 'Lars', 'Vandenberghe', 'Beukenweg', '245', 'Torhout', '8820', 'België', '2010-02-03', 'Man'),
(170, 'Lotte', 'Vermeulen', 'Dennenlaan', '247', 'Hooglede', '8830', 'België', '2010-05-18', 'Vrouw'),
(171, 'Jules', 'Willems', 'Kastanjelaan', '249', 'Izegem', '8870', 'België', '2010-08-31', 'Man'),
(172, 'Fien', 'Vermeulen', 'Eikenlaan', '123', 'Gent', '9000', 'België', '2008-07-14', 'Vrouw'),
(173, 'Robbe', 'Peeters', 'Acacialaan', '125', 'Antwerpen', '2000', 'België', '2008-09-30', 'Man'),
(174, 'Lotte', 'Janssens', 'Berkendreef', '127', 'Leuven', '3000', 'België', '2008-12-15', 'Vrouw'),
(175, 'Senne', 'Van Damme', 'Lindeweg', '129', 'Mechelen', '2800', 'België', '2009-02-28', 'Man'),
(176, 'Eline', 'Maes', 'Kastanjelaan', '131', 'Brugge', '8000', 'België', '2009-05-10', 'Vrouw'),
(177, 'Seppe', 'Jacobs', 'Beukenstraat', '133', 'Kortrijk', '8500', 'België', '2009-08-23', 'Man'),
(178, 'Jolien', 'Willems', 'Dennenweg', '135', 'Oostende', '8400', 'België', '2009-11-05', 'Vrouw'),
(179, 'Milan', 'Declercq', 'Hazelaarlaan', '137', 'Genk', '3600', 'België', '2010-02-18', 'Man'),
(180, 'Amber', 'Vandenberghe', 'Populierenstraat', '139', 'Sint-Niklaas', '9100', 'België', '2010-05-03', 'Vrouw'),
(181, 'Mathis', 'Lauwers', 'Lijsterweg', '141', 'Hasselt', '3500', 'België', '2010-08-16', 'Man'),
(182, 'Emma', 'Goossens', 'Sparrenlaan', '143', 'Turnhout', '2300', 'België', '2010-11-29', 'Vrouw'),
(183, 'Tibo', 'Dumont', 'Kastanjeweg', '145', 'Dendermonde', '9200', 'België', '2011-03-14', 'Man'),
(184, 'Noor', 'Claes', 'Berkenlaan', '147', 'Geel', '2440', 'België', '2011-06-27', 'Vrouw'),
(185, 'Vince', 'Verstraeten', 'Lindestraat', '149', 'Waregem', '8790', 'België', '2011-10-10', 'Man'),
(186, 'Laura', 'Wouters', 'Kerselaarweg', '151', 'Mol', '2400', 'België', '2012-01-23', 'Vrouw'),
(187, 'Xander', 'Dierckx', 'Esdoornlaan', '153', 'Roeselare', '8800', 'België', '2012-05-07', 'Man'),
(188, 'Louise', 'Desmet', 'Eikenweg', '155', 'Lokeren', '9160', 'België', '2012-08-20', 'Vrouw'),
(189, 'Lucas', 'Verhaegen', 'Bosstraat', '157', 'Deinze', '9800', 'België', '2012-12-02', 'Man'),
(190, 'Amélie', 'Coppens', 'Populierendreef', '159', 'Ieper', '8900', 'België', '2013-03-17', 'Vrouw'),
(191, 'Maxim', 'Van den Bossche', 'Kastanjeweg', '161', 'Aalst', '9300', 'België', '2013-06-30', 'Man'),
(192, 'Eva', 'Hermans', 'Berkenstraat', '163', 'Tienen', '3300', 'België', '2013-10-13', 'Vrouw'),
(193, 'Jasper', 'Vanderheyden', 'Lijsterlaan', '165', 'Herentals', '2200', 'België', '2014-01-26', 'Man'),
(194, 'Lore', 'Segers', 'Sparrendreef', '167', 'Peer', '3990', 'België', '2014-05-11', 'Vrouw'),
(195, 'Thomas', 'Vandevenne', 'Hazelarenweg', '169', 'Grimbergen', '1850', 'België', '2014-08-24', 'Man'),
(196, 'Fleur', 'Bogaerts', 'Populierendreef', '171', 'Boom', '2850', 'België', '2014-12-07', 'Vrouw'),
(197, 'Wout', 'Vandewalle', 'Kastanjelaan', '173', 'Lommel', '3920', 'België', '2015-03-22', 'Man'),
(198, 'Lotte', 'Hendrickx', 'Berkenweg', '175', 'Overijse', '3090', 'België', '2015-07-04', 'Vrouw'),
(199, 'Kobe', 'Verschueren', 'Lindenlaan', '177', 'Hoogstraten', '2320', 'België', '2015-10-17', 'Man'),
(200, 'Luna', 'Willems', 'Esdoornlaan', '179', 'Eeklo', '9900', 'België', '2010-02-01', 'Vrouw');

SET IDENTITY_INSERT Speler OFF
GO

create table Club (
	id INT IDENTITY(1,1) PRIMARY KEY,
	naam VARCHAR(50),
);

SET IDENTITY_INSERT Club ON;
GO

insert into Club (id, naam) values
(1, 'Club Brugge KV'),
(2, 'RSC Anderlecht'),
(3, 'Standard Luik'),
(4, 'KRC Genk'),
(5, 'Antwerp FC'),
(6, 'Royal Antwerp FC'),
(7, 'Brussels Kangaroos'),
(8, 'Royal Racing Club de Bruxelles'),
(9, 'Royal Leopold Club'),
(10, 'Royal Léopold Uccle FC'),
(11, 'KAA Gent'),
(12, 'Royal Excel Mouscron'),
(13, 'KV Oostende'),
(14, 'KV Mechelen'),
(15, 'Cercle Brugge KSV'),
(16, 'Sporting Charleroi'),
(17, 'KV Kortrijk'),
(18, 'Waasland-Beveren'),
(19, 'Union Saint-Gilloise'),
(20, 'KVC Westerlo'),
(21, 'KFCO Beerschot Wilrijk'),
(22, 'KSV Roeselare'),
(23, 'RFC Seraing'),
(24, 'OH Leuven'),
(25, 'Lommel SK'),
(26, 'KSK Beveren'),
(27, 'KVRS Waasland - SK Beveren'),
(28, 'Patro Eisden Maasmechelen'),
(29, 'KVK Tienen'),
(30, 'ROC de Charleroi-Marchienne');

SET IDENTITY_INSERT Club OFF;
GO

create table Sport (
	id INT IDENTITY(1,1) PRIMARY KEY,
	naam VARCHAR(50),
);

SET IDENTITY_INSERT Sport ON;
GO

insert into Sport (id, naam) values
(1, 'Voetbal'),
(2, 'Basketbal'),
(3, 'Tennis'),
(4, 'Golf'),
(5, 'Rugby'),
(6, 'Hockey'),
(7, 'Badminton'),
(8, 'Atletiek'),
(9, 'Zwemmen'),
(10, 'Wielrennen'),
(11, 'Volleybal'),
(12, 'Handbal'),
(13, 'Judo'),
(14, 'Karate'),
(15, 'Boksen'),
(16, 'Schaatsen'),
(17, 'Turnen'),
(18, 'Worstelen'),
(19, 'Surfen'),
(20, 'Zeilen'),
(21, 'Klimmen'),
(22, 'Gewichtheffen'),
(23, 'Boogschieten'),
(24, 'Squash'),
(25, 'Skateboarden'),
(26, 'Taekwondo'),
(27, 'Bergbeklimmen'),
(28, 'Honkbal'),
(29, 'Softbal'),
(30, 'Gymnastiek'),
(31, 'Padel'),
(32, 'Skiën'),
(33, 'Snowboarden'),
(34, 'Biatlon'),
(35, 'Triatlon'),
(36, 'Duiken'),
(37, 'Kanoën'),
(38, 'Surfing'),
(39, 'Roeien'),
(40, 'Handboogschieten');


SET IDENTITY_INSERT Sport OFF;
GO

create table Categorie (
	id INT IDENTITY(1,1) PRIMARY KEY,
	naam VARCHAR(50),
	minleeftijd INT,
	maxleeftijd INT,
	categorietype VARCHAR(50),
);

SET IDENTITY_INSERT Categorie ON;
GO

insert into Categorie (id, naam, minleeftijd, maxleeftijd, categorietype) values
(1, 'Jeugdvoetbal U6', 4, 5, 'Gemengd'),
(2, 'Jeugdvoetbal U8', 6, 7, 'Gemengd'),
(3, 'Jeugdvoetbal U10', 8, 9, 'Gemengd'),
(4, 'Jeugdvoetbal U12', 10, 11, 'Gemengd'),
(5, 'Jeugdvoetbal U14', 12, 13, 'Gemengd'),
(6, 'Jeugdvoetbal U16', 14, 15, 'Gemengd'),
(7, 'Jeugdvoetbal U18', 16, 17, 'Gemengd'),
(8, 'Jeugdvoetbal U21', 18, 20, 'Gemengd'),
(9, 'Damesvoetbal U15', 13, 14, 'Vrouw'),
(10, 'Damesvoetbal U18', 15, 17, 'Vrouw'),
(11, 'Damesvoetbal', 18, 35, 'Vrouw'),
(12, 'Herenvoetbal U21', 18, 20, 'Man'),
(13, 'Herenvoetbal', 18, 40, 'Man'),
(14, 'Minibasketbal U8', 6, 7, 'Gemengd'),
(15, 'Minibasketbal U10', 8, 9, 'Gemengd'),
(16, 'Minibasketbal U12', 10, 11, 'Gemengd'),
(17, 'Jeugdbasketbal U14', 12, 13, 'Gemengd'),
(18, 'Jeugdbasketbal U16', 14, 15, 'Gemengd'),
(19, 'Jeugdbasketbal U18', 16, 17, 'Gemengd'),
(20, 'Volwassenenbasketbal', 18, 40, 'Gemengd'),
(21, 'Jeugdtennis U8', 6, 7, 'Gemengd'),
(22, 'Jeugdtennis U10', 8, 9, 'Gemengd'),
(23, 'Jeugdtennis U12', 10, 11, 'Gemengd'),
(24, 'Jeugdtennis U14', 12, 13, 'Gemengd'),
(25, 'Jeugdtennis U16', 14, 15, 'Gemengd'),
(26, 'Jeugdtennis U18', 16, 17, 'Gemengd'),
(27, 'Jeugdtennis U21', 18, 20, 'Gemengd'),
(28, 'Damestennis U16', 14, 15, 'Vrouw'),
(29, 'Damestennis U18', 16, 17, 'Vrouw'),
(30, 'Damestennis', 18, 35, 'Vrouw'),
(31, 'Herentennis U21', 18, 20, 'Man'),
(32, 'Herentennis', 18, 40, 'Man'),
(33, 'Jeugdhockey U8', 6, 7, 'Gemengd'),
(34, 'Jeugdhockey U10', 8, 9, 'Gemengd'),
(35, 'Jeugdhockey U12', 10, 11, 'Gemengd'),
(36, 'Jeugdhockey U14', 12, 13, 'Gemengd'),
(37, 'Jeugdhockey U16', 14, 15, 'Gemengd'),
(38, 'Jeugdhockey U18', 16, 17, 'Gemengd'),
(39, 'Dameshockey U16', 14, 15, 'Vrouw'),
(40, 'Dameshockey U18', 16, 17, 'Vrouw'),
(41, 'Dameshockey', 18, 35, 'Vrouw'),
(42, 'Herenhockey U21', 18, 20, 'Man'),
(43, 'Herenhockey', 18, 40, 'Man'),
(44, 'Jeugdvolleybal U12', 10, 11, 'Gemengd'),
(45, 'Jeugdvolleybal U14', 12, 13, 'Gemengd'),
(46, 'Jeugdvolleybal U16', 14, 15, 'Gemengd'),
(47, 'Jeugdvolleybal U18', 16, 17, 'Gemengd'),
(48, 'Damesvolleybal U18', 16, 17, 'Vrouw'),
(49, 'Damesvolleybal', 18, 35, 'Vrouw'),
(50, 'Herenvolleybal U21', 18, 20, 'Man'),
(51, 'Herenvolleybal', 18, 40, 'Man');


SET IDENTITY_INSERT Categorie OFF
GO

create table Ploeg (
	id INT IDENTITY(1,1) PRIMARY KEY,
	naam VARCHAR(50),
	categorieid INT,
	clubid INT,
	sportid INT,
	CONSTRAINT FK_PloegCategorie FOREIGN KEY (categorieid) REFERENCES Categorie(id),
	CONSTRAINT FK_PloegClub FOREIGN KEY (clubid) REFERENCES Club(id),
	CONSTRAINT FK_PloegSport FOREIGN KEY (sportid) REFERENCES Sport(id)
);

SET IDENTITY_INSERT Ploeg ON;
GO

insert into Ploeg (id, naam, categorieid, clubid, sportid) values
(1, 'Club Brugge U16 A', 6, 1, 1),
(2, 'Club Brugge U16 B', 6, 1, 1),
(3, 'RSC Anderlecht U16 A', 6, 2, 1),
(4, 'RSC Anderlecht U16 B', 6, 2, 1),
(5, 'Standard Luik U16 A', 6, 3, 1),
(6, 'Standard Luik U16 B', 6, 3, 1),
(7, 'KRC Genk U16 A', 6, 4, 1),
(8, 'KRC Genk U16 B', 6, 4, 1),
(9, 'Antwerp FC U8 A', 2, 5, 1),
(10, 'Antwerp FC U8 B', 2, 5, 1),
(11, 'Royal Antwerp FC U18 A', 7, 6, 1),
(12, 'Royal Antwerp FC U18 B', 7, 6, 1),
(13, 'Brussels Kangaroos U14 A', 5, 7, 28),
(14, 'Royal Racing Club de Bruxelles U16 A', 6, 8, 28),
(15, 'Royal Leopold Club U12 A', 4, 9, 26),
(16, 'Royal Léopold Uccle FC U10 A', 3, 10, 1),
(17, 'KAA Gent U12 A', 4, 11, 1),
(18, 'KAA Gent U12 B', 4, 11, 1),
(19, 'Royal Excel Mouscron U14 A', 5, 12, 1),
(20, 'Royal Excel Mouscron U14 B', 5, 12, 1),
(21, 'KV Oostende U16 A', 6, 13, 1),
(22, 'KV Oostende U16 B', 6, 13, 1),
(23, 'KV Mechelen U8 A', 2, 14, 1),
(24, 'KV Mechelen U8 B', 2, 14, 1),
(25, 'Cercle Brugge KSV U18 A', 7, 15, 1),
(26, 'Cercle Brugge KSV U18 B', 7, 15, 1),
(27, 'Sporting Charleroi U14 A', 5, 16, 1),
(28, 'Sporting Charleroi U14 B', 5, 16, 1),
(29, 'KV Kortrijk U16 A', 6, 17, 1),
(30, 'KV Kortrijk U16 B', 6, 17, 1),
(31, 'Waasland-Beveren U10 A', 3, 18, 1),
(32, 'Waasland-Beveren U10 B', 3, 18, 1),
(33, 'Union Saint-Gilloise U12 A', 4, 19, 1),
(34, 'Union Saint-Gilloise U12 B', 4, 19, 1),
(35, 'KVC Westerlo U14 A', 5, 20, 1),
(36, 'KVC Westerlo U14 B', 5, 20, 1),
(37, 'KFCO Beerschot Wilrijk U16 A', 6, 21, 1),
(38, 'KFCO Beerschot Wilrijk U16 B', 6, 21, 1),
(39, 'KSV Roeselare U8 A', 2, 22, 1),
(40, 'KSV Roeselare U8 B', 2, 22, 1),
(41, 'RFC Seraing U18 A', 7, 23, 1),
(42, 'RFC Seraing U18 B', 7, 23, 1),
(43, 'OH Leuven U12 A', 4, 24, 1),
(44, 'OH Leuven U12 B', 4, 24, 1),
(45, 'Lommel SK U10 A', 3, 25, 1),
(46, 'Lommel SK U10 B', 3, 25, 1),
(47, 'KSK Beveren U14 A', 5, 26, 1),
(48, 'KSK Beveren U14 B', 5, 26, 1),
(49, 'KVRS Waasland - SK Beveren U16 A', 6, 27, 1),
(50, 'KVRS Waasland - SK Beveren U16 B', 6, 27, 1);

SET IDENTITY_INSERT Ploeg OFF;
GO

create table SpelerPloeg (
	id INT IDENTITY(1,1) PRIMARY KEY,
	spelerid INT,
	ploegid INT,
	CONSTRAINT FK_SpelerPloegPloeg FOREIGN KEY (ploegid) REFERENCES Ploeg(id),
	CONSTRAINT FK_SpelerPloegSpeler FOREIGN KEY (spelerid) REFERENCES Speler(id)
);

SET IDENTITY_INSERT SpelerPloeg ON;
GO

insert into SpelerPloeg (id, spelerid, ploegid) values
(1,115,1),
(2,116,1),
(3,117,1),
(4,118,1),
(5,131,1),
(6,132,1),
(7,133,1),
(8,134,1),
(9,135,1),
(10,136,1),
(11,137,1),
(12,138,2),
(13,139,2),
(14,140,2),
(15,141,2),
(16,142,2),
(17,143,2),
(18,144,2),
(19,145,2),
(20,146,2),
(21,147,2),
(22,148,2),
(23,149,3),
(24,150,3),
(25,151,3),
(26,152,3),
(27,153,3),
(28,154,3),
(29,155,3),
(30,156,3),
(31,157,3),
(32,158,3),
(33,159,3),
(34,160,4),
(35,161,4),
(36,162,4),
(37,163,4),
(38,164,4),
(39,165,4),
(40,166,4),
(41,167,4),
(42,168,4),
(43,169,4),
(44,170,4),
(45,171,5),
(46,179,5),
(47,180,5),
(48,181,5),
(49,182,5);

SET IDENTITY_INSERT SpelerPloeg OFF;
GO

create table Wedstrijd (
	id INT IDENTITY(1,1) PRIMARY KEY,
	datum DATE,
	ploeg1id INT,
	ploeg2id INT,
	uitslagploeg1 INT,
	uitslagploeg2 INT
	CONSTRAINT FK_WedstrijdPloeg1 FOREIGN KEY (ploeg1id) REFERENCES Ploeg(id),
	CONSTRAINT FK_WedstrijdPloeg2 FOREIGN KEY (ploeg2id) REFERENCES Ploeg(id)
);

SET IDENTITY_INSERT Wedstrijd ON;
GO

insert into Wedstrijd (id, datum, ploeg1id, ploeg2id, uitslagploeg1, uitslagploeg2) values
(1,'2024-01-10',1,3,0,2),
(2,'2024-01-10',2,4,1,2),
(3,'2024-01-17',1,4,2,2),
(4,'2024-01-17',2,3,4,2),
(5,'2023-01-09',1,3,0,2),
(6,'2023-01-09',2,4,1,2),
(7,'2023-01-16',1,4,2,2),
(8,'2023-01-16',2,3,4,2)

SET IDENTITY_INSERT Wedstrijd OFF;
GO

CREATE TABLE Trainer (
    id INT IDENTITY(1,1) PRIMARY KEY,
    voornaam VARCHAR(50),
    naam VARCHAR(50),
    straat VARCHAR(50),
    huisnummer VARCHAR(50),
    gemeente VARCHAR(50),
    postcode VARCHAR(50),
    land VARCHAR(50),
    geboortedatum DATE,
    geslacht VARCHAR(50)
);
SET IDENTITY_INSERT Trainer ON;
GO

INSERT INTO Trainer (id, voornaam, naam, straat, huisnummer, gemeente, postcode, land, geboortedatum, geslacht) VALUES
(1, 'Marc', 'De Vries', 'Kerkstraat', '10', 'Antwerpen', '2000', 'België', '1975-03-12', 'Man'),
(2, 'Els', 'Vandenbroeck', 'Dorpsweg', '15', 'Brussel', '1000', 'België', '1968-07-19', 'Vrouw'),
(3, 'Pieter', 'Janssens', 'Stationsstraat', '20', 'Gent', '9000', 'België', '1970-11-25', 'Man'),
(4, 'An', 'Peeters', 'Schoolstraat', '25', 'Leuven', '3000', 'België', '1972-04-03', 'Vrouw'),
(5, 'Koen', 'Maes', 'Parklaan', '30', 'Mechelen', '2800', 'België', '1965-09-17', 'Man'),
(6, 'Lies', 'Willems', 'Bosstraat', '35', 'Brugge', '8000', 'België', '1978-02-28', 'Vrouw'),
(7, 'Tom', 'Claes', 'Kerkplein', '40', 'Aalst', '9300', 'België', '1969-06-14', 'Man'),
(8, 'Inge', 'Martens', 'Marktstraat', '45', 'Hasselt', '3500', 'België', '1974-12-09', 'Vrouw'),
(9, 'Jeroen', 'Verheyen', 'Grote Steenweg', '50', 'Kortrijk', '8500', 'België', '1971-08-22', 'Man'),
(10, 'Sofie', 'De Smet', 'Kanaalstraat', '55', 'Genk', '3600', 'België', '1976-05-30', 'Vrouw'),
(11, 'Bart', 'Vermeulen', 'Havenlaan', '60', 'Sint-Niklaas', '9100', 'België', '1967-10-11', 'Man'),
(12, 'Nele', 'Jacobs', 'Kasteelstraat', '65', 'Oostende', '8400', 'België', '1973-03-05', 'Vrouw'),
(13, 'Wim', 'Desmet', 'Zuidstraat', '70', 'Roeselare', '8800', 'België', '1970-01-27', 'Man'),
(14, 'Katrien', 'Vandenberghe', 'Steenweg', '75', 'Charleroi', '6000', 'België', '1975-07-14', 'Vrouw'),
(15, 'Luc', 'Wouters', 'Ooststraat', '80', 'Luik', '4000', 'België', '1968-09-08', 'Man'),
(16, 'Hilde', 'Cools', 'Noordlaan', '85', 'Namen', '5000', 'België', '1972-11-23', 'Vrouw'),
(17, 'Dirk', 'Vandamme', 'Weststraat', '90', 'Antwerpen', '2000', 'België', '1969-04-16', 'Man'),
(18, 'Mieke', 'Lambrechts', 'Oostendestraat', '95', 'Brussel', '1000', 'België', '1977-06-29', 'Vrouw'),
(19, 'Steven', 'Maertens', 'Zuidlaan', '100', 'Gent', '9000', 'België', '1971-02-12', 'Man'),
(20, 'Ellen', 'Verschueren', 'Noordstraat', '105', 'Leuven', '3000', 'België', '1974-08-07', 'Vrouw'),
(21, 'Filip', 'Dewitte', 'Zuidlaan', '110', 'Mechelen', '2800', 'België', '1966-12-19', 'Man'),
(22, 'Laura', 'Van Dyck', 'Dorpsstraat', '115', 'Brugge', '8000', 'België', '1978-03-31', 'Vrouw'),
(23, 'Geert', 'Vanhove', 'Kerkweg', '120', 'Aalst', '9300', 'België', '1970-05-26', 'Man'),
(24, 'Marleen', 'Janssen', 'Noordlaan', '125', 'Hasselt', '3500', 'België', '1973-10-02', 'Vrouw'),
(25, 'Kris', 'Verstraeten', 'Kerkstraat', '130', 'Kortrijk', '8500', 'België', '1968-01-15', 'Man'),
(26, 'Annelies', 'Devos', 'Stationsplein', '135', 'Genk', '3600', 'België', '1976-04-21', 'Vrouw'),
(27, 'Patrick', 'Vermeersch', 'Dorpsstraat', '140', 'Sint-Niklaas', '9100', 'België', '1971-07-08', 'Man'),
(28, 'Caroline', 'De Bruyne', 'Marktplein', '145', 'Oostende', '8400', 'België', '1974-09-13', 'Vrouw'),
(29, 'Johan', 'Vanderheyden', 'Kerkplein', '150', 'Roeselare', '8800', 'België', '1969-11-28', 'Man'),
(30, 'Veerle', 'Peeters', 'Stationsstraat', '155', 'Charleroi', '6000', 'België', '1977-02-04', 'Vrouw'),
(31, 'Erik', 'Claes', 'Marktstraat', '160', 'Luik', '4000', 'België', '1970-06-17', 'Man'),
(32, 'Tine', 'Willems', 'Dorpsplein', '165', 'Namen', '5000', 'België', '1975-08-23', 'Vrouw'),
(33, 'Frank', 'Maes', 'Rue de la Gare', '170', 'Antwerpen', '2000', 'België', '1968-12-09', 'Man'),
(34, 'Nathalie', 'Jacobs', 'Avenue des Roses', '175', 'Brussel', '1000', 'België', '1973-04-14', 'Vrouw'),
(35, 'Guy', 'Desmet', 'Rue de la Paix', '180', 'Gent', '9000', 'België', '1971-09-30', 'Man'),
(36, 'Sabine', 'Martens', 'Avenue Louise', '185', 'Leuven', '3000', 'België', '1976-11-05', 'Vrouw'),
(37, 'Rik', 'Verheyen', 'Rue de la Liberté', '190', 'Mechelen', '2800', 'België', '1969-03-22', 'Man'),
(38, 'Lieve', 'Vandenberghe', 'Rue du Commerce', '195', 'Brugge', '8000', 'België', '1974-07-18', 'Vrouw'),
(39, 'Wouter', 'De Smet', 'Rue Royale', '200', 'Aalst', '9300', 'België', '1970-02-13', 'Man'),
(40, 'Karen', 'Cools', 'Calle de la Playa', '205', 'Hasselt', '3500', 'België', '1977-05-27', 'Vrouw'),
(41, 'Davy', 'Wouters', 'Kerkstraat', '210', 'Kortrijk', '8500', 'België', '1968-08-04', 'Man'),
(42, 'Saskia', 'Lambrechts', 'Dorpsweg', '215', 'Genk', '3600', 'België', '1973-10-29', 'Vrouw'),
(43, 'Ben', 'Vermeulen', 'Stationsstraat', '220', 'Sint-Niklaas', '9100', 'België', '1971-01-16', 'Man'),
(44, 'Hanne', 'Verschueren', 'Schoolstraat', '225', 'Oostende', '8400', 'België', '1976-03-23', 'Vrouw'),
(45, 'Kurt', 'Maertens', 'Parklaan', '230', 'Roeselare', '8800', 'België', '1969-06-09', 'Man'),
(46, 'Lien', 'Devos', 'Bosstraat', '235', 'Charleroi', '6000', 'België', '1974-08-15', 'Vrouw'),
(47, 'Jelle', 'Janssen', 'Kerkplein', '240', 'Luik', '4000', 'België', '1970-11-21', 'Man'),
(48, 'Marianne', 'Peeters', 'Marktstraat', '245', 'Namen', '5000', 'België', '1977-02-06', 'Vrouw'),
(49, 'Stijn', 'Claes', 'Grote Steenweg', '250', 'Antwerpen', '2000', 'België', '1971-04-12', 'Man'),
(50, 'Eline', 'Willems', 'Kanaalstraat', '255', 'Brussel', '1000', 'België', '1975-06-28', 'Vrouw'),
(51, 'Bart', 'Jacobs', 'Havenlaan', '260', 'Gent', '9000', 'België', '1968-09-14', 'Man'),
(52, 'Tanja', 'Martens', 'Kasteelstraat', '265', 'Leuven', '3000', 'België', '1973-11-30', 'Vrouw'),
(53, 'Rob', 'Verheyen', 'Zuidstraat', '270', 'Mechelen', '2800', 'België', '1970-03-07', 'Man'),
(54, 'Ilse', 'Vandenberghe', 'Steenweg', '275', 'Brugge', '8000', 'België', '1976-05-13', 'Vrouw'),
(55, 'Nick', 'De Smet', 'Ooststraat', '280', 'Aalst', '9300', 'België', '1971-07-29', 'Man'),
(56, 'Petra', 'Cools', 'Noordlaan', '285', 'Hasselt', '3500', 'België', '1974-10-04', 'Vrouw'),
(57, 'Sam', 'Wouters', 'Weststraat', '290', 'Kortrijk', '8500', 'België', '1969-12-20', 'Man'),
(58, 'Ann', 'Lambrechts', 'Oostendestraat', '295', 'Genk', '3600', 'België', '1977-03-06', 'Vrouw'),
(59, 'Tim', 'Vermeulen', 'Zuidlaan', '300', 'Sint-Niklaas', '9100', 'België', '1970-05-22', 'Man'),
(60, 'Lotte', 'Verschueren', 'Noordstraat', '305', 'Oostende', '8400', 'België', '1975-07-28', 'Vrouw'),
(61, 'Daan', 'Maertens', 'Zuidlaan', '310', 'Roeselare', '8800', 'België', '1971-10-03', 'Man'),
(62, 'Elke', 'Devos', 'Dorpsstraat', '315', 'Charleroi', '6000', 'België', '1976-12-09', 'Vrouw'),
(63, 'Jonas', 'Janssen', 'Kerkweg', '320', 'Luik', '4000', 'België', '1969-02-25', 'Man'),
(64, 'Sanne', 'Peeters', 'Noordlaan', '325', 'Namen', '5000', 'België', '1974-04-30', 'Vrouw'),
(65, 'Lukas', 'Claes', 'Kerkstraat', '330', 'Antwerpen', '2000', 'België', '1970-07-16', 'Man'),
(66, 'Fien', 'Willems', 'Stationsplein', '335', 'Brussel', '1000', 'België', '1977-09-21', 'Vrouw'),
(67, 'Arne', 'Jacobs', 'Dorpsstraat', '340', 'Gent', '9000', 'België', '1971-11-27', 'Man'),
(68, 'Linde', 'Martens', 'Marktplein', '345', 'Leuven', '3000', 'België', '1975-02-02', 'Vrouw'),
(69, 'Tibo', 'Verheyen', 'Kerkplein', '350', 'Mechelen', '2800', 'België', '1970-04-18', 'Man'),
(70, 'Noor', 'Vandenberghe', 'Stationsstraat', '355', 'Brugge', '8000', 'België', '1976-06-24', 'Vrouw'),
(71, 'Milan', 'De Smet', 'Marktstraat', '360', 'Aalst', '9300', 'België', '1971-09-09', 'Man'),
(72, 'Lisa', 'Cools', 'Dorpsplein', '365', 'Hasselt', '3500', 'België', '1974-11-15', 'Vrouw'),
(73, 'Siebe', 'Wouters', 'Rue de la Gare', '370', 'Kortrijk', '8500', 'België', '1970-01-31', 'Man'),
(74, 'Emma', 'Lambrechts', 'Avenue des Roses', '375', 'Genk', '3600', 'België', '1977-04-06', 'Vrouw'),
(75, 'Finn', 'Vermeulen', 'Rue de la Paix', '380', 'Sint-Niklaas', '9100', 'België', '1971-06-22', 'Man'),
(76, 'Lore', 'Verschueren', 'Avenue Louise', '385', 'Oostende', '8400', 'België', '1975-08-28', 'Vrouw'),
(77, 'Jasper', 'Maertens', 'Rue de la Liberté', '390', 'Roeselare', '8800', 'België', '1970-11-13', 'Man'),
(78, 'Amelie', 'Devos', 'Rue du Commerce', '395', 'Charleroi', '6000', 'België', '1976-01-19', 'Vrouw'),
(79, 'Lars', 'Janssen', 'Rue Royale', '400', 'Luik', '4000', 'België', '1971-03-26', 'Man'),
(80, 'Fleur', 'Peeters', 'Calle de la Playa', '405', 'Namen', '5000', 'België', '1974-06-01', 'Vrouw'),
(81, 'Wout', 'Claes', 'Kerkstraat', '410', 'Antwerpen', '2000', 'België', '1970-08-17', 'Man'),
(82, 'Lotte', 'Willems', 'Dorpsweg', '415', 'Brussel', '1000', 'België', '1977-10-23', 'Vrouw'),
(83, 'Sem', 'Jacobs', 'Stationsstraat', '420', 'Gent', '9000', 'België', '1971-12-29', 'Man'),
(84, 'Elise', 'Martens', 'Schoolstraat', '425', 'Leuven', '3000', 'België', '1975-03-05', 'Vrouw'),
(85, 'Ferre', 'Verheyen', 'Parklaan', '430', 'Mechelen', '2800', 'België', '1970-05-21', 'Man'),
(86, 'Louise', 'Vandenberghe', 'Bosstraat', '435', 'Brugge', '8000', 'België', '1976-07-27', 'Vrouw'),
(87, 'Jules', 'De Smet', 'Kerkplein', '440', 'Aalst', '9300', 'België', '1971-10-02', 'Man'),
(88, 'Lara', 'Cools', 'Marktstraat', '445', 'Hasselt', '3500', 'België', '1974-12-08', 'Vrouw'),
(89, 'Noah', 'Wouters', 'Grote Steenweg', '450', 'Kortrijk', '8500', 'België', '1970-02-24', 'Man'),
(90, 'Luna', 'Lambrechts', 'Kanaalstraat', '455', 'Genk', '3600', 'België', '1977-04-29', 'Vrouw'),
(91, 'Bram', 'Vermeulen', 'Havenlaan', '460', 'Sint-Niklaas', '9100', 'België', '1971-07-15', 'Man'),
(92, 'Fien', 'Verschueren', 'Kasteelstraat', '465', 'Oostende', '8400', 'België', '1975-09-20', 'Vrouw'),
(93, 'Tibo', 'Maertens', 'Zuidstraat', '470', 'Roeselare', '8800', 'België', '1970-12-06', 'Man'),
(94, 'Lore', 'Devos', 'Steenweg', '475', 'Charleroi', '6000', 'België', '1976-02-11', 'Vrouw'),
(95, 'Ruben', 'Janssen', 'Ooststraat', '480', 'Luik', '4000', 'België', '1971-04-28', 'Man'),
(96, 'Nina', 'Peeters', 'Noordlaan', '485', 'Namen', '5000', 'België', '1974-07-04', 'Vrouw'),
(97, 'Mathis', 'Claes', 'Weststraat', '490', 'Antwerpen', '2000', 'België', '1970-09-19', 'Man'),
(98, 'Marie', 'Willems', 'Oostendestraat', '495', 'Brussel', '1000', 'België', '1977-11-25', 'Vrouw'),
(99, 'Michiel', 'Jacobs', 'Zuidlaan', '500', 'Gent', '9000', 'België', '1971-02-09', 'Man'),
(100, 'Lisa', 'Martens', 'Noordstraat', '505', 'Leuven', '3000', 'België', '1975-04-16', 'Vrouw');

SET IDENTITY_INSERT Trainer OFF;
GO

CREATE TABLE TeamTrainer (
    id INT IDENTITY(1,1) PRIMARY KEY,
    trainerid INT,
    ploegid INT,
    CONSTRAINT FK_TeamTrainerTrainer FOREIGN KEY (trainerid) REFERENCES Trainer(id),
    CONSTRAINT FK_TeamTrainerPloeg FOREIGN KEY (ploegid) REFERENCES Ploeg(id)
);

SET IDENTITY_INSERT TeamTrainer ON;
GO

INSERT INTO TeamTrainer (id, trainerid, ploegid) VALUES
(1, 1, 1), (2, 2, 1), (3, 3, 1), -- Club Brugge U16 A
(4, 4, 2), (5, 5, 2), -- Club Brugge U16 B
(6, 6, 3), (7, 7, 3), (8, 8, 3), -- RSC Anderlecht U16 A
(9, 9, 4), (10, 10, 4), -- RSC Anderlecht U16 B
(11, 11, 5), (12, 12, 5), (13, 13, 5), -- Standard Luik U16 A
(14, 14, 6), (15, 15, 6), -- Standard Luik U16 B
(16, 16, 7), (17, 17, 7), (18, 18, 7), -- KRC Genk U16 A
(19, 19, 8), (20, 20, 8), -- KRC Genk U16 B
(21, 21, 9), (22, 22, 9), (23, 23, 9), -- Antwerp FC U8 A
(24, 24, 10), (25, 25, 10), -- Antwerp FC U8 B
(26, 26, 11), (27, 27, 11), (28, 28, 11), -- Royal Antwerp FC U18 A
(29, 29, 12), (30, 30, 12), -- Royal Antwerp FC U18 B
(31, 31, 13), (32, 32, 13), (33, 33, 13), -- Brussels Kangaroos U14 A
(34, 34, 14), (35, 35, 14), -- Royal Racing Club de Bruxelles U16 A
(36, 36, 15), (37, 37, 15), (38, 38, 15), -- Royal Leopold Club U12 A
(39, 39, 16), (40, 40, 16), -- Royal Léopold Uccle FC U10 A
(41, 41, 17), (42, 42, 17), (43, 43, 17), -- KAA Gent U12 A
(44, 44, 18), (45, 45, 18), -- KAA Gent U12 B
(46, 46, 19), (47, 47, 19), (48, 48, 19), -- Royal Excel Mouscron U14 A
(49, 49, 20), (50, 50, 20), -- Royal Excel Mouscron U14 B
(51, 51, 21), (52, 52, 21), (53, 53, 21), -- KV Oostende U16 A
(54, 54, 22), (55, 55, 22), -- KV Oostende U16 B
(56, 56, 23), (57, 57, 23), (58, 58, 23), -- KV Mechelen U8 A
(59, 59, 24), (60, 60, 24), -- KV Mechelen U8 B
(61, 61, 25), (62, 62, 25), (63, 63, 25), -- Cercle Brugge KSV U18 A
(64, 64, 26), (65, 65, 26), -- Cercle Brugge KSV U18 B
(66, 66, 27), (67, 67, 27), (68, 68, 27), -- Sporting Charleroi U14 A
(69, 69, 28), (70, 70, 28), -- Sporting Charleroi U14 B
(71, 71, 29), (72, 72, 29), (73, 73, 29), -- KV Kortrijk U16 A
(74, 74, 30), (75, 75, 30), -- KV Kortrijk U16 B
(76, 76, 31), (77, 77, 31), (78, 78, 31), -- Waasland-Beveren U10 A
(79, 79, 32), (80, 80, 32), -- Waasland-Beveren U10 B
(81, 81, 33), (82, 82, 33), (83, 83, 33), -- Union Saint-Gilloise U12 A
(84, 84, 34), (85, 85, 34), -- Union Saint-Gilloise U12 B
(86, 86, 35), (87, 87, 35), (88, 88, 35), -- KVC Westerlo U14 A
(89, 89, 36), (90, 90, 36), -- KVC Westerlo U14 B
(91, 91, 37), (92, 92, 37), (93, 93, 37), -- KFCO Beerschot Wilrijk U16 A
(94, 94, 38), (95, 95, 38), -- KFCO Beerschot Wilrijk U16 B
(96, 96, 39), (97, 97, 39), (98, 98, 39), -- KSV Roeselare U8 A
(99, 99, 40), (100, 100, 40), -- KSV Roeselare U8 B
(101, 1, 41), (102, 2, 41), (103, 3, 41), -- RFC Seraing U18 A
(104, 4, 42), (105, 5, 42), -- RFC Seraing U18 B
(106, 6, 43), (107, 7, 43), (108, 8, 43), -- OH Leuven U12 A
(109, 9, 44), (110, 10, 44), -- OH Leuven U12 B
(111, 11, 45), (112, 12, 45), (113, 13, 45), -- Lommel SK U10 A
(114, 14, 46), (115, 15, 46), -- Lommel SK U10 B
(116, 16, 47), (117, 17, 47), (118, 18, 47), -- KSK Beveren U14 A
(119, 19, 48), (120, 20, 48), -- KSK Beveren U14 B
(121, 21, 49), (122, 22, 49), (123, 23, 49), -- KVRS Waasland - SK Beveren U16 A
(124, 24, 50), (125, 25, 50); -- KVRS Waasland - SK Beveren U16 B

SET IDENTITY_INSERT TeamTrainer OFF;
GO

SELECT * FROM Trainer;
SELECT * FROM TeamTrainer WHERE ploegid = 1;

