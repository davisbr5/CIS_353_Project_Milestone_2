/*
Project: Social Community
Authors: Brandon Davis and Alexander Mulder
Institution: Grand Valley State University
Course and Section: CIS 353-04

Syntax verified for PostgreSQL
*/

-- Functional Dependencies and Normalization

/*
banking(bank_id, acc_num, routing_num, acc_type, bank_name)
Let bank_id = A, acc_num = B, routing_num = C, acc_type = D, and bank_name = E
{A→B, A→C, A→D, A→E}
Candidate Key = A, BC
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

contact(contact_id, phone_number, email)
Let contact_id = A, phone_number = B, and email = C
{A→B, A→C}
Candidate Key = A, C
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

app_user(username, password, date_made, bank_id, contact_id)
Let username = A, password = B, date_made = C, bank_id = D, and contact_id = E
{A→B, A→C, A→D, A→E}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

community(community_id, date_made, image, name, username)
Let community_id = A, date_made = B, image = C, name = D, and username = E
{A→B, A→C, A→D, A→E}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

post(post_id, date_made, username, community_id)
Let post_id = A, date_made = B, username = C, and community_id = D
{A→B, A→C, A→D}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

ad_order(ord_id, ad_total, ad_ran, username, post_id)
Let ord_id = A, ad_total = B, ad_ran = C, username = D, and post_id = E
{A→B, A→C, A→D, A→E}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

employee(emp_id, name, ssn, emp_start, emp_end, is_retired, salary, bank_id, contact_id)
Let emp_id = A, name = B, ssn = C, emp_start = D, emp_end = E, is_retired = F, salary = G, bank_id = H, and contact_id = I
{A→B, A→C, A→D, A→E, A→F, A→G, A→H, A→I}
Candidate Key = A, C
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

office(emp_id)
Let emp_id = A
{}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

moderator(emp_id)
Let emp_id = A
{}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

m_mods_u(mod_id, time, reason, emp_id, username)
Let mod_id = A, time = B, reason = C, emp_id = D, and username = E
{A→B, A→C, A→D, A→E}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

joins(username, community_id)
Let username = A and community_id = B
{}
Candidate Key = AB
All attributes are atomic.
Every non-prime attribute is determined by the whole key of AB.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

rates(username, post_id, rating)
Let username = A, post_id = B, and rating = C
{AB→C}
Candidate Key = AB
All attributes are atomic.
Every non-prime attribute is determined by the whole key of AB.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

community_keyword(community_id, keyword)
Let community_id = A and keyword = B
{}
Candidate Key = AB
All attributes are atomic.
Every non-prime attribute is determined by the whole key of AB.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

forum(forum_id, date_made, title, username, community_id)
Let forum_id = A, date_made = B, title = C, username = D, and community_id = E
{A→B, A→C, A→D, A→E}
Candidate Key = A
All attributes are atomic.
Every non-prime attribute is determined by the whole key of A.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

forum_keyword(forum_id, keyword)
Let forum_id = A and keyword = B
{}
Candidate Key = AB
All attributes are atomic.
Every non-prime attribute is determined by the whole key of AB.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF

post_keyword(post_id, keyword)
Let post_id = A and keyword = B
{}
Candidate Key = AB
All attributes are atomic.
Every non-prime attribute is determined by the whole key of AB.
No non-prime attribute is determined by another non-prime attribute.
Every determinant is a superkey.
BCNF
*/

DROP TABLE IF EXISTS post_keyword, forum_keyword, forum, community_keyword,
    rates, joins, m_mods_u, moderator, office, employee, ad_order,
    post, community, app_user, contact, banking CASCADE;
DROP FUNCTION IF EXISTS office_mod_overlap() CASCADE;

CREATE TABLE banking (
    bank_id INT,
    acc_num VARCHAR(17),
    routing_num VARCHAR(9),
    acc_type VARCHAR(10),
    bank_name VARCHAR(40),
    PRIMARY KEY (bank_id),
    UNIQUE (routing_num, acc_num),
    CHECK (acc_type IN ('Checking', 'Savings'))
);

CREATE TABLE contact (
	contact_id INT,
	phone_number VARCHAR(10),
	email VARCHAR(50) UNIQUE,
	PRIMARY KEY (contact_id)
);

CREATE TABLE app_user (
	username VARCHAR(40),
	password VARCHAR(40) NOT NULL,
	date_made TIMESTAMPTZ,
	bank_id INT,
	contact_id INT NOT NULL,
	PRIMARY KEY (username),
	FOREIGN KEY (bank_id) REFERENCES banking(bank_id) ON DELETE SET NULL,
	FOREIGN KEY (contact_id) REFERENCES contact(contact_id) ON DELETE RESTRICT
);

CREATE TABLE community (
	community_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	image BYTEA,
	name VARCHAR(40),
	username VARCHAR(40) NOT NULL,
	PRIMARY KEY (community_id),
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE RESTRICT
);

CREATE TABLE post (
	post_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	username VARCHAR(40),
	community_id INT,
	PRIMARY KEY (post_id),
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE RESTRICT,
	FOREIGN KEY (community_id) REFERENCES community(community_id) ON DELETE CASCADE
);

CREATE TABLE ad_order (
	ord_id INT,
	ad_total INT,
	ad_ran INT,
	username VARCHAR(40) NOT NULL,
	post_id INT,
	PRIMARY KEY (ord_id),
    CHECK (ad_total >= 0),
    CHECK (ad_ran >= 0 AND ad_ran <= ad_total),
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE RESTRICT,
	FOREIGN KEY (post_id) REFERENCES post(post_id) ON DELETE SET NULL
);

CREATE TABLE employee (
	emp_id INT,
	name VARCHAR(40),
	ssn INT UNIQUE,
	emp_start TIMESTAMPTZ NOT NULL,
	emp_end TIMESTAMPTZ,
	is_retired BOOLEAN,
	salary INT NOT NULL,
	bank_id INT NOT NULL,
	contact_id INT NOT NULL,
	PRIMARY KEY (emp_id),
    CHECK (salary > 0),
    CHECK (emp_end IS NULL OR emp_end >= emp_start),
    CHECK (NOT is_retired OR emp_end IS NOT NULL),
	FOREIGN KEY (bank_id) REFERENCES banking(bank_id) ON DELETE RESTRICT,
	FOREIGN KEY (contact_id) REFERENCES contact(contact_id) ON DELETE RESTRICT
);

CREATE TABLE office (
	emp_id INT,
	PRIMARY KEY (emp_id),
	FOREIGN KEY (emp_id) REFERENCES employee(emp_id) ON DELETE CASCADE
);

CREATE TABLE moderator (
	emp_id INT,
	PRIMARY KEY (emp_id),
	FOREIGN KEY (emp_id) REFERENCES employee(emp_id) ON DELETE CASCADE
);

CREATE TABLE m_mods_u (
	mod_id INT,
	time TIMESTAMPTZ,
	reason VARCHAR(80),
	emp_id INT,
	username VARCHAR(40),
	PRIMARY KEY (mod_id),
	FOREIGN KEY (emp_id) REFERENCES moderator(emp_id) ON DELETE RESTRICT,
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE RESTRICT
);

CREATE TABLE joins (
	username VARCHAR(40),
	community_id INT,
	PRIMARY KEY (username, community_id),
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE CASCADE,
	FOREIGN KEY (community_id) REFERENCES community(community_id) ON DELETE CASCADE
);

CREATE TABLE rates (
	username VARCHAR(40),
	post_id INT,
	rating INT,
	PRIMARY KEY (username, post_id),
    CHECK (rating BETWEEN 1 AND 5),
    FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES post(post_id) ON DELETE CASCADE
);

CREATE TABLE community_keyword (
	community_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (community_id, keyword),
	FOREIGN KEY (community_id) REFERENCES community(community_id) ON DELETE CASCADE
);

