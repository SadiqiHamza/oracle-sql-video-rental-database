/*---------------------------------------------------------------
PROJECT: OracleFlix Video Rental Database

AUTHOR: Sadiqi Hamza

DESCRIPTION:
This project demonstrates the design and implementation of a
relational database using Oracle SQL. It includes table creation,
primary and foreign keys, check constraints, sequences,
and sample data for a video rental management system.

TECHNOLOGIES:
- Oracle SQL
- VS code

CREATED:
July 2026
----------------------------------------------------------------*/
--------------------------------------------------------------------------------------------------
--- CREATE TABLES (6 CREATE statements)
--------------------------------------------------------------------------------------------------
CREATE TABLE CUSTOMER (
    CUSTOMER_ID NUMBER(10) NOT NULL ENABLE,
    LAST_NAME VARCHAR2(25) NOT NULL ENABLE,
    FIRST_NAME VARCHAR2(25) NOT NULL ENABLE,
    HOME_PHONE VARCHAR2(12) NOT NULL ENABLE,
    ADDRESS VARCHAR2(100) NOT NULL ENABLE,
    CITY VARCHAR2(30) NOT NULL ENABLE,
    STATE VARCHAR2(2) NOT NULL ENABLE,
    EMAIL VARCHAR2(25),
    CELL_PHONE VARCHAR2(12)
);
CREATE TABLE ACTORS (
    ACTOR_ID NUMBER(10) NOT NULL ENABLE,
    STAGE_NAME VARCHAR2(40) NOT NULL ENABLE,
    FIRST_NAME VARCHAR2(25) NOT NULL ENABLE,
    LAST_NAME VARCHAR2(25) NOT NULL ENABLE,
    BIRTH_DATE DATE NOT NULL ENABLE
);
CREATE TABLE MOVIES (
    TITLE_ID NUMBER(10) NOT NULL ENABLE,
    TITLE VARCHAR2(60) NOT NULL ENABLE,
    DESCRIPTION VARCHAR2(400) NOT NULL ENABLE,
    RATING VARCHAR2(4),
    CATEGORY VARCHAR2(20),
    RELEASE_DATE DATE NOT NULL ENABLE
);
CREATE TABLE STAR_BILLINGS (
    ACTOR_ID NUMBER(10) NOT NULL ENABLE,
    TITLE_ID NUMBER(10) NOT NULL ENABLE,
    "COMMENTS" VARCHAR2(40)
);
CREATE TABLE MEDIA (
    MEDIA_ID NUMBER(10) NOT NULL ENABLE,
    FORMAT VARCHAR2(3) NOT NULL ENABLE,
    TITLE_ID NUMBER(10) NOT NULL ENABLE
);
CREATE TABLE RENTAL_HISTORY (
    MEDIA_ID NUMBER(10) NOT NULL ENABLE,
    RENTAL_DATE DATE DEFAULT SYSDATE NOT NULL ENABLE,
    CUSTOMER_ID NUMBER(10) NOT NULL ENABLE,
    RETURN_DATE DATE
);
----------------------------------------------------------------------------------------------------------
--- ALTER TABLES (11 ALTER TABLE STATEMENTS)
----------------------------------------------------------------------------------------------------------
--- ADD PRIMARY KEY CONSTRAINT
ALTER TABLE CUSTOMER ADD CONSTRAINT PK_CUSTOMER PRIMARY KEY (CUSTOMER_ID) ENABLE;
ALTER TABLE ACTORS ADD CONSTRAINT PK_ACTORS PRIMARY KEY (ACTOR_ID) ENABLE;
ALTER TABLE MOVIES ADD CONSTRAINT PK_MOVIES PRIMARY KEY (TITLE_ID) ENABLE;
ALTER TABLE STAR_BILLINGS ADD CONSTRAINT PK_STAR_BILLINGS PRIMARY KEY (ACTOR_ID, TITLE_ID) ENABLE;
ALTER TABLE MEDIA ADD CONSTRAINT PK_MEDIA PRIMARY KEY (MEDIA_ID) ENABLE;
ALTER TABLE RENTAL_HISTORY ADD CONSTRAINT PK_RENTAL_HISTORY PRIMARY KEY (MEDIA_ID, RENTAL_DATE) ENABLE;

