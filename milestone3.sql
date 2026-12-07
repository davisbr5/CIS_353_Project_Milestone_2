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
	(30, '2033689517', 'samlivingston@hotmail.com')