CREATE TABLE forum (
	forum_id INT,
	date_made TIMESTAMPTZ NOT NULL,
	title VARCHAR(40),
	username VARCHAR(40) NOT NULL,
	community_id INT NOT NULL,
	PRIMARY KEY (forum_id),
	FOREIGN KEY (username) REFERENCES app_user(username) ON DELETE RESTRICT,
	FOREIGN KEY (community_id) REFERENCES community(community_id) ON DELETE CASCADE 
);

CREATE TABLE forum_keyword (
	forum_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (forum_id, keyword),
	FOREIGN KEY (forum_id) REFERENCES forum(forum_id) ON DELETE CASCADE
);

CREATE TABLE post_keyword (
	post_id INT,
	keyword VARCHAR(40),
	PRIMARY KEY (post_id, keyword),
	FOREIGN KEY (post_id) REFERENCES post(post_id) ON DELETE CASCADE
);

-- Trigger

CREATE OR REPLACE FUNCTION office_mod_overlap()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    IF TG_TABLE_NAME = 'office' THEN
        IF EXISTS (SELECT 1 FROM moderator WHERE emp_id = NEW.emp_id) THEN
            RAISE EXCEPTION 'Employee % is already a moderator', NEW.emp_id;
        END IF;
    ELSE
        IF EXISTS (SELECT 1 FROM office WHERE emp_id = NEW.emp_id) THEN
            RAISE EXCEPTION 'Employee % is already office staff', NEW.emp_id;
        END IF;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER office_no_overlap
    BEFORE INSERT OR UPDATE ON office
    FOR EACH ROW EXECUTE FUNCTION office_mod_overlap();

CREATE TRIGGER mod_no_overlap
    BEFORE INSERT OR UPDATE ON moderator
    FOR EACH ROW EXECUTE FUNCTION office_mod_overlap();

-- Dataset

INSERT INTO banking
VALUES
    (1, '640454197', '043534355', 'Checking', 'PNC Bank'),
	(2, '404969793084', '091428471', 'Checking', 'US Bank'),
	(3, '462751285282194', '121332291', 'Checking', 'Wells Fargo'),
	(4, '2009418307462', '091135858', 'Checking', 'US Bank'),
	(5, '84064795376', '042406730', 'Checking', 'Fifth Third Bank'),
	(6, '46992913574637835', '042999030', 'Savings', 'Fifth Third Bank'),
	(7, '52684643975784041', '091279361', 'Savings', 'US Bank'),
	(8, '4351543792600', '043741449', 'Savings', 'PNC Bank'),
	(9, '944572494093178', '026932822', 'Savings', 'Bank of America'),
	(10, '0141680064984222', '021777859', 'Savings', 'Citibank'),
	(11, '545953824366', '322064245', 'Checking', 'Wells Fargo'),
    (12, '615135594076', '122150579', 'Savings', 'Citibank'),
    (13, '21055491', '093130411', 'Savings', 'Fifth Third Bank'),
    (14, '61504480396308', '059355609', 'Checking', 'Wells Fargo'),
    (15, '61111125', '023720794', 'Checking', 'Fifth Third Bank'),
    (16, '6593559271', '241241903', 'Checking', 'PNC Bank'),
    (17, '340962971953', '107012454', 'Savings', 'PNC Bank'),
    (18, '58792392518246392', '216208528', 'Savings', 'Fifth Third Bank'),
   	(19, '002553751666495', '270229734', 'Savings', 'Fifth Third Bank'),
    (20, '7727224665', '328023675', 'Savings', 'US Bank'),
    (21, '957981036821176', '106110739', 'Savings', 'PNC Bank'),
    (22, '78974088113', '320246939', 'Checking', 'PNC Bank'),
    (23, '54831547663146', '316624756', 'Checking', 'Wells Fargo'),
    (24, '46372431', '048511687', 'Savings', 'Fifth Third Bank'),
    (25, '50956870', '292328943', 'Savings', 'PNC Bank'),
    (26, '362634845', '035958716', 'Savings', 'US Bank'),
    (27, '6860165131', '287126040', 'Savings', 'Wells Fargo'),
    (28, '9091852720596', '244286240', 'Checking', 'Wells Fargo'),
    (29, '523746802356', '231686840', 'Savings', 'US Bank'),
    (30, '94565299', '117626144', 'Savings', 'PNC Bank'),
    (31, '1281436033638738', '034784923', 'Checking', 'US Bank'),
    (32, '1777309665916', '303069609', 'Checking', 'Fifth Third Bank'),
    (33, '444042599407760', '066285076', 'Checking', 'Bank of America'),
    (34, '95076433141', '319468702', 'Savings', 'Bank of America'),
    (35, '77551013759', '212874613', 'Savings', 'Bank of America'),
    (36, '677128339555952', '056251188', 'Checking', 'Wells Fargo'),
    (37, '3747292931', '122794977', 'Checking', 'Fifth Third Bank'),
    (38, '2372515168682', '126814691', 'Savings', 'Wells Fargo'),
    (39, '7396770041', '294974175', 'Savings', 'Wells Fargo'),
    (40, '99617706430', '029155046', 'Checking', 'Bank of America'),
	(41, '03162384893', '219590534', 'Checking', 'US Bank'),
    (42, '6679597784067063', '314287959', 'Checking', 'PNC Bank'),
    (43, '340465130', '273672016', 'Savings', 'Bank of America'),
    (44, '5557041381', '308355240', 'Savings', 'US Bank'),
    (45, '987500137', '293878104', 'Checking', 'PNC Bank'),
    (46, '765450039577', '277101907', 'Savings', 'US Bank'),
    (47, '90929464', '296418406', 'Checking', 'PNC Bank'),
    (48, '0403737652527109', '097185417', 'Checking', 'US Bank'),
    (49, '87006383377329479', '223385971', 'Checking', 'US Bank'),
    (50, '955088340685', '099009805', 'Savings', 'Citibank');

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
    (120, '3055550189', 'scamcallchessanalyzer@hotmail.com');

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
    (30, 'Sam Livingston', 907581294, '2016-07-11', '2022-01-28', TRUE, 140900, 30, 30);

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
    ('ScamCallChessAnalyzer', 'What a blunder telling the card PIN', '2025-02-13' , 50, 120);

INSERT INTO community
VALUES
    (1,  '2011-05-10', NULL, 'British Empire History',      'British_Empire'),
    (2,  '2012-03-05', NULL, 'Tank History Buffs',          'TanksExpert'),
    (3,  '2012-04-01', NULL, 'Conspiracy Corner',           'TruthSeekerTM'),
    (4,  '2012-05-20', NULL, 'Minecraft Builders',          'JeremyPlayz'),
    (5,  '2013-03-01', NULL, 'Chess Gambits',               'PythonGambit'),
    (6,  '2013-03-12', NULL, 'Cooking With Spam',           'CookingSPAMonCalls'),
    (7,  '2013-04-10', NULL, 'Rook Takes Queen',            'ChessLaRook'),
    (8,  '2013-09-10', NULL, 'Doom On Everything',          'xX_Doom_Xx'),
    (9,  '2014-12-01', NULL, 'Voice Actors Guild',          'FreddyGregVA'),
    (10, '2016-03-10', NULL, 'AI Against Scammers',         'AIAgainstScamsTwitchTV'),
    (11, '2016-05-02', NULL, 'Math Nerds',                  'MathNerd'),
    (12, '2016-06-01', NULL, 'Detroit Sports Fans',         'BaseballFan'),
    (13, '2017-09-01', NULL, 'Gen Z vs Gen X',              'xX_genz_Xx'),
    (14, '2020-04-15', NULL, 'Classical Music Lounge',      'BachMozart'),
    (15, '2021-03-02', NULL, 'Alien Disclosure',            'Aliens_Real'),
    (16, '2022-02-01', NULL, 'Star Trek Fans',              'BeamMeUpScotty'),
    (17, '2022-02-18', NULL, 'Motorcycle Garage',           'MotorBikes'),
    (18, '2022-07-04', NULL, 'Battle Royale Squad',         'SeeUInAFortNight'),
    (19, '2022-10-01', NULL, 'Cartoon Nostalgia',           'CartoonCallersTwitchTV'),
    (20, '2023-02-14', NULL, 'Scam Baiters United',         'Media_Trilogy'),
    (21, '2023-05-20', NULL, 'Tech Support Help Desk',      'HowDoILogOff'),
    (22, '2023-06-15', NULL, 'Card Game Strategy',          'Jacobinson'),
    (23, '2024-11-02', NULL, 'Movie Critics Corner',        'MoviesCritic'),
    (24, '2025-06-20', NULL, 'Medical Mysteries',           'Gregory_House'),
    (25, '2025-09-01', NULL, 'Whodunit Mystery Solvers',    'GreensSmith');

