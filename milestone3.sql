CREATE TABLE banking (
    bank_id INT,
    acc_num VARCHAR(17),
    routing_num VARCHAR(9),
    acc_type VARCHAR(10),
    bank_name VARCHAR(40),
    PRIMARY KEY (bank_id)
);

CREATE TABLE contact (
	contact_id INT,
	phone_number VARCHAR(10),
	email VARCHAR(50),
	PRIMARY KEY (contact_id)
);

CREATE TABLE app_user (
	username VARCHAR(40),
	password VARCHAR(40) NOT NULL,
	date_made TIMESTAMPTZ,
	bank_id INT,
	contact_id INT NOT NULL,
	PRIMARY KEY (username),
	FOREIGN KEY (bank_id) REFERENCES banking(bank_id),
	FOREIGN KEY (contact_id) REFERENCES contact(contact_id)
);

CREATE TABLE community (
	community_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	image BYTEA,
	name VARCHAR(40),
	username VARCHAR(40) NOT NULL,
	PRIMARY KEY (community_id),
	FOREIGN KEY (username) REFERENCES app_user(username)
);

CREATE TABLE post (
	post_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	username VARCHAR(40),
	community_id INT,
	PRIMARY KEY (post_id),
	FOREIGN KEY (username) REFERENCES app_user(username),
	FOREIGN KEY (community_id) REFERENCES community(community_id)
);

CREATE TABLE ad_order (
	ord_id INT,
	ad_total INT,
	ad_ran INT,
	username VARCHAR(40) NOT NULL,
	post_id INT,
	PRIMARY KEY (ord_id),
	FOREIGN KEY (username) REFERENCES app_user(username),
	FOREIGN KEY (post_id) REFERENCES post(post_id)
);

CREATE TABLE employee (
	emp_id INT,
	name VARCHAR(40),
	ssn INT,
	emp_start TIMESTAMPTZ NOT NULL,
	emp_end TIMESTAMPTZ,
	is_retired BOOLEAN,
	salary INT NOT NULL,
	bank_id INT NOT NULL,
	contact_id INT NOT NULL,
	PRIMARY KEY (emp_id),
	FOREIGN KEY (bank_id) REFERENCES banking(bank_id),
	FOREIGN KEY (contact_id) REFERENCES contact(contact_id)
);

