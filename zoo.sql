--
-- Selected TOC Entries:
--
--
-- TOC Entry ID 1 (OID 0)
--
-- Name: zookeeper Type: DATABASE Owner: djb
--

CREATE DATABASE zookeeper;

\c zookeeper \\

--
-- TOC Entry ID 2 (OID 24752)
--
-- Name: animal Type: TABLE Owner: djb
--

CREATE TABLE "animal" (
	"name" character varying(15),
	"species" character varying(15),
	"cageid" character(4),
	"animalid" character(5) NOT NULL,
	Constraint "animal_pkey" Primary Key ("animalid")
);

--
-- TOC Entry ID 3 (OID 24756)
--
-- Name: cage Type: TABLE Owner: djb
--

CREATE TABLE "cage" (
	"cageid" character(4) NOT NULL,
	"type" character varying(10),
	"capacity" smallint,
	"location" character(2),
	Constraint "cage_pkey" Primary Key ("cageid")
);

--
-- TOC Entry ID 4 (OID 24760)
--
-- Name: rations Type: TABLE Owner: djb
--

CREATE TABLE "rations" (
	"animalid" character(5),
	"foodtype" character(4),
	"amount" smallint,
	"amt_units" character varying(5),
	"frequency" smallint,
	"freq_unit" character varying(5)
);

--
-- TOC Entry ID 5 (OID 24762)
--
-- Name: food Type: TABLE Owner: djb
--

CREATE TABLE "food" (
	"foodtype" character(4) NOT NULL,
	"food" character varying(12),
	Constraint "food_pkey" Primary Key ("foodtype")
);


CREATE TABLE naturalenemy (
	species1 character varying(15),
	species2 character varying(15),
	Primary Key (species1, species2)
);

CREATE TABLE enemy (
	animal1 character varying(5),
	animal2 character varying(5),
	Primary Key (animal1, animal2),
        FOREIGN KEY (animal1) REFERENCES animal(animalid),
        FOREIGN KEY (animal2) REFERENCES animal(animalid)
);



--
-- Data for TOC Entry ID 9 (OID 24752)
--
-- Name: animal Type: TABLE DATA Owner: djb
--

INSERT INTO "animal" VALUES ('Fru Fru','monkey','P002','3498 ');
INSERT INTO "animal" VALUES ('Babar','elephant','E001','3450 ');
INSERT INTO "animal" VALUES ('Celeste','elephant','E001','3452 ');
INSERT INTO "animal" VALUES ('Artur','elephant','E001','3455 ');
INSERT INTO "animal" VALUES ('Sally','monkey','P001','4336 ');
INSERT INTO "animal" VALUES ('Spuds','monkey','P001','4894 ');
INSERT INTO "animal" VALUES ('Swinger','monkey','P002','2856 ');
INSERT INTO "animal" VALUES ('Happy','panda','X001','2847 ');
INSERT INTO "animal" VALUES ('Chatter','parrot','A001','8483 ');
INSERT INTO "animal" VALUES ('Lanky','stork','A002','7379 ');
INSERT INTO "animal" VALUES ('Stripes','zebra','OP01','8498 ');
INSERT INTO "animal" VALUES ('Tallone','giraffe','OP01','8848 ');
INSERT INTO "animal" VALUES ('Twotall','giraffe','OP01','7492 ');
INSERT INTO "animal" VALUES ('Gossip','parrot','A001','9834 ');
INSERT INTO "animal" VALUES ('Furball','tiger','L001','1863 ');
INSERT INTO "animal" VALUES ('Stripes','tiger','L001','9839 ');
INSERT INTO "animal" VALUES ('Leo','lion','L002','3894 ');
INSERT INTO "animal" VALUES ('Bouncy','kangaroo','OP01','3848 ');
INSERT INTO "animal" VALUES ('Boozer','kangaroo','OP01','8939 ');
INSERT INTO "animal" VALUES ('Flappy','pelican','A002','4883 ');
INSERT INTO "animal" VALUES ('Joy','panda','X001','8899 ');
INSERT INTO "animal" VALUES ('Slurpy','anteater','OP01','8393 ');
INSERT INTO "animal" VALUES ('Tony','tiger','L001','2899 ');
INSERT INTO "animal" VALUES ('Sally','tiger','L001','9490 ');
INSERT INTO "animal" VALUES ('Squeezer','snake','R001','7838 ');
--
-- Data for TOC Entry ID 10 (OID 24756)
--
-- Name: cage Type: TABLE DATA Owner: djb
--