-- Office employees (every employee not a moderator)
INSERT INTO office
VALUES
    (1),
    (3),
    (7),
    (8),
    (10),
    (12),
    (15),
    (18),
    (20),
    (21),
    (22),
    (23),
    (24),
    (27),
    (28),
    (30);

-- Moderators
INSERT INTO moderator
VALUES
    (2),
    (4),
    (5),
    (6),
    (9),
    (11),
    (13),
    (14),
    (16),
    (17),
    (19),
    (25),
    (26),
    (29);

-- Community memberships (creator is always a member)
INSERT INTO joins
VALUES
    ('British_Empire', 1),
    ('Hudson_Bay_Company', 1),
    ('Frankreich', 1),
    ('GotOils_67', 1),
    ('TanksExpert', 1),
    ('Willson_Bay', 1),
    ('BackInMyDays', 1),
    ('NationalBobs', 1),
    ('TruthSeekerTM', 1),
    ('TanksExpert', 2),
    ('GotOils_67', 2),
    ('Frankreich', 2),
    ('British_Empire', 2),
    ('BackInMyDays', 2),
    ('xX_Doom_Xx', 2),
    ('TruthSeekerTM', 2),
    ('TruthSeekerTM', 3),
    ('FreeBirdTwitchTV', 3),
    ('Aliens_Real', 3),
    ('RadicalLarry', 3),
    ('HELP_ME', 3),
    ('Sarah_Harding', 3),
    ('NationalBobs', 3),
    ('ConsiergeSarah', 3),
    ('JeremyPlayz', 4),
    ('Jeremie67', 4),
    ('xX_chillguy_Xx', 4),
    ('tablet67', 4),
    ('AlphaBetSoup67', 4),
    ('ChatGPTFan67', 4),
    ('Name', 4),
    ('PythonGambit', 5),
    ('ChessLaRook', 5),
    ('MathNerd', 5),
    ('ScamCallChessAnalyzer', 5),
    ('Name', 5),
    ('Username', 5),
    ('BachMozart', 5),
    ('DetectiveCrabtree', 5),
    ('CookingSPAMonCalls', 6),
    ('PeterPizzaTime', 6),
    ('Sarah_Harding', 6),
    ('ConsiergeSarah', 6),
    ('ScottMichael', 6),
    ('xX_chillguy_Xx', 6),
    ('GeneralSpamious', 6),
    ('CallMeAZoo', 6),
    ('ChessLaRook', 7),
    ('PythonGambit', 7),
    ('MathNerd', 7),
    ('Username67', 7),
    ('qwerty', 7),
    ('ScamCallChessAnalyzer', 7),
    ('xX_Doom_Xx', 8),
    ('xX_Sonic_Xx', 8),
    ('tablet67', 8),
    ('HowDoILogOff', 8),
    ('ChatGPTFan67', 8),
    ('qwerty', 8),
    ('67alpha67', 8),
    ('JeremyPlayz', 8),
    ('FreddyGregVA', 9),
    ('SarahBayVA', 9),
    ('DawnBakerVA', 9),
    ('JediAnakinVA', 9),
    ('MoviesCritic', 9),
    ('KevinBaconClub', 9),
    ('CartoonCallersTwitchTV', 9),
    ('AIAgainstScamsTwitchTV', 10),
    ('Media_Trilogy', 10),
    ('WastingScammersMoneyInc', 10),
    ('MikeMikeTwitchTV', 10),
    ('FreeBirdTwitchTV', 10),
    ('ViligantePranksterTwitchTV', 10),
    ('ScamCallChessAnalyzer', 10),
    ('GeneralSpamious', 10),
    ('ChatGPTFan67', 10),
    ('MathNerd', 11),
    ('PythonGambit', 11),
    ('ChessLaRook', 11),
    ('DetectiveCrabtree', 11),
    ('qwerty', 11),
    ('Username67', 11),
    ('ChatGPTFan67', 11),
    ('BaseballFan', 12),
    ('FootballWatcher', 12),
    ('Jeremie67', 12),
    ('ScottMichael', 12),
    ('CallMeAZoo', 12),
    ('MotorBikes', 12),
    ('DoctorApartment', 12),
    ('Marge_Philips', 12),
    ('xX_genz_Xx', 13),
    ('67alpha67', 13),
    ('tablet67', 13),
    ('BackInMyDays', 13),
    ('HowDoILogOff', 13),
    ('AntzInMyJeanz', 13),
    ('xX_Sonic_Xx', 13),
    ('Marge_Philips', 13),
    ('BachMozart', 14),
    ('BachMozartAlt', 14),
    ('LexicaFormat', 14),
    ('MathNerd', 14),
    ('SarahBayVA', 14),
    ('Aliens_Real', 15),
    ('TruthSeekerTM', 15),
    ('RadicalLarry', 15),
    ('FreeBirdTwitchTV', 15),
    ('HELP_ME', 15),
    ('BeamMeUpScotty', 15),
    ('DetectiveCrabtree', 15),
    ('BeamMeUpScotty', 16),
    ('Aliens_Real', 16),
    ('MoviesCritic', 16),
    ('KevinBaconClub', 16),
    ('JediAnakinVA', 16),
    ('RadicalLarry', 16),
    ('MotorBikes', 17),
    ('xX_chillguy_Xx', 17),
    ('PeterPizzaTime', 17),
    ('ScottMichael', 17),
    ('GotOils_67', 17),
    ('DetectiveCrabtree', 17),
    ('SeeUInAFortNight', 18),
    ('Jeremie67', 18),
    ('tablet67', 18),
    ('xX_genz_Xx', 18),
    ('ChillGuy', 18),
    ('AlphaBetSoup67', 18),
    ('67alpha67', 18),
    ('CartoonCallersTwitchTV', 19),
    ('WhoDidItBetterTwitchTV', 19),
    ('JeremyPlayz', 19),
    ('xX_Sonic_Xx', 19),
    ('AntzInMyJeanz', 19),
    ('BackInMyDays', 19),
    ('Marge_Philips', 19),
    ('Media_Trilogy', 20),
    ('WastingScammersMoneyInc', 20),
    ('MikeMikeTwitchTV', 20),
    ('ViligantePranksterTwitchTV', 20),
    ('AIAgainstScamsTwitchTV', 20),
    ('FreeBirdTwitchTV', 20),
    ('CookingSPAMonCalls', 20),
    ('GeneralSpamious', 20),
    ('CountTanner', 20),
    ('WhoDidItBetterTwitchTV', 20),
    ('HELP_ME', 20),
    ('sadguy', 20),
    ('HowDoILogOff', 21),
    ('xX_Doom_Xx', 21),
    ('BackInMyDays', 21),
    ('HELP_ME', 21),
    ('qwerty', 21),
    ('Marge_Philips', 21),
    ('tablet67', 21),
    ('Jacobinson', 22),
    ('ScottMichael', 22),
    ('DoctorApartment', 22),
    ('MathNerd', 22),
    ('KevinBaconClub', 22),
    ('Jacob_Livingston', 22),
    ('MoviesCritic', 23),
    ('KevinBaconClub', 23),
    ('JediAnakinVA', 23),
    ('SarahBayVA', 23),
    ('BeamMeUpScotty', 23),
    ('PepsiMan67', 23),
    ('sadguy', 23),
    ('Gregory_House', 23),
    ('Gregory_House', 24),
    ('DoctorApartment', 24),
    ('DetectiveCrabtree', 24),
    ('sadguy', 24),
    ('Jacob_Livingston', 24),
    ('GreensSmith', 24),
    ('GreensSmith', 25),
    ('DetectiveCrabtree', 25),
    ('WhoDidItBetterTwitchTV', 25),
    ('Gregory_House', 25),
    ('DoctorApartment', 25),
    ('Jacob_Livingston', 25),
    ('sadguy', 25);

