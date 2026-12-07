CREATE TABLE banking (
    bank_id INT,
    acc_num INT,
    routing_num INT,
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