--- ADD FOREIGN KEY CONSTRAINT
ALTER TABLE MEDIA ADD CONSTRAINT FK_MEDIA_MOVIES FOREIGN KEY (TITLE_ID) REFERENCES MOVIES (TITLE_ID) ENABLE;
ALTER TABLE RENTAL_HISTORY ADD CONSTRAINT FK_RENTAL_HISTORY_MEDIA FOREIGN KEY (MEDIA_ID) REFERENCES MEDIA (MEDIA_ID) ENABLE;
ALTER TABLE RENTAL_HISTORY ADD CONSTRAINT FK_RENTAL_HISTORY_CUSTOMERS FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMER (CUSTOMER_ID) ENABLE;
ALTER TABLE STAR_BILLINGS ADD CONSTRAINT FK_STAR_BILLINGS_ACTOR FOREIGN KEY (ACTOR_ID) REFERENCES ACTORS(ACTOR_ID) ENABLE;
ALTER TABLE STAR_BILLINGS ADD CONSTRAINT FK_STAR_BILLINGS_MOVIE FOREIGN KEY (TITLE_ID) REFERENCES MOVIES(TITLE_ID) ENABLE;
--- ADD CHECK CONSTRAINT
ALTER TABLE MOVIES ADD CONSTRAINT MOVIES_RATING_CK CHECK (RATING IN ('G', 'PG', 'R', 'PG13'));
ALTER TABLE MOVIES ADD CONSTRAINT MOVIES_CATEGORY_CK CHECK (CATEGORY IN ('DRAMA', 'COMEDY', 'ACTION', 'CHILD', 'SCIFI', 'DOCUMENTARY'));

--- ADD SEQUENCE
CREATE SEQUENCE CUSTOMER_SEQ START WITH 101 INCREMENT BY 1;
CREATE SEQUENCE ACTORS_SEQ START WITH 1001 INCREMENT BY 1;
CREATE SEQUENCE MOVIES_SEQ START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE MEDIA_SEQ START WITH 91 INCREMENT BY 1;

--- INSERT STATEMENTS (6 INSERT statements)
--- INSERT INTO CUSTOMER ---
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Palombo', 'Lisa', '716-270-2669', '123 Main St', 'Buffalo', 'NY', 'palombo@ecc.edu', '716-555-1212');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Danella', 'Plaunch', '313-475-9235', '25 GATEWATER ROAD', 'Dearborn', 'MI', 'dplaunch0@ifeng.com', '336-703-8967');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Wendeline', 'Marshalleck', '501-745-2786', 'Pz de San NicolÃ¡s, 4', 'North Little Rock', 'AR', 'wmarshalleck1@upenn.edu', '713-741-3651');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Odille', 'Laise', '415-510-3647', 'P.O. BOX 130', 'San Francisco', 'CA', 'olaise2@homestead.com', '617-707-8079');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Elonore', 'Bartzen', '415-561-7129', 'Niederland, 103', 'San Francisco', 'CA', 'ebartzen3@instagram.com', '404-564-1023');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Reece', 'Burel', '501-997-0751', '3829 VETERANS HWY', 'Little Rock', 'AR', 'rburel4@goodreads.com', '915-225-8856');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Drucill', 'Raveau', '951-355-9492', 'The Icon Vienna (Turm, 24) Wiedner GÃ¼rtel 13', 'Moreno Valley', 'CA', 'draveau5@ind.co.uk', '254-618-7216');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Udale', 'Machel', '970-803-4919', 'PO BOX 27025', 'Greeley', 'CO', 'umachel6@zimbio.com', '907-247-1371');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Zonnya', 'Goldes', '520-108-3048', 'Rosenheimer StraÃŸe 1', 'Tucson', 'AZ', 'zgoldes7@ask.com', '574-891-7959');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Calli', 'Mintrim', '480-256-3807', 'BelgiÃ«lei, 49-53', 'Scottsdale', 'AZ', 'cmintrim8@technorati.com', '786-479-4335');
INSERT INTO CUSTOMER (CUSTOMER_ID, LAST_NAME, FIRST_NAME, HOME_PHONE, ADDRESS, CITY, STATE, EMAIL, CELL_PHONE) 
    VALUES (CUSTOMER_SEQ.NEXTVAL, 'Nikki', 'Addeycott', '317-163-6385', 'VIA BRA, 15', 'Indianapolis', 'IN', 'naddeycott9@boston.com', '786-391-1133');
--- INSERT INTO ACTORS ---
INSERT INTO actors (actor_id, stage_name, first_name, last_name, birth_date)
    VALUES (actors_seq.NEXTVAL, 'Denzel Washington', 'Denzel', 'Washington', DATE '1954-12-28');
INSERT INTO actors (actor_id, stage_name, first_name, last_name, birth_date)
    VALUES (actors_seq.NEXTVAL, 'Tom Hanks', 'Tom', 'Hanks', DATE '1956-07-09');