INSERT INTO community_keyword
VALUES
    (1, 'empire'),
    (1, 'victorian'),
    (1, 'history'),
    (1, 'colonialism'),
    (2, 'tanks'),
    (2, 'ww1'),
    (2, 'ww2'),
    (2, 'armor'),
    (3, 'conspiracy'),
    (3, 'theories'),
    (3, 'declassified'),
    (3, 'truth'),
    (4, 'minecraft'),
    (4, 'redstone'),
    (4, 'builds'),
    (4, 'survival'),
    (5, 'chess'),
    (5, 'gambit'),
    (5, 'openings'),
    (5, 'strategy'),
    (6, 'cooking'),
    (6, 'recipes'),
    (6, 'spam'),
    (6, 'kitchen'),
    (7, 'chess'),
    (7, 'endgame'),
    (7, 'puzzles'),
    (7, 'rook'),
    (8, 'doom'),
    (8, 'retro'),
    (8, 'hacking'),
    (8, 'gaming'),
    (9, 'voice acting'),
    (9, 'auditions'),
    (9, 'animation'),
    (9, 'casting'),
    (10, 'scambaiting'),
    (10, 'ai'),
    (10, 'scammers'),
    (10, 'phone calls'),
    (11, 'math'),
    (11, 'proofs'),
    (11, 'puzzles'),
    (11, 'calculus'),
    (12, 'detroit'),
    (12, 'tigers'),
    (12, 'lions'),
    (12, 'sports'),
    (13, 'gen z'),
    (13, 'gen x'),
    (13, 'memes'),
    (13, 'slang'),
    (14, 'classical'),
    (14, 'symphony'),
    (14, 'bach'),
    (14, 'mozart'),
    (15, 'aliens'),
    (15, 'ufo'),
    (15, 'flight logs'),
    (15, 'disclosure'),
    (16, 'star trek'),
    (16, 'sci-fi'),
    (16, 'starfleet'),
    (16, 'episodes'),
    (17, 'motorcycles'),
    (17, 'repair'),
    (17, 'harley'),
    (17, 'touring'),
    (18, 'fortnite'),
    (18, 'battle royale'),
    (18, 'squads'),
    (18, 'gaming'),
    (19, 'cartoons'),
    (19, 'nostalgia'),
    (19, 'retro tv'),
    (19, 'animation'),
    (20, 'scambaiting'),
    (20, 'call logs'),
    (20, 'fraud'),
    (20, 'twitch'),
    (21, 'tech support'),
    (21, 'login'),
    (21, 'devices'),
    (21, 'troubleshooting'),
    (22, 'card games'),
    (22, 'decks'),
    (22, 'strategy'),
    (22, 'tournaments'),
    (23, 'movies'),
    (23, 'reviews'),
    (23, 'sequels'),
    (23, 'cinema'),
    (24, 'medicine'),
    (24, 'diagnosis'),
    (24, 'symptoms'),
    (24, 'cases'),
    (25, 'mystery'),
    (25, 'whodunit'),
    (25, 'clues'),
    (25, 'detectives');

INSERT INTO forum
VALUES
    (1, '2025-09-14', 'Was the Empire a Net Positive?', 'British_Empire', 1),
    (2, '2011-12-03', 'Best Books on Victorian Britain', 'Hudson_Bay_Company', 1),
    (3, '2018-05-09', 'WW1 vs WW2 Tank Design', 'TanksExpert', 2),
    (4, '2017-03-10', 'Most Underrated Tank of All Time', 'GotOils_67', 2),
    (5, '2015-05-22', 'Declassified Documents Megathread', 'TruthSeekerTM', 3),
    (6, '2026-10-20', 'Weekly Theory Discussion', 'FreeBirdTwitchTV', 3),
    (7, '2024-08-15', 'Show Off Your Builds', 'JeremyPlayz', 4),
    (8, '2025-08-20', 'Redstone Help and Tips', 'JeremyPlayz', 4),
    (9, '2022-08-20', 'Opening Theory Discussion', 'PythonGambit', 5),
    (10, '2013-11-03', 'Famous Gambits Breakdown', 'PythonGambit', 5),
    (11, '2015-04-21', 'Recipes Using Canned Meat', 'CookingSPAMonCalls', 6),
    (12, '2018-06-02', 'Kitchen Disasters Thread', 'ConsiergeSarah', 6),
    (13, '2024-08-12', 'Endgame Puzzles of the Week', 'ChessLaRook', 7),
    (14, '2015-06-02', 'Blunders We Regret', 'qwerty', 7),
    (15, '2026-04-15', 'Doom on Unusual Devices', 'xX_Doom_Xx', 8),
    (16, '2026-05-20', 'Hardware Hacking Tips', 'HowDoILogOff', 8),
    (17, '2024-05-01', 'Audition Tips and Tricks', 'FreddyGregVA', 9),
    (18, '2020-12-25', 'Best Voice Acting Performances', 'SarahBayVA', 9),
    (19, '2022-10-21', 'Best Scam Call Recordings', 'AIAgainstScamsTwitchTV', 10),
    (20, '2019-04-15', 'Using AI to Waste Scammer Time', 'FreeBirdTwitchTV', 10),
    (21, '2024-11-07', 'Favorite Unsolved Problems', 'MathNerd', 11),
    (22, '2018-02-17', 'Homework Help Thread', 'ChatGPTFan67', 11),
    (23, '2024-04-02', 'Game Day Predictions', 'BaseballFan', 12),
    (24, '2025-11-12', 'Best Detroit Teams Ever', 'DoctorApartment', 12),
    (25, '2020-10-16', 'Generational Humor Thread', 'xX_genz_Xx', 13),
    (26, '2021-05-28', 'Which Slang Is Worst?', 'tablet67', 13),
    (27, '2024-01-26', 'Favorite Symphonies', 'BachMozart', 14),
    (28, '2021-05-02', 'Composer Showdown', 'BachMozart', 14),
    (29, '2025-06-08', 'Flight Log Discussion', 'Aliens_Real', 15),
    (30, '2025-03-14', 'Sightings Reports', 'Aliens_Real', 15),
    (31, '2026-11-05', 'Best Episode Ranking', 'BeamMeUpScotty', 16),
    (32, '2026-06-24', 'Original Series vs Next Generation', 'MoviesCritic', 16),
    (33, '2023-08-16', 'Maintenance Tips', 'MotorBikes', 17),
    (34, '2026-03-26', 'Dream Bike Builds', 'MotorBikes', 17),
    (35, '2025-02-01', 'Squad Finder', 'SeeUInAFortNight', 18),
    (36, '2024-07-01', 'Season Update Discussion', 'ChillGuy', 18),
    (37, '2024-11-17', 'Saturday Morning Memories', 'CartoonCallersTwitchTV', 19),
    (38, '2025-11-07', 'Best Cartoon Theme Songs', 'CartoonCallersTwitchTV', 19),
    (39, '2024-10-09', 'Call Log Highlights', 'Media_Trilogy', 20),
    (40, '2025-12-22', 'Spotting a Scam in Seconds', 'HELP_ME', 20),
    (41, '2025-06-01', 'Common Login Problems', 'HowDoILogOff', 21),
    (42, '2024-06-19', 'How to Reset Your Device', 'qwerty', 21),
    (43, '2023-11-07', 'Deck Building Basics', 'Jacobinson', 22),
    (44, '2024-09-26', 'Tournament Recap Thread', 'Jacobinson', 22),
    (45, '2025-08-28', 'Movies of the Month', 'MoviesCritic', 23),
    (46, '2025-07-01', 'Worst Sequels Ever Made', 'KevinBaconClub', 23),
    (47, '2025-10-04', 'Strange Case Files', 'Gregory_House', 24),
    (48, '2026-04-06', 'Symptom Puzzle of the Week', 'sadguy', 24),
    (49, '2026-04-24', 'Whodunit of the Week', 'GreensSmith', 25),
    (50, '2026-05-24', 'Clue Sharing Thread', 'Jacob_Livingston', 25);