INSERT INTO "cage" VALUES ('P001','primate',12,'A2');
INSERT INTO "cage" VALUES ('P002','primate',20,'A4');
INSERT INTO "cage" VALUES ('E001','elephant',8,'A6');
INSERT INTO "cage" VALUES ('OP01','openprarie',25,'J1');
INSERT INTO "cage" VALUES ('A001','aviary',35,'F4');
INSERT INTO "cage" VALUES ('A002','aviary',45,'F6');
INSERT INTO "cage" VALUES ('W001','pool',23,'E6');
INSERT INTO "cage" VALUES ('W002','pool',32,'E8');
INSERT INTO "cage" VALUES ('W003','pool',12,'E7');
INSERT INTO "cage" VALUES ('L001','large cats',6,'C2');
INSERT INTO "cage" VALUES ('L002','large cats',6,'C3');
INSERT INTO "cage" VALUES ('L003','large cats',6,'C4');
INSERT INTO "cage" VALUES ('S001','small anim',4,'D1');
INSERT INTO "cage" VALUES ('S002','small anim',4,'D1');
INSERT INTO "cage" VALUES ('S003','small anim',4,'D1');
INSERT INTO "cage" VALUES ('R001','reptile',4,'G4');
--
-- Data for TOC Entry ID 11 (OID 24760)
--
-- Name: rations Type: TABLE DATA Owner: djb
--


INSERT INTO "rations" VALUES ('3498 ','BANA',3,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3455 ','NUTS',10,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3455 ','VEGG',20,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3450 ','NUTS',10,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3450 ','VEGG',20,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3450 ','HAY ',100,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3452 ','HAY ',100,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3452 ','NUTS',10,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('3452 ','VEGG',20,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('9490 ','BEFR',2,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('2899 ','BEFR',2,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('8393 ','ANTS',10,'ltr.',1,'day');
INSERT INTO "rations" VALUES ('8899 ','EUCL',5,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('4883 ','FISH',4,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('7838 ','MICE',3,'ea.',1,'wk.');
INSERT INTO "rations" VALUES ('7838 ','RATS',1,'ea.',2,'wk.');
INSERT INTO "rations" VALUES ('4884 ','WPLN',3,'lbs.',1,'wk.');
INSERT INTO "rations" VALUES ('1863 ','BEFR',3,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('2847 ','EUCL',3,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('4336 ','BANA',2,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('4336 ','NUTS',1,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('4336 ','CHWM',2,'cups',1,'day');
INSERT INTO "rations" VALUES ('2856 ','CHWM',2,'cups',1,'day');
INSERT INTO "rations" VALUES ('2856 ','BANA',1,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('2856 ','NUTS',2,'lbs.',1,'day');
INSERT INTO "rations" VALUES ('8483 ','NUTS',2,'cups',1,'day');
INSERT INTO "rations" VALUES ('8483 ','SEED',2,'cups',1,'day');
--
-- Data for TOC Entry ID 12 (OID 24762)
--
-- Name: food Type: TABLE DATA Owner: djb
--


INSERT INTO "food" VALUES ('BANA','bananas');
INSERT INTO "food" VALUES ('BEFR','raw beef');
INSERT INTO "food" VALUES ('BEFC','cooked beef');
INSERT INTO "food" VALUES ('WATR','water');
INSERT INTO "food" VALUES ('MILC','cow''s milk');
INSERT INTO "food" VALUES ('APPL','apples');
INSERT INTO "food" VALUES ('VEGG','vegetables');
INSERT INTO "food" VALUES ('HAY ','hay');
INSERT INTO "food" VALUES ('GRAS','grass');
INSERT INTO "food" VALUES ('NUTS','nuts');
INSERT INTO "food" VALUES ('WORM','worms');
INSERT INTO "food" VALUES ('SEED','seeds');
INSERT INTO "food" VALUES ('CHWM','monkey chow');
INSERT INTO "food" VALUES ('CHWH','horse chow');
INSERT INTO "food" VALUES ('CHWR','rabbit chow');
INSERT INTO "food" VALUES ('CHKF','chicken feed');
INSERT INTO "food" VALUES ('WPLN','water plant');
INSERT INTO "food" VALUES ('SNDW','sandwich');
INSERT INTO "food" VALUES ('ANTS','ants');
INSERT INTO "food" VALUES ('MICE','mouse / mice');
INSERT INTO "food" VALUES ('RATS','rats');
INSERT INTO "food" VALUES ('BAMB','bamboo');
INSERT INTO "food" VALUES ('EUCL','eucalyptus');
INSERT INTO "food" VALUES ('FISH','fish');
--
-- TOC Entry ID 6 (OID 24755)
--
-- Name: "animal_animalid_key" Type: INDEX Owner: djb
--

CREATE UNIQUE INDEX animal_animalid_key ON animal USING btree (animalid);

--
-- TOC Entry ID 7 (OID 24758)
--
-- Name: "cage_cageid_key" Type: INDEX Owner: djb
--

CREATE UNIQUE INDEX cage_cageid_key ON cage USING btree (cageid);

--
-- TOC Entry ID 8 (OID 24764)
--
-- Name: "food_foodtype_key" Type: INDEX Owner: djb
--

CREATE UNIQUE INDEX food_foodtype_key ON food USING btree (foodtype);

INSERT INTO "naturalenemy" VALUES ('tiger','elephant');
INSERT INTO "naturalenemy" VALUES ('tiger','zebra');
INSERT INTO "naturalenemy" VALUES ('lion','elephant');
INSERT INTO "naturalenemy" VALUES ('lion','zebra');

INSERT INTO "enemy" VALUES ('4894','2856');