CREATE TABLE office (
	emp_id INT,
	PRIMARY KEY (emp_id),
	FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

CREATE TABLE moderator (
	emp_id INT,
	PRIMARY KEY (emp_id),
	FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

CREATE TABLE m_mods_u (
	mod_id INT,
	time TIMESTAMPTZ,
	reason VARCHAR(80),
	emp_id INT,
	username VARCHAR(40),
	PRIMARY KEY (mod_id),
	FOREIGN KEY (emp_id) REFERENCES moderator(emp_id),
	FOREIGN KEY (username) REFERENCES app_user(username)
);

CREATE TABLE joins (
	username VARCHAR(40),
	community_id INT,
	PRIMARY KEY (username, community_id),
	FOREIGN KEY (username) REFERENCES app_user(username),
	FOREIGN KEY (community_id) REFERENCES community(community_id)
);

CREATE TABLE rates (
	username VARCHAR(20),
	post_id INT,
	rating INT,
	PRIMARY KEY (username, post_id),
    FOREIGN KEY (username) REFERENCES app_user(username),
    FOREIGN KEY (post_id) REFERENCES post(post_id)
);

CREATE TABLE community_keyword (
	community_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (community_id, keyword),
	FOREIGN KEY (community_id) REFERENCES community(community_id)
);

CREATE TABLE forum (
	forum_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	title VARCHAR(40),
	username VARCHAR(40) NOT NULL,
	community_id INT NOT NULL,
	PRIMARY KEY (forum_id),
	FOREIGN KEY (username) REFERENCES app_user(username),
	FOREIGN KEY (community_id) REFERENCES community(community_id)
);

CREATE TABLE forum_keyword (
	forum_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (forum_id, keyword),
	FOREIGN KEY (forum_id) REFERENCES forum(forum_id)
);

CREATE TABLE post_keyword (
	post_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (post_id, keyword),
	FOREIGN KEY (post_id) REFERENCES post(post_id)
);

-- Dataset
INSERT INTO banking
VALUES
    (1, 640454197, 043534355, 'Checking', 'PNC Bank'),
	(2, 404969793084, 091428471, 'Checking', 'US Bank'),
	(3, 462751285282194, 121332291, 'Checking', 'Wells Fargo'),
	(4, 2009418307462, 091135858, 'Checking', 'US Bank'),
	(5, 84064795376, 042406730, 'Checking', 'Fifth Third Bank'),
	(6, 46992913574637835, 042999030, 'Savings', 'Fifth Third Bank'),
	(7, 52684643975784041, 091279361, 'Savings', 'US Bank'),
	(8, 4351543792600, 043741449, 'Savings', 'PNC Bank'),
	(9, 944572494093178, 026932822, 'Savings', 'Bank of America'),
	(10, 0141680064984222, 021777859, 'Savings', 'Citibank'),
	(11, 545953824366, 322064245, 'Checking', 'Wells Fargo'),
    (12, 615135594076, 122150579, 'Savings', 'Citibank'),
    (13, 21055491, 093130411, 'Savings', 'Fifth Third Bank'),
    (14, 61504480396308, 059355609, 'Checking', 'Wells Fargo'),
    (15, 61111125, 023720794, 'Checking', 'Fifth Third Bank'),
    (16, 6593559271, 241241903, 'Checking', 'PNC Bank'),
    (17, 340962971953, 107012454, 'Savings', 'PNC Bank'),
    (18, 58792392518246392, 216208528, 'Savings', 'Fifth Third Bank'),
   	(19, 002553751666495, 270229734, 'Savings', 'Fifth Third Bank'),
    (20, 7727224665, 328023675, 'Savings', 'US Bank'),
    (21, 957981036821176, 106110739, 'Savings', 'PNC Bank'),
    (22, 78974088113, 320246939, 'Checking', 'PNC Bank'),
    (23, 54831547663146, 316624756, 'Checking', 'Wells Fargo'),
    (24, 46372431, 048511687, 'Savings', 'Fifth Third Bank'),
    (25, 50956870, 292328943, 'Savings', 'PNC Bank'),
    (26, 362634845, 035958716, 'Savings', 'US Bank'),
    (27, 6860165131, 287126040, 'Savings', 'Wells Fargo'),
    (28, 9091852720596, 244286240, 'Checking', 'Wells Fargo'),
    (29, 523746802356, 231686840, 'Savings', 'US Bank'),
    (30, 94565299, 117626144, 'Savings', 'PNC Bank'),
    (31, 1281436033638738, 034784923, 'Checking', 'US Bank'),
    (32, 1777309665916, 303069609, 'Checking', 'Fifth Third Bank'),
    (33, 444042599407760, 066285076, 'Checking', 'Bank of America'),
    (34, 95076433141, 319468702, 'Savings', 'Bank of America'),
    (35, 77551013759, 212874613, 'Savings', 'Bank of America'),
    (36, 677128339555952, 056251188, 'Checking', 'Wells Fargo'),
    (37, 3747292931, 122794977, 'Checking', 'Fifth Third Bank'),
    (38, 2372515168682, 126814691, 'Savings', 'Wells Fargo'),
    (39, 7396770041, 294974175, 'Savings', 'Wells Fargo'),
    (40, 99617706430, 029155046, 'Checking', 'Bank of America'),
	(41, 03162384893, 219590534, 'Checking', 'US Bank'),
    (42, 6679597784067063, 314287959, 'Checking', 'PNC Bank'),
    (43, 340465130, 273672016, 'Savings', 'Bank of America'),
    (44, 5557041381, 308355240, 'Savings', 'US Bank'),
    (45, 987500137, 293878104, 'Checking', 'PNC Bank'),
    (46, 765450039577, 277101907, 'Savings', 'US Bank'),
    (47, 90929464, 296418406, 'Checking', 'PNC Bank'),
    (48, 0403737652527109, 097185417, 'Checking', 'US Bank'),
    (49, 87006383377329479, 223385971, 'Checking', 'US Bank'),
    (50, 955088340685, 099009805, 'Savings', 'Citibank')

INSERT INTO contact
VALUES
    --employees
	(1, '3083673140', 'annjsmith@hotmail.com'),
	(2, '7183302568', 'adelacberry@gmail.com'),
	(3, '5089482054', 'walterharris@yahoo.com'),
	(4, '4102453574', 'christopherdean@gmail.com'),
	(5, '7328732666', 'juandblankenship@gmail.com'),
	(6, '3137557058', 'carlmabshire@gmail.com'),
	(7, '2024312851', 'geraldinegstephens@hotmail.com'),
	(8, '6364731434', 'victoriabshire@gmail.com'),
	(9, '5348270227', 'jholmes@hotmail.com'),
	(10, '3054196515', 'jamesjhenry@yahoo.com'),
	(11, '9838368611', 'mileswsmith@gmail.com'),
	(12, '7044782092', 'danielmyk@gmail.com'),
	(13, '3052059644', 'lincolnjackson@gmail.com'),
	(14, '5058896676', 'charlottebrian@gmail.com'),
	(15, '5702794060', 'adalivingstone@hotmail.com'),
	(16, '3059176016', 'zacharystephen@gmail.com'),
	(17, '4722282209', 'noahwillard@gmail.com'),
	(18, '2282081045', 'williambach@gmail.com'),
	(19, '3053738282', 'gunnarjordan@yahoo.com'),
	(20, '8506339182', 'jefferyjackson@yahoo.com'),
	(21, '3052041482', 'conollyhill@gmail.com'),
	(22, '8087322520', 'susanjackson@yahoo.com'),
	(23, '5056257559', 'janehenry@gmail.com'),
	(24, '9207918480', 'chuckthatcher@gmail.com'),
	(25, '2814370697', 'benjaminthomas@gmail.com'),
	(26, '7069236606', 'fredjohnson@gmail.com'),
	(27, '9833580146', 'michaeltaylor@gmail.com'),
	(28, '5056483182', 'dukewellington@gmail.com'),
	(29, '4756227020', 'miketaylor@gmail.com'),
	(30, '2033689517', 'samlivingston@hotmail.com'),
    --users
    (31, '3105550100', 'xx_chillguy_xx@hotmail.com'),
    (32, '2125550101', 'alphabetsoup67@gmail.com'),
    (33, '5035550102', 'jeremyplayz@icloud.com'),
    (34, '4695550103', 'username@gmail.com'),
    (35, '4695550104', 'firstname@gmail.com'),
    (36, '3125550105', 'firstnamelastname@msn.com'),
    (37, '3105550106', 'name@gmail.com'),
    (38, '2155550107', 'jeremie67@icloud.com'),
    (39, '3055550108', 'callmeazoo@gmail.com'),
    (40, '3035550109', 'scottmichael@live.com'),
    (41, '2065550110', 'chillguy67@yahoo.com'),
    (42, '2135550111', 'lexicaformat@gmail.com'),
    (43, '2125550112', 'bachmozart@gmail.com'),
    (44, '3055550113', 'whostoleusername@aol.com'),
    (45, '4155550114', 'bachmozartalt@aol.com'),
    (46, '4695550115', 'first@gmail.com'),
    (47, '9195550116', 'iloveads@outlook.com'),
    (48, '2025550117', 'username67@gmail.com'),
    (49, '2125550118', 'beammeupscotty@msn.com'),
    (50, '2155550119', 'seeuinafortnight@aol.com'),
    (51, '4155550120', 'chillguy@gmail.com'),
    (52, '2155550121', 'moviescritic@gmail.com'),
    (53, '2065550122', 'pepsiman67@outlook.com'),
    (54, '4695550123', 'sadguy@gmail.com'),
    (55, '3035550124', 'jacob_livingston@icloud.com'),
    (56, '3035550125', 'pythongambit@gmail.com'),
    (57, '5035550126', 'chesslarook@outlook.com'),
    (58, '2125550127', 'chatgptfan67@gmail.com'),
    (59, '4045550128', 'kevinbaconclub@msn.com'),
    (60, '2065550129', 'peterpizzatime@gmail.com'),
    (61, '6175550130', 'qwerty@hotmail.com'),
    (62, '5035550131', 'mathnerd@aol.com'),
    (63, '3125550132', 'baseballfan@gmail.com'),
    (64, '4155550133', 'footballwatcher@msn.com'),
    (65, '6175550134', '67alpha67@gmail.com'),
    (66, '3105550135', 'xx_genz_xx@hotmail.com'),
    (67, '3055550136', 'antzinmyjeanz@msn.com'),
    (68, '7135550137', 'xx_sonic_xx@yahoo.com'),
    (69, '3105550138', 'tablet67@gmail.com'),
    (70, '7025550139', 'marge_philips@yahoo.com'),
    (71, '7025550140', 'aliens_real@icloud.com'),
    (72, '2025550141', 'motorbikes@gmail.com'),
    (73, '5035550142', 'radicallarry@msn.com'),
    (74, '2135550143', 'detectivecrabtree@gmail.com'),
    (75, '3035550144', 'howdoilogoff@gmail.com'),
    (76, '2155550145', 'nationalbobs@yahoo.com'),
    (77, '3105550146', 'backinmydays@protonmail.com'),
    (78, '7135550147', 'help_me@msn.com'),
    (79, '3055550148', 'doctorapartment@aol.com'),
    (80, '2155550149', 'gregory_house@hotmail.com'),
    (81, '6025550150', 'willson_bay@proton.me'),
    (82, '2025550151', 'hudson_bay_company@proton.me'),
    (83, '7025550152', 'british_empire@icloud.com'),
    (84, '3035550153', 'frankreich@hotmail.com'),
    (85, '4155550154', 'gotoils_67@outlook.com'),
    (86, '3055550155', 'tanksexpert@yahoo.com'),
    (87, '2135550156', 'truthseekertm@outlook.com'),
    (88, '4695550157', 'consiergesarah@gmail.com'),
    (89, '6025550158', 'sarah_harding@hotmail.com'),
    (90, '3055550159', 'xx_doom_xx@live.com'),
    (91, '4695550160', 'dannys_tractors_n_supplies@protonmail.com'),
    (92, '3105550161', 'official_burger_hub@hotmail.com'),
    (93, '7135550162', 'official_soda_hub@proton.me'),
    (94, '5035550163', 'pop_mountain_official@hotmail.com'),
    (95, '3035550164', 'patricks_grills_store@gmail.com'),
    (96, '7025550165', 'larrys_efixer_verified@gmail.com'),
    (97, '4045550166', 'big_hats_store@live.com'),
    (98, '7025550167', 'patriot_clothing_official@aol.com'),
    (99, '7025550168', 'futureai_verified@yahoo.com'),
    (100, '4155550169', 'big_als_official_ai@hotmail.com'),
    (101, '5035550170', 'media_trilogy@gmail.com'),
    (102, '3055550171', 'jacobinson@protonmail.com'),
    (103, '2025550172', 'dawnbakerva@aol.com'),
    (104, '4045550173', 'mikemiketwitchtv@gmail.com'),
    (105, '2155550174', 'greenssmith@gmail.com'),
    (106, '4695550175', 'annoyingduck@msn.com'),
    (107, '4045550176', 'viliganteprankstertwitchtv@hotmail.com'),
    (108, '3035550177', 'freddygregva@hotmail.com'),
    (109, '7135550178', 'sarahbayva@icloud.com'),
    (110, '5035550179', 'aiagainstscamstwitchtv@protonmail.com'),
    (111, '2155550180', 'old_robert_timmy@proton.me'),
    (112, '4695550181', 'freebirdtwitchtv@gmail.com'),
    (113, '6175550182', 'wastingscammersmoneyinc@gmail.com'),
    (114, '2135550183', 'cookingspamoncalls@outlook.com'),
    (115, '4695550184', 'generalspamious@protonmail.com'),
    (116, '2135550185', 'counttanner@gmail.com'),
    (117, '6175550186', 'jedianakinva@gmail.com'),
    (118, '7135550187', 'cartooncallerstwitchtv@hotmail.com'),
    (119, '5035550188', 'whodiditbettertwitchtv@proton.me'),
    (120, '3055550189', 'scamcallchessanalyzer@hotmail.com')

INSERT INTO employee
VALUES
	(1, 'Ann Smith', 918204563, '2015-03-12', '2018-11-17', TRUE, 142650, 1, 1),
	(2, 'Adela Berry', 927351046, '2018-06-04', '2023-08-25', FALSE, 88400, 2, 2),
    (3, 'Walter Harris', 934609271, '2012-04-22', '2017-02-28', TRUE, 165300, 3, 3),
	(4, 'Christopher Dean', 945128390, '2019-09-10', NULL, FALSE, 74150, 4, 4),
	(5, 'Juan Blankenship', 953872614, '2021-11-01', NULL, FALSE, 55000, 5, 5),
	(6, 'Carl Abshire', 961403782, '2023-10-11', '2024-08-02', FALSE, 91200, 6, 6),
	(7, 'Geraldine Stephens', 972586301, '2016-02-29', '2021-10-14', TRUE, 118900, 7, 7),
	(8, 'Victoria Abshire', 984719025, '2017-05-15', NULL, FALSE, 96800, 8, 8),
    (9, 'Jessica Holmes', 996230458, '2020-01-13', NULL, FALSE, 67250, 9, 9),
    (10, 'James Henry', 903945172, '2010-08-30', '2016-12-09', TRUE, 154000, 10, 10),
    (11, 'Miles Smith', 915672834, '2022-03-07', NULL, FALSE, 62400, 11, 11),
    (12, 'Daniel Mykers', 926018437, '2014-10-06', '2019-05-31', TRUE, 131750, 12, 12),
    (13, 'Lincoln Jackson', 937451920, '2018-02-19', NULL, FALSE, 83900, 13, 13),
    (14, 'Charlotte Brian', 948263705, '2021-07-26', '2022-09-16', FALSE, 58700, 14, 14),
    (15, 'Ada Livingston', 952907316, '2011-06-20', '2016-04-29', TRUE, 148200, 15, 15),
    (16, 'Zachary Stephen', 964318592, '2019-04-01', NULL, FALSE, 71300, 16, 16),
    (17, 'Noah Willard', 975840261, '2023-01-09', NULL, FALSE, 52800, 17, 17),
    (18, 'William Bach', 987126409, '2013-09-23', '2018-12-14', TRUE, 159600, 18, 18),
    (19, 'Gunnar Jordan', 991534870, '2020-08-17', '2023-03-10', FALSE, 79500, 19, 19),
    (20, 'Jeffery Jackson', 902678315, '2016-11-14', NULL, FALSE, 102300, 20, 20),
    (21, 'Conolly Hilll', 913890246, '2015-01-26', '2020-07-03', TRUE, 137400, 21, 21),
    (22, 'Susan Jackson', 925417683, '2022-05-23', NULL, FALSE, 69900, 22, 22),
    (23, 'Jane Henry', 938052914, '2018-09-12', NULL, FALSE, 90100, 23, 23),
    (24, 'Chuck Thatcher', 947369158, '2012-02-13', '2017-10-27', TRUE, 162800, 24, 24),
    (25, 'Benjamin Thomas', 959204736, '2021-02-08', NULL, FALSE, 64600, 25, 25),
    (26, 'Fred Johnson', 962851074, '2017-12-04', '2021-06-18', FALSE, 85700, 26, 26),
    (27, 'Michael Taylor', 973196428, '2014-03-31', '2019-11-22', TRUE, 128500, 27, 27),
    (28, 'Duke Wellington', 986407352, '2019-06-17', NULL, FALSE, 113200, 28, 28),
    (29, 'Mike Taylor', 994723861, '2023-04-03', NULL, FALSE, 57900, 29, 29),
    (30, 'Sam Livingston', 907581294, '2016-07-11', '2022-01-28', TRUE, 140900, 30, 30)

INSERT INTO app_user
VALUES
	('xX_chillguy_Xx', 'zzz', '2011-04-20', NULL, 31),
    ('AlphaBetSoup67', 'SigmaSoupEater', '2011-08-12', NULL, 32),
    ('JeremyPlayz', 'MinecraftAccountLostAgain', '2012-04-24', NULL, 33),
    ('Username', 'IWasFirstAndYouWasTooSlow', '2013-02-27', NULL, 34),
    ('FirstName', 'Password', '2014-08-09', NULL, 35),
    ('FirstNameLastName', 'PassWordPassWord', '2015-05-04', NULL, 36),
    ('Name', 'PassCode', '2016-06-02', NULL, 37),
    ('Jeremie67', 'MomLetMePlay', '2016-09-07', NULL, 38),
    ('CallMeAZoo', 'Take2P!lls&Kalamazoo', '2018-06-24', NULL, 39),
    ('ScottMichael', 'MifflinDunder', '2018-07-09', NULL, 40),

    ('chillguy67', '67chillguy', '2018-11-12', NULL, 41),
    ('LexicaFormat', 'abc123', '2019-04-08', NULL, 42),
    ('BachMozart', 'KingSpeechSymp7Movt2', '2020-03-26', NULL, 43),
    ('WhoStoleUsername', 'Iliterallyjoinedfirstday', '2020-09-08', NULL, 44),
    ('BachMozartAlt', 'WHOSTOLEBACHMOZART!DEUTSCH', '2020-10-25', NULL, 45),
    ('First', 'First', '2021-03-09', NULL, 46),
    ('iLoveAds', 'iHateAds', '2021-03-17', NULL, 47),
    ('Username67', 'Password67', '2021-11-26', NULL, 48),
    ('BeamMeUpScotty', 'StarTrekFan2020', '2022-01-06', NULL, 49),
    ('SeeUInAFortNight', 'FORTNITE BATTLE ROYALE', '2022-06-15', NULL, 50),

    ('ChillGuy', 'ChiliGuy', '2024-02-22', NULL, 51),
    ('MoviesCritic', 'YourMoviesBasic', '2024-10-11', NULL, 52),
    ('PepsiMan67', 'Oh YEAAHHH, PEPSIMAN', '2025-10-21', NULL, 53),
    ('sadguy', 'how to not be sad and alone', '2025-11-12', NULL, 54),
    ('Jacob_Livingston', 'pass1234567890', '2025-11-16', NULL, 55),
    ('PythonGambit', 'ChessJava', '2013-02-04', NULL, 56),
    ('ChessLaRook', 'RookTakesYOURQUEEN', '2013-03-15', NULL, 57),
    ('ChatGPTFan67', 'vibepass', '2013-04-02', NULL, 58),
    ('KevinBaconClub', 'Tremors 1 and FootLoose', '2013-10-21', NULL, 59),
    ('PeterPizzaTime', 'CarryingPizzaBoxThroughoutHalfLife', '2013-11-23', NULL, 60),

    ('qwerty', 'qwertyuiopasdfghjklzxcvbnm1234567890', '2014-10-25', NULL, 61),
    ('MathNerd', '25 Dec = 31 Oct; Isaac Newton', '2016-04-21', NULL, 62),
    ('BaseballFan', 'DETRIOT TIGERS GONNA WIN! BET!', '2016-05-15', NULL, 63),
    ('FootballWatcher', 'DETRIOT LIONS GONNA WIN! BET!', '2016-08-18', NULL, 64),
    ('67alpha67', 'unc stop trying to steal my acc', '2016-10-14', NULL, 65),
    ('xX_genz_Xx', 'Who let these kids get iPads? Gen X', '2017-07-30', NULL, 66),
    ('AntzInMyJeanz', 'Honey, I shrunk the kids again.', '2018-01-31', NULL, 67),
    ('xX_Sonic_Xx', 'My name is Sonic, the Blue Blur.', '2018-04-06', NULL, 68),
    ('tablet67', 'skibihi67', '2018-12-26', NULL, 69),
    ('Marge_Philips', 'Marge Plus Larry Philips', '2020-03-21', NULL, 70),

    ('Aliens_Real', 'AirForce Wants To See The Flight Logs', '2021-01-31', NULL, 71),
    ('MotorBikes', 'Harry Davidson Go Brrr Brrr', '2022-01-20', NULL, 72),
    ('RadicalLarry', '106BreachedContainmentAlarmEXE', '2022-08-04', NULL, 73),
    ('DetectiveCrabtree', 'iamthetrueinventorofallthings', '2023-03-28', NULL, 74),
    ('HowDoILogOff', 'The Cat Wont Let Press The Power Button', '2023-04-27', NULL, 75),
    ('NationalBobs', 'IndependenceFreedomDotCom', '2023-11-10', NULL, 76),
    ('BackInMyDays', 'WhyDoesEveryAILookLikeSwamp', '2024-01-14', NULL, 77),
    ('HELP_ME', 'SH01189998819991197253', '2024-03-26', NULL, 78),
    ('DoctorApartment', 'ieventuallygetitright', '2024-11-26', NULL, 79),
    ('Gregory_House', 'MottoEverybodyLies', '2025-05-31', NULL, 80),

    ('Willson_Bay', 'WhyDidMyWifeLeftMe', '2011-01-22', NULL, 81),
    ('Hudson_Bay_Company', 'IHearYeeHaveBeavers', '2011-04-12', NULL, 82),
    ('British_Empire', 'ObeyQueenVictoriaOrders', '2011-04-21', NULL, 83),
    ('Frankreich', 'Rule Franks, French Rules The Waves', '2011-08-15', NULL, 84),
    ('GotOils_67', 'USAEnteredChat: Mine', '2011-11-13', NULL, 85),
    ('TanksExpert', 'NO! That is clearly a WW1 tank not WW2', '2012-02-19', NULL, 86),
    ('TruthSeekerTM', 'Censored conspiracy theories are real', '2012-03-03', NULL, 87),
    ('ConsiergeSarah', 'We be all right if we make it around', '2012-07-22', NULL, 88),
    ('Sarah_Harding', 'Busy On A Photo Trip Off The Coast', '2012-08-10', NULL, 89),
    ('xX_Doom_Xx', 'Every device can have Doom imported onto', '2013-08-02', NULL, 90),

    --Advertisers
    ('Dannys_Tractors_N_Supplies', 'dannystractornsupplies@01234', '2013-12-29', 31, 91),
    ('Official_Burger_Hub', 'burgerHub123!@#', '2014-06-30', 32, 92),
    ('Official_Soda_Hub', 'sodahubsuperior', '2018-07-03', 33, 93),
    ('Pop_Mountain_Official', 'popmountaintastebetter', '2019-01-24', 34, 94),
    ('Patricks_Grills_Store', 'patrickgs2020', '2020-02-17', 35, 95),
    ('Larrys_EFixer_Verified', 'lefixer@)@)2020', '2020-11-14', 36, 96),
    ('Big_Hats_Store', 'bighatsandBIGHATS', '2021-07-09', 37, 97),
    ('Patriot_Clothing_Official', 'patriotic1776', '2021-09-19', 38, 98),
    ('FutureAI_Verified', 'vibecodemeapassword', '2022-08-18', 39, 99),
    ('Big_Als_Official_AI', 'passwordgenerated', '2022-10-21', 40, 100),

    --Creators
    ('Media_Trilogy', 'Lucas&SteveCombattingScams', '2023-01-06', 41, 101),
    ('Jacobinson', 'CardGameplay,somuchbetter', '2023-05-23', NULL, 102),
    ('DawnBakerVA', 'Lets rock at the crack of dawn.', '2023-07-10', NULL, 103),
    ('MikeMikeTwitchTV', 'Hello, I solve calls that no one has.', '2024-09-04', 42, 104),
    ('GreensSmith', 'It was the Grandma', '2025-08-08', NULL, 105),
    ('AnnoyingDuck', 'DuckDuckDuckDuckQuackersDuckDuckQuack', '2011-04-23', NULL, 106),
    ('ViligantePranksterTwitchTV', 'CHILL! Million Villagers VS Scam Center', '2011-04-26', 43, 107),
    ('FreddyGregVA', 'YouHaveToVent.JustLikeThePopularGame', '2014-11-07', NULL, 108),
    ('SarahBayVA', 'MovieQuotesalwaysgetalaugh', '2015-12-10', NULL, 109),
    ('AIAgainstScamsTwitchTV', 'AI fighting scammers using AI. Irony', '2016-02-05', 44, 110),

    ('Old_Robert_Timmy', 'Huh, who are you? Where am I?', '2018-10-26', NULL, 111),
    ('FreeBirdTwitchTV', 'Scammers are actually govt agents', '2019-03-17', 45, 112),
    ('WastingScammersMoneyInc', 'Scammer got 10k?', '2011-09-30', 46, 113),
    ('CookingSPAMonCalls', 'its your Chef Douglas in the kitchen.', '2013-02-06', 47, 114),
    ('GeneralSpamious', 'General Scamalot. How nice to meet you.', '2019-08-03', NULL, 115),
    ('CountTanner', 'Mmh. Double the pride, twice the fall.', '2019-10-08', NULL, 116),
    ('JediAnakinVA', 'I will bring peace to my empire.', '2022-05-28', NULL, 117),
    ('CartoonCallersTwitchTV', 'Uncle Grandpa did it better. Steven Time', '2022-09-14', 48, 118),
    ('WhoDidItBetterTwitchTV', 'Ngl, the AI did better job', '2023-07-30', 49, 119),
    ('ScamCallChessAnalyzer', 'What a blunder telling the card PIN', '2025-02-13' , 50, 120)