INSERT INTO forum_keyword
VALUES
    (1, 'colonialism'),
    (1, 'history'),
    (1, 'victorian'),
    (2, 'british'),
    (2, 'victorian'),
    (3, 'armor'),
    (3, 'military'),
    (3, 'tanks'),
    (4, 'armor'),
    (4, 'ww1'),
    (5, 'conspiracy'),
    (6, 'declassified'),
    (6, 'theories'),
    (6, 'truth'),
    (7, 'minecraft'),
    (7, 'survival'),
    (8, 'minecraft'),
    (8, 'mods'),
    (8, 'redstone'),
    (9, 'chess'),
    (9, 'openings'),
    (9, 'strategy'),
    (10, 'gambit'),
    (11, 'kitchen'),
    (11, 'meals'),
    (11, 'recipes'),
    (12, 'spam'),
    (13, 'chess'),
    (13, 'endgame'),
    (14, 'blunders'),
    (14, 'chess'),
    (15, 'hardware'),
    (16, 'doom'),
    (17, 'auditions'),
    (18, 'casting'),
    (18, 'studio'),
    (19, 'phone calls'),
    (20, 'ai'),
    (21, 'calculus'),
    (21, 'math'),
    (22, 'calculus'),
    (22, 'puzzles'),
    (23, 'betting'),
    (23, 'sports'),
    (24, 'tigers'),
    (25, 'gen x'),
    (25, 'gen z'),
    (26, 'gen z'),
    (26, 'humor'),
    (26, 'memes'),
    (27, 'classical'),
    (27, 'composers'),
    (28, 'classical'),
    (28, 'mozart'),
    (28, 'symphony'),
    (29, 'aliens'),
    (29, 'military'),
    (29, 'ufo'),
    (30, 'aliens'),
    (30, 'disclosure'),
    (30, 'ufo'),
    (31, 'tv'),
    (32, 'tv'),
    (33, 'garage'),
    (33, 'motorcycles'),
    (33, 'repair'),
    (34, 'garage'),
    (34, 'harley'),
    (34, 'repair'),
    (35, 'squads'),
    (36, 'squads'),
    (37, 'nostalgia'),
    (37, 'retro tv'),
    (38, 'cartoons'),
    (38, 'retro tv'),
    (39, 'twitch'),
    (40, 'scambaiting'),
    (40, 'scammers'),
    (40, 'twitch'),
    (41, 'devices'),
    (41, 'login'),
    (41, 'tech support'),
    (42, 'login'),
    (42, 'tech support'),
    (43, 'decks'),
    (43, 'strategy'),
    (44, 'gameplay'),
    (44, 'strategy'),
    (45, 'movies'),
    (45, 'ratings'),
    (45, 'sequels'),
    (46, 'cinema'),
    (46, 'movies'),
    (46, 'sequels'),
    (47, 'doctors'),
    (47, 'medicine'),
    (48, 'cases'),
    (48, 'diagnosis'),
    (48, 'doctors'),
    (49, 'puzzles'),
    (49, 'whodunit'),
    (50, 'clues'),
    (50, 'puzzles'),
    (50, 'whodunit');

INSERT INTO post
VALUES
    (1, '2013-08-28', 'xX_chillguy_Xx', 4),
    (2, '2015-03-16', 'xX_Doom_Xx', 2),
    (3, '2015-10-01', 'JeremyPlayz', 8),
    (4, '2017-03-07', 'Name', 5),
    (5, '2017-11-20', 'MathNerd', 7),
    (6, '2017-12-24', 'xX_chillguy_Xx', 6),
    (7, '2019-03-04', 'qwerty', 11),
    (8, '2019-05-05', 'Willson_Bay', 1),
    (9, '2020-01-20', 'xX_Sonic_Xx', 13),
    (10, '2020-04-10', 'Marge_Philips', 13),
    (11, '2020-09-22', 'qwerty', 7),
    (12, '2020-11-11', '67alpha67', 8),
    (13, '2020-12-23', '67alpha67', 13),
    (14, '2021-01-31', 'ConsiergeSarah', 3),
    (15, '2021-03-11', 'TruthSeekerTM', 15),
    (16, '2021-08-08', 'qwerty', 11),
    (17, '2022-03-07', 'Username', 5),
    (18, '2022-06-06', 'Aliens_Real', 16),
    (19, '2022-07-15', 'SarahBayVA', 14),
    (20, '2022-08-05', 'GotOils_67', 17),
    (21, '2022-09-21', 'Username67', 7),
    (22, '2022-09-25', 'BeamMeUpScotty', 16),
    (23, '2022-11-29', '67alpha67', 18),
    (24, '2022-12-07', 'CallMeAZoo', 6),
    (25, '2022-12-30', 'SarahBayVA', 9),
    (26, '2023-03-25', '67alpha67', 18),
    (27, '2023-05-03', 'CartoonCallersTwitchTV', 9),
    (28, '2023-08-27', 'BachMozart', 14),
    (29, '2023-09-11', 'AntzInMyJeanz', 19),
    (30, '2024-02-11', 'HowDoILogOff', 8),
    (31, '2024-04-07', 'CountTanner', 20),
    (32, '2024-04-17', 'FootballWatcher', 12),
    (33, '2024-04-29', 'CookingSPAMonCalls', 20),
    (34, '2024-05-19', 'Jeremie67', 4),
    (35, '2024-09-24', 'ScottMichael', 22),
    (36, '2024-11-16', 'SarahBayVA', 23),
    (37, '2025-01-05', 'BackInMyDays', 2),
    (38, '2025-03-11', 'Media_Trilogy', 10),
    (39, '2025-05-14', 'Jacobinson', 22),
    (40, '2025-06-05', 'BackInMyDays', 2),
    (41, '2025-06-29', 'Marge_Philips', 21),
    (42, '2025-07-05', '67alpha67', 18),
    (43, '2025-08-28', 'MoviesCritic', 16),
    (44, '2025-09-07', 'CallMeAZoo', 12),
    (45, '2025-10-05', 'ChatGPTFan67', 4),
    (46, '2025-10-14', 'WhoDidItBetterTwitchTV', 25),
    (47, '2025-11-18', 'PythonGambit', 7),
    (48, '2025-12-02', 'Jeremie67', 4),
    (49, '2025-12-02', 'LexicaFormat', 14),
    (50, '2025-12-06', 'qwerty', 21),
    (51, '2026-01-02', 'qwerty', 11),
    (52, '2026-02-16', 'Gregory_House', 24),
    (53, '2026-03-02', 'MoviesCritic', 16),
    (54, '2026-04-03', 'MotorBikes', 17),
    (55, '2026-04-17', 'BackInMyDays', 21),
    (56, '2026-07-04', 'SarahBayVA', 23),
    (57, '2026-07-04', 'GreensSmith', 24),
    (58, '2026-07-12', 'BachMozartAlt', 14),
    (59, '2026-07-17', 'CountTanner', 20),
    (60, '2026-09-20', 'BackInMyDays', 19),
    (61, '2026-10-10', 'HELP_ME', 21),
    (62, '2026-10-23', 'ScamCallChessAnalyzer', 10),
    (63, '2026-11-05', 'HELP_ME', 3),
    (64, '2026-11-15', '67alpha67', 8),
    (65, '2026-11-19', 'RadicalLarry', 15),
    (66, '2026-11-22', 'GreensSmith', 25),
    (67, '2026-12-01', 'GotOils_67', 1);