INSERT INTO actors (actor_id, stage_name, first_name, last_name, birth_date)
    VALUES (actors_seq.NEXTVAL, 'Heath Ledger', 'Heath', 'Ledger', DATE '1979-04-04');
INSERT INTO actors (actor_id, stage_name, first_name, last_name, birth_date)
    VALUES (actors_seq.NEXTVAL, 'Scarlett Johansson', 'Scarlett', 'Johansson', DATE '1984-11-22');

--- INSERT INTO MOVIES ---
INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Remember the Titans',
'The true story of a newly appointed African-American coach and his high school team on their first season as a racially integrated unit.',
'PG',
'DRAMA',
DATE '2000-09-29');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'The Dark Knight',
'Batman faces the Joker, a criminal mastermind who throws Gotham City into chaos.',
'PG13',
'ACTION',
DATE '2008-07-18');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Toy Story',
'A cowboy doll feels threatened when a new spaceman toy becomes the favorite.',
'G',
'CHILD',
DATE '1995-11-22');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Interstellar',
'A team of astronauts travels through a wormhole in search of a new home for humanity.',
'PG13',
'SCIFI',
DATE '2014-11-07');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Finding Nemo',
'A timid clownfish searches across the ocean to rescue his son.',
'G',
'CHILD',
DATE '2003-05-30');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Forrest Gump',
'The life story of a kind-hearted man who witnesses several historic events.',
'PG13',
'DRAMA',
DATE '1994-07-06');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'The Hangover',
'Three friends wake up after a bachelor party with no memory of the previous night.',
'R',
'COMEDY',
DATE '2009-06-05');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Apollo 11',
'A documentary featuring restored footage of the first Moon landing mission.',
'G',
'DOCUMENTARY',
DATE '2019-03-01');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'The Matrix',
'A computer hacker discovers that reality is a simulation controlled by machines.',
'R',
'SCIFI',
DATE '1999-03-31');

INSERT INTO movies (title_id, title, description, rating, category, release_date)
VALUES (MOVIES_SEQ.NEXTVAL,
'Home Alone',
'A young boy must defend his house after being accidentally left behind.',
'PG',
'COMEDY',
DATE '1990-11-16');
--- INSERT INTO STAR_BILLINGS ---
INSERT INTO star_billings (actor_id, title_id, "COMMENTS")
    VALUES (1001, 1, 'Lead role');
INSERT INTO star_billings (actor_id, title_id, "COMMENTS")
    VALUES (1002, 6, 'Lead role');
INSERT INTO star_billings (actor_id, title_id, "COMMENTS")
    VALUES (1003, 2, 'Lead role');
INSERT INTO star_billings (actor_id, title_id, "COMMENTS")
    VALUES (1004, 4, 'Lead role');
--- INSERT INTO MEDIA ---
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'DVD', 1);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'DVD', 2);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'VHS', 3);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'VHS', 4);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'VHS', 5);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'DVD', 6);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'VHS', 7);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'DVD', 8);
INSERT INTO media (media_id, format, title_id)
    VALUES (media_seq.NEXTVAL, 'VHS', 9);
--- INSERT INTO RENTAL_HISTORY ---
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (91, DATE '2026-06-01', 101, DATE '2026-06-10');
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (92, DATE '2026-06-05', 102, DATE '2026-06-15');
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (93, DATE '2026-06-10', 103, DATE '2026-06-20');
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (94, DATE '2026-06-15', 104, DATE '2026-06-25');
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (95, DATE '2026-06-20', 105, DATE '2026-06-30');
INSERT INTO rental_history (media_id, rental_date, customer_id, return_date)
    VALUES (96, DATE '2026-06-25', 106, DATE '2026-07-05');

/*
CREATE TABLE STAR_BILLINGS (
    ACTOR_ID NUMBER(10) NOT NULL,
    TITLE_ID NUMBER(10) NOT NULL,
    "COMMENTS" VARCHAR2(40),

    CONSTRAINT STAR_BILLINGS_PK
        PRIMARY KEY (ACTOR_ID, TITLE_ID),

    CONSTRAINT STAR_BILLINGS_ACTOR_FK
        FOREIGN KEY (ACTOR_ID)
        REFERENCES ACTORS (ACTOR_ID),

    CONSTRAINT STAR_BILLINGS_TITLE_FK
        FOREIGN KEY (TITLE_ID)
        REFERENCES MOVIES (TITLE_ID)
);
*/