INSERT INTO post_keyword
VALUES
    (1, 'builds'),
    (1, 'redstone'),
    (1, 'survival'),
    (2, 'tanks'),
    (3, 'doom'),
    (3, 'gaming'),
    (3, 'hacking'),
    (4, 'openings'),
    (5, 'puzzles'),
    (6, 'kitchen'),
    (7, 'calculus'),
    (7, 'logic'),
    (7, 'math'),
    (8, 'victorian'),
    (9, 'gen z'),
    (9, 'memes'),
    (9, 'slang'),
    (10, 'gen x'),
    (10, 'gen z'),
    (10, 'slang'),
    (11, 'puzzles'),
    (12, 'doom'),
    (12, 'hacking'),
    (13, 'gen x'),
    (14, 'conspiracy'),
    (14, 'declassified'),
    (14, 'truth'),
    (15, 'military'),
    (15, 'ufo'),
    (16, 'proofs'),
    (17, 'strategy'),
    (18, 'sci-fi'),
    (19, 'bach'),
    (19, 'composers'),
    (19, 'mozart'),
    (20, 'harley'),
    (20, 'motorcycles'),
    (20, 'repair'),
    (21, 'blunders'),
    (21, 'chess'),
    (21, 'rook'),
    (22, 'sci-fi'),
    (22, 'tv'),
    (23, 'skins'),
    (23, 'squads'),
    (24, 'recipes'),
    (25, 'auditions'),
    (26, 'skins'),
    (26, 'squads'),
    (27, 'animation'),
    (28, 'composers'),
    (28, 'mozart'),
    (29, 'cartoons'),
    (29, 'retro tv'),
    (29, 'theme songs'),
    (30, 'hacking'),
    (31, 'scammers'),
    (32, 'betting'),
    (32, 'detroit'),
    (33, 'fraud'),
    (33, 'scammers'),
    (33, 'twitch'),
    (34, 'minecraft'),
    (34, 'survival'),
    (35, 'decks'),
    (35, 'gameplay'),
    (36, 'cinema'),
    (36, 'movies'),
    (37, 'military'),
    (38, 'ai'),
    (38, 'fraud'),
    (38, 'scammers'),
    (39, 'strategy'),
    (40, 'military'),
    (40, 'tanks'),
    (40, 'ww2'),
    (41, 'devices'),
    (41, 'passwords'),
    (42, 'battle royale'),
    (42, 'gaming'),
    (42, 'squads'),
    (43, 'sci-fi'),
    (43, 'star trek'),
    (43, 'starfleet'),
    (44, 'sports'),
    (44, 'tigers'),
    (45, 'builds'),
    (45, 'mods'),
    (45, 'redstone'),
    (46, 'clues'),
    (46, 'mystery'),
    (46, 'whodunit'),
    (47, 'rook'),
    (48, 'builds'),
    (48, 'mods'),
    (48, 'redstone'),
    (49, 'mozart'),
    (49, 'symphony'),
    (50, 'devices'),
    (50, 'login'),
    (50, 'troubleshooting'),
    (51, 'puzzles'),
    (52, 'doctors'),
    (52, 'medicine'),
    (52, 'symptoms'),
    (53, 'starfleet'),
    (54, 'repair'),
    (55, 'tech support'),
    (56, 'reviews'),
    (57, 'doctors'),
    (57, 'medicine'),
    (58, 'mozart'),
    (58, 'symphony'),
    (59, 'call logs'),
    (59, 'scammers'),
    (59, 'twitch'),
    (60, 'nostalgia'),
    (61, 'login'),
    (61, 'passwords'),
    (61, 'tech support'),
    (62, 'ai'),
    (63, 'conspiracy'),
    (63, 'cover-up'),
    (63, 'truth'),
    (64, 'doom'),
    (64, 'hardware'),
    (64, 'retro'),
    (65, 'disclosure'),
    (66, 'clues'),
    (66, 'puzzles'),
    (66, 'whodunit'),
    (67, 'british'),
    (67, 'colonialism'),
    (67, 'history');

INSERT INTO rates
VALUES
    ('AlphaBetSoup67', 1, 3),
    ('ChatGPTFan67', 1, 4),
    ('JeremyPlayz', 1, 3),
    ('British_Empire', 2, 1),
    ('Frankreich', 2, 3),
    ('GotOils_67', 2, 3),
    ('TruthSeekerTM', 2, 3),
    ('ChatGPTFan67', 3, 5),
    ('qwerty', 3, 4),
    ('xX_Doom_Xx', 3, 3),
    ('ChessLaRook', 5, 4),
    ('PythonGambit', 5, 4),
    ('qwerty', 5, 3),
    ('ConsiergeSarah', 6, 5),
    ('CookingSPAMonCalls', 6, 1),
    ('PeterPizzaTime', 6, 5),
    ('Sarah_Harding', 6, 3),
    ('ChatGPTFan67', 7, 4),
    ('MathNerd', 7, 3),
    ('PythonGambit', 7, 3),
    ('GotOils_67', 8, 4),
    ('Hudson_Bay_Company', 8, 5),
    ('TruthSeekerTM', 8, 5),
    ('67alpha67', 9, 1),
    ('AntzInMyJeanz', 9, 4),
    ('xX_genz_Xx', 9, 2),
    ('67alpha67', 10, 5),
    ('AntzInMyJeanz', 10, 3),
    ('tablet67', 10, 3),
    ('ChessLaRook', 11, 4),
    ('MathNerd', 11, 5),
    ('PythonGambit', 11, 1),
    ('xX_Doom_Xx', 12, 4),
    ('xX_Sonic_Xx', 12, 5),
    ('TruthSeekerTM', 14, 5),
    ('Aliens_Real', 15, 2),
    ('FreeBirdTwitchTV', 15, 4),
    ('ChatGPTFan67', 16, 4),
    ('ChessLaRook', 16, 5),
    ('MathNerd', 16, 2),
    ('PythonGambit', 16, 2),
    ('MathNerd', 17, 2),
    ('BachMozartAlt', 19, 2),
    ('MathNerd', 19, 5),
    ('MotorBikes', 20, 4),
    ('PeterPizzaTime', 20, 4),
    ('ScottMichael', 20, 1),
    ('xX_chillguy_Xx', 20, 5),
    ('ChessLaRook', 21, 4),
    ('MathNerd', 21, 1),
    ('Aliens_Real', 22, 4),
    ('KevinBaconClub', 22, 5),
    ('RadicalLarry', 22, 5),
    ('xX_genz_Xx', 23, 2),
    ('ConsiergeSarah', 24, 3),
    ('Sarah_Harding', 24, 5),
    ('ScottMichael', 24, 4),
    ('xX_chillguy_Xx', 24, 4),
    ('FreddyGregVA', 25, 3),
    ('Jeremie67', 26, 4),
    ('tablet67', 26, 1),
    ('xX_genz_Xx', 26, 3),
    ('KevinBaconClub', 27, 5),
    ('SarahBayVA', 27, 3),
    ('MathNerd', 28, 5),
    ('SarahBayVA', 28, 3),
    ('ChatGPTFan67', 30, 4),
    ('JeremyPlayz', 30, 4),
    ('xX_Doom_Xx', 30, 5),
    ('xX_Sonic_Xx', 30, 4),
    ('GeneralSpamious', 31, 3),
    ('HELP_ME', 31, 3),
    ('Media_Trilogy', 31, 4),
    ('CallMeAZoo', 32, 4),
    ('Jeremie67', 32, 4),
    ('Marge_Philips', 32, 3),
    ('ScottMichael', 32, 5),
    ('FreeBirdTwitchTV', 33, 2),
    ('GeneralSpamious', 33, 2),
    ('Jacobinson', 35, 4),
    ('KevinBaconClub', 35, 3),
    ('MathNerd', 35, 5),
    ('BeamMeUpScotty', 36, 1),
    ('JediAnakinVA', 36, 3),
    ('KevinBaconClub', 36, 4),
    ('MoviesCritic', 36, 2),
    ('TanksExpert', 37, 4),
    ('TruthSeekerTM', 37, 4),
    ('ChatGPTFan67', 38, 2),
    ('British_Empire', 40, 5),
    ('Frankreich', 40, 3),
    ('GotOils_67', 40, 5),
    ('xX_Doom_Xx', 40, 3),
    ('BeamMeUpScotty', 43, 1),
    ('JediAnakinVA', 43, 4),
    ('KevinBaconClub', 43, 2),
    ('BaseballFan', 44, 4),
    ('DoctorApartment', 44, 4),
    ('FootballWatcher', 44, 4),
    ('Jeremie67', 44, 4),
    ('AlphaBetSoup67', 45, 3),
    ('Jeremie67', 45, 4),
    ('Name', 45, 5),
    ('tablet67', 45, 5),
    ('DetectiveCrabtree', 46, 1),
    ('DoctorApartment', 46, 2),
    ('GreensSmith', 46, 4),
    ('Gregory_House', 46, 2),
    ('AlphaBetSoup67', 48, 3),
    ('ChatGPTFan67', 48, 3),
    ('Name', 48, 5),
    ('BachMozart', 49, 5),
    ('MathNerd', 49, 5),
    ('SarahBayVA', 49, 4),
    ('HELP_ME', 50, 2),
    ('ChatGPTFan67', 51, 2),
    ('DetectiveCrabtree', 52, 1),
    ('DoctorApartment', 52, 5),
    ('Aliens_Real', 53, 4),
    ('BeamMeUpScotty', 53, 3),
    ('KevinBaconClub', 53, 3),
    ('RadicalLarry', 53, 4),
    ('DetectiveCrabtree', 54, 5),
    ('GotOils_67', 54, 5),
    ('ScottMichael', 54, 1),
    ('xX_chillguy_Xx', 54, 4),
    ('tablet67', 55, 5),
    ('JediAnakinVA', 56, 4),
    ('MoviesCritic', 56, 2),
    ('PepsiMan67', 56, 5),
    ('sadguy', 56, 4),
    ('DoctorApartment', 57, 4),
    ('sadguy', 57, 4),
    ('CookingSPAMonCalls', 59, 2),
    ('FreeBirdTwitchTV', 59, 3),
    ('sadguy', 59, 2),
    ('AntzInMyJeanz', 60, 4),
    ('Marge_Philips', 60, 5),
    ('xX_Sonic_Xx', 60, 4),
    ('BackInMyDays', 61, 2),
    ('tablet67', 61, 5),
    ('ChatGPTFan67', 62, 4),
    ('GeneralSpamious', 62, 3),
    ('Media_Trilogy', 62, 2),
    ('MikeMikeTwitchTV', 62, 5),
    ('tablet67', 64, 4),
    ('DetectiveCrabtree', 65, 5),
    ('HELP_ME', 65, 2),
    ('DetectiveCrabtree', 66, 5),
    ('Gregory_House', 66, 4),
    ('Jacob_Livingston', 66, 5),
    ('sadguy', 66, 1),
    ('BackInMyDays', 67, 5),
    ('Hudson_Bay_Company', 67, 4),
    ('TruthSeekerTM', 67, 4);

-- ad_total = ads purchased, ad_ran = ads shown so far; NULL post_id = order not yet assigned to a post
INSERT INTO ad_order
VALUES
    (1, 2500, 2500, 'Dannys_Tractors_N_Supplies', 40),
    (2, 5000, 5000, 'Dannys_Tractors_N_Supplies', 20),
    (3, 10000, 10000, 'Official_Burger_Hub', 24),
    (4, 1000, 600, 'Official_Burger_Hub', 44),
    (5, 500, 500, 'Official_Soda_Hub', 26),
    (6, 2500, 2000, 'Official_Soda_Hub', 42),
    (7, 500, 400, 'Pop_Mountain_Official', 13),
    (8, 10000, 0, 'Pop_Mountain_Official', NULL),
    (9, 10000, 6000, 'Patricks_Grills_Store', 32),
    (10, 5000, 0, 'Patricks_Grills_Store', NULL),
    (11, 10000, 8000, 'Larrys_EFixer_Verified', 55),
    (12, 2500, 2500, 'Larrys_EFixer_Verified', 64),
    (13, 5000, 3000, 'Big_Hats_Store', 56),
    (14, 1000, 0, 'Big_Hats_Store', NULL),
    (15, 10000, 6000, 'Patriot_Clothing_Official', 67),
    (16, 5000, 4000, 'Patriot_Clothing_Official', 37),
    (17, 5000, 5000, 'FutureAI_Verified', 61),
    (18, 1000, 400, 'FutureAI_Verified', 41),
    (19, 1000, 400, 'Big_Als_Official_AI', 51),
    (20, 5000, 5000, 'Big_Als_Official_AI', 38);

-- Moderator actions (each falls inside the moderator's employment dates)
INSERT INTO m_mods_u
VALUES
    (1, '2018-09-12 14:05:00', 'Spamming links across multiple communities', 2, 'xX_chillguy_Xx'),
    (2, '2018-11-03 21:17:00', 'Harassing another user in comments', 13, 'TruthSeekerTM'),
    (3, '2019-05-22 09:41:00', 'Posting misleading medical claims', 16, 'TruthSeekerTM'),
    (4, '2020-02-11 12:30:00', 'Repeated off-topic posting', 4, 'FootballWatcher'),
    (5, '2020-11-27 23:44:00', 'Trolling in the Detroit sports community', 19, 'FootballWatcher'),
    (6, '2020-12-18 10:12:00', 'Impersonating another user', 9, 'WhoStoleUsername'),
    (7, '2021-01-14 16:52:00', 'Ban evasion using an alternate account', 26, 'BachMozartAlt'),
    (8, '2021-03-05 08:15:00', 'Sharing personal information of another user', 25, '67alpha67'),
    (9, '2021-04-19 13:27:00', 'Posting unmarked advertisements', 26, 'iLoveAds'),
    (10, '2021-12-09 20:03:00', 'Hate speech in a forum thread', 5, 'xX_genz_Xx'),
    (11, '2022-02-14 11:58:00', 'Spamming a video game giveaway link', 14, 'tablet67'),
    (12, '2022-05-30 15:36:00', 'Doxxing threat toward a community member', 4, 'Hudson_Bay_Company'),
    (13, '2022-09-02 10:21:00', 'Repeatedly posting unverified claims', 11, 'FreeBirdTwitchTV'),
    (14, '2022-11-16 19:48:00', 'Fake giveaway scam post', 16, 'RadicalLarry'),
    (15, '2023-03-08 07:55:00', 'Excessive self-promotion', 19, 'AnnoyingDuck'),
    (16, '2023-06-21 14:12:00', 'Spam comments on a Scam Baiters thread', 17, 'GeneralSpamious'),
    (17, '2023-08-25 22:30:00', 'Posting copyrighted content', 29, 'JeremyPlayz'),
    (18, '2024-01-17 17:44:00', 'Harassment of a content creator', 29, 'Frankreich'),
    (19, '2024-03-12 15:20:00', 'Rude behavior in a chess thread', 6, 'xX_Sonic_Xx'),
    (20, '2024-04-02 09:05:00', 'Repeated rule violations after warning', 11, 'Name'),
    (21, '2024-12-05 12:40:00', 'Impersonating a verified advertiser', 13, 'ChillGuy'),
    (22, '2025-02-22 20:15:00', 'Brigading another community', 5, 'BackInMyDays'),
    (23, '2025-09-14 11:02:00', 'Spoilers posted without a spoiler tag', 4, 'MoviesCritic'),
    (24, '2025-12-01 18:26:00', 'Suspicious account activity and spam', 17, 'PepsiMan67'),
    (25, '2026-03-19 13:58:00', 'Harassment in the Medical Mysteries community', 9, 'Jacob_Livingston'),
    (26, '2026-08-07 10:10:00', 'Posting links to phishing websites', 29, 'sadguy');

-- Indexing

-- Shows all the mod logs for the user ‘FootballWatcher’, only 2 of 26 rows
CREATE INDEX idx_m_mods_u ON m_mods_u (username);
EXPLAIN SELECT * FROM m_mods_u WHERE username = 'FootballWatcher';

-- Shows the average rating of post_id 53, only four rows
CREATE INDEX idx_rates ON rates (post_id);
EXPLAIN SELECT AVG(rating) AS avg_rating FROM rates WHERE post_id = 53;

-- Shows all the community_ids that has the keyword 'puzzles', very few rows
CREATE INDEX idx_community_keyword ON community_keyword (keyword);
EXPLAIN SELECT community_id FROM community_keyword WHERE keyword = 'puzzles';

-- Shows all the forum_ids that has the keyword 'puzzles', very few rows
CREATE INDEX idx_forum_keyword ON forum_keyword (keyword);
EXPLAIN SELECT forum_id FROM forum_keyword WHERE keyword = 'puzzles';

-- Shows all the post_ids that has the keyword 'puzzles', very few rows
CREATE INDEX idx_post_keyword ON post_keyword (keyword);
EXPLAIN SELECT post_id FROM post_keyword WHERE keyword = 'puzzles';

-- Shows all the post_ids that are in community_id 7, only 4 rows
CREATE INDEX idx_post_community ON post (community_id);
EXPLAIN SELECT post_id FROM post WHERE community_id = 7;

-- Queries

-- How many employees are working at the company?
SELECT COUNT(*) AS total_emp
FROM employee
WHERE emp_end IS NULL;

-- How much of the expenses is the employees’ salary?
SELECT SUM(salary) AS total_salary
FROM employee;

-- What is the average salary of the employees?
SELECT AVG(salary) AS avg_salary
FROM employee;

-- How much of the expenses is office employees’ salary?
SELECT SUM(salary) AS total_salary
FROM employee
WHERE emp_id IN (SELECT emp_id FROM office);

-- What is the average salary of the office employees?
SELECT AVG(salary) AS avg_salary
FROM employee
WHERE emp_id IN (SELECT emp_id FROM office);

-- How much of the expenses is the moderators' salary?
SELECT SUM(salary) AS total_salary
FROM employee
WHERE emp_id IN (SELECT emp_id FROM moderator);

-- What is the average salary of the moderators?
SELECT AVG(salary) AS avg_salary
FROM employee
WHERE emp_id IN (SELECT emp_id FROM moderator);

-- Which employees were hired within the last year?
SELECT emp_id
FROM employee
WHERE emp_start >= '2025-12-11 11:00:00';

-- Which employees are working at the company the longest?
SELECT emp_id
FROM employee
WHERE emp_end IS NULL
ORDER BY emp_start ASC;

-- How popular are the banks among the employees?
SELECT bank_name, COUNT(bank_id)
FROM banking
WHERE bank_id IN (SELECT bank_id FROM employee)
GROUP BY bank_name;

-- How popular are the account types from each bank among the employees?
SELECT bank_name, acc_type, COUNT(bank_id)
FROM banking
WHERE bank_id IN (SELECT bank_id FROM employee)
GROUP BY bank_name, acc_type;

-- Which moderators have moderated the most?
SELECT e.name, COUNT(m.mod_id) as total_modded
FROM employee e
JOIN m_mods_u m ON m.emp_id = e.emp_id
GROUP BY e.emp_id, e.name
ORDER BY total_modded DESC, e.name;

-- Which users have been moderated the most?
SELECT username, COUNT(mod_id) AS total_modded
FROM m_mods_u
GROUP BY username
ORDER BY total_modded DESC;

-- Which community has the most users, and who created it?
SELECT c.name, c.username AS creator, COUNT(j.username) AS total_users
FROM community c
JOIN joins j ON j.community_id = c.community_id
GROUP BY c.community_id, c.name, c.username
ORDER BY total_users DESC, c.name
LIMIT 1;

-- What are the most popular topics among the communities?
SELECT keyword, COUNT(keyword) AS total
FROM community_keyword
GROUP BY keyword
ORDER BY total DESC;

-- What are the most popular topics among the forums from the community ‘Minecraft Builders’?
SELECT keyword, COUNT(keyword) AS total
FROM forum_keyword
WHERE EXISTS (
	SELECT 1
	FROM forum
	WHERE forum.forum_id = forum_keyword.forum_id AND EXISTS (
        SELECT 1
        FROM community
        WHERE forum.community_id = community.community_id AND
        community.name = 'Minecraft Builders'
        )
)
GROUP BY keyword
ORDER BY total DESC;

-- What are the top rated posts of at least 4 stars?
SELECT post_id, AVG(rating) AS avg_rating
FROM rates
GROUP BY post_id
HAVING AVG(rating) >= 4
ORDER BY avg_rating DESC;

-- What users have at least one post with 4 stars?
SELECT DISTINCT username
FROM post
WHERE EXISTS (
    SELECT 1
    FROM rates
    WHERE post.post_id = rates.post_id
    GROUP BY post_id
    HAVING AVG(rating) >= 4
);

-- What ads still need to be run?
SELECT ord_id
FROM ad_order
WHERE ad_total > ad_ran;

-- What ads are fulfilled on their orders?
SELECT ord_id
FROM ad_order
WHERE ad_total = ad_ran;

-- What is the ranking of most ads purchased to least among the advertisers?
SELECT username, SUM(ad_total) AS total_purchased
FROM ad_order
GROUP BY username
ORDER BY total_purchased DESC;

-- Which communities have an above average post rating?
SELECT c.name, ROUND(AVG(r.rating), 2) AS avg_rating, COUNT(r.rating) AS num_ratings
FROM community c
JOIN post p ON p.community_id = c.community_id
JOIN rates r ON r.post_id = p.post_id
GROUP BY c.community_id, c.name
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM rates)
ORDER BY avg_rating DESC;

-- Find 'Football Watcher's moderation incidents
SELECT m.time, e.name AS moderator, m.reason
FROM m_mods_u m
JOIN employee e ON e.emp_id = m.emp_id
WHERE m.username = 'FootballWatcher'
ORDER BY m.time;

-- How many members in communities with the keyword 'puzzles'?
SELECT c.name, c.username AS creator, COUNT(j.username) AS members
FROM community c
JOIN community_keyword k ON k.community_id = c.community_id
JOIN joins j ON j.community_id = c.community_id
WHERE k.keyword = 'puzzles'
GROUP BY c.community_id, c.name, c.username
ORDER BY members DESC;