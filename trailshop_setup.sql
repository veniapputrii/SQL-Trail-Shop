-- TrailShop practice database (SQLite).
-- WARNING: running this script resets these practice tables.
PRAGMA foreign_keys = ON;
BEGIN;
DROP TABLE IF EXISTS order_line;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS sales_rep;

CREATE TABLE sales_rep (
    rep_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    city TEXT NOT NULL,
    commission_rate REAL NOT NULL
);

CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    city TEXT NOT NULL,
    email TEXT,
    balance NUMERIC NOT NULL,
    credit_limit NUMERIC NOT NULL,
    rep_id INTEGER REFERENCES sales_rep(rep_id)
);

CREATE TABLE product (
    product_id TEXT PRIMARY KEY NOT NULL,
    product_name TEXT NOT NULL,
    description TEXT,
    category TEXT NOT NULL,
    stock_quantity INTEGER NOT NULL CHECK(stock_quantity >= 0),
    location TEXT NOT NULL,
    price NUMERIC NOT NULL CHECK(price >= 0)
);

CREATE TABLE sales_order (
    order_id INTEGER PRIMARY KEY,
    order_date TEXT NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customer(customer_id)
);

CREATE TABLE order_line (
    order_id INTEGER NOT NULL REFERENCES sales_order(order_id),
    product_id TEXT NOT NULL REFERENCES product(product_id),
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    unit_price NUMERIC NOT NULL CHECK(unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO sales_rep VALUES
(10,'Anna','Miller','Budapest',0.05),
(15,'Daniel','Brown','Budapest',0.06),
(20,'Maya','Wilson','Pecs',0.04),
(25,'Leo','Garcia','Gyor',0.07),
(30,'Emma','Clark','Debrecen',0.05);

INSERT INTO customer VALUES
(101,'Sarah','Baker','Budapest','sarah@example.com',200.50,1000,10),
(102,'James','Stone','Gyor','james@example.com',1300,1000,15),
(103,'Sofia','Reed','Pecs',NULL,80,500,20),
(104,'Adam','Hill','Budapest','adam@example.com',0,1500,10),
(105,'Nina','King','Szeged','nina@example.com',450,500,25),
(106,'Samuel','Woods','Budapest','samuel@example.com',750,1000,15),
(107,'Lily','Scott','Gyor',NULL,125,750,20),
(108,'Oliver','Green','Pecs','oliver@example.com',1100,1000,10),
(109,'Amelia','Young','Szeged','amelia@example.com',50,500,25),
(110,'Sophie','Turner','Budapest','sophie@example.com',300,1500,15),
(111,'Noah','Hall','Gyor','noah@example.com',0,750,20),
(112,'Eva','Martin','Pecs',NULL,25,500,NULL),
(113,'Ben','White','Budapest','ben@example.com',100,750,10),
(114,'Zoe','Lee','Szeged','zoe@example.com',600,500,25),
(115,'Lucas','Walker','Budapest',NULL,0,1000,15);

INSERT INTO product VALUES
('P01','Daypack','Small hiking backpack','BAG',25,'A1',59.90),
('P02','Expedition pack','Large hiking backpack','BAG',10,'A1',129.90),
('P03','Waist pack','Small waist bag','BAG',30,'A2',24.50),
('P04','Tent Solo','Small one-person tent','CAMP',12,'B1',149.90),
('P05','Tent Duo','Two-person tent','CAMP',8,'B1',219.00),
('P06','Sleeping bag','Three-season sleeping bag','CAMP',20,'B2',89.50),
('P07','Camp chair','Folding outdoor chair','CAMP',35,'B2',39.90),
('P08','Water bottle','Small stainless steel bottle','GEAR',45,'C1',18.50),
('P09','Compass','Pocket navigation compass','GEAR',50,'C1',12.00),
('P10','Headlamp','Rechargeable headlamp','GEAR',22,'C2',34.90),
('P11','Rain jacket','Waterproof hiking jacket','CLOTH',15,'D1',79.90),
('P12','Hiking socks','Merino wool socks','CLOTH',60,'D1',12.00),
('P13','Trail trousers','Lightweight trousers','CLOTH',19,'D2',64.90),
('P14','Travel pouch',NULL,'BAG',5,'A2',16.90),
('P15','Camping mat','Insulated sleeping mat','CAMP',0,'B2',54.90),
('P16','Trekking poles','Adjustable walking poles','GEAR',30,'C2',49.90),
('P17','Sun hat','Lightweight sun hat','CLOTH',40,'D2',22.50),
('P18','Repair kit',NULL,'GEAR',7,'C2',15.90),
('P19','Travel mug','Small insulated mug','GEAR',28,'C1',19.90),
('P20','Dry bag','Waterproof storage bag','BAG',18,'A2',27.50);

INSERT INTO sales_order VALUES
(1001,'2026-10-01',101),(1002,'2026-10-01',102),
(1003,'2026-10-02',103),(1004,'2026-10-03',104),
(1005,'2026-10-04',105),(1006,'2026-10-05',106),
(1007,'2026-10-05',101),(1008,'2026-10-05',101),
(1009,'2026-10-07',107),(1010,'2026-10-08',108),
(1011,'2026-10-09',109),(1012,'2026-10-10',110),
(1013,'2026-10-11',102),(1014,'2026-10-12',103),
(1015,'2026-10-13',111),(1016,'2026-10-14',106),
(1017,'2026-10-15',104),(1018,'2026-10-18',114),
(1019,'2026-10-20',105),(1020,'2026-10-21',108),
(1021,'2026-10-23',113),(1022,'2026-10-25',110),
(1023,'2026-10-26',101),(1024,'2026-10-30',112);

INSERT INTO order_line VALUES
(1001,'P01',1,59.90),(1001,'P08',2,18.50),
(1002,'P05',2,219),(1002,'P06',2,89.50),
(1003,'P09',1,12),(1003,'P12',3,12),
(1004,'P04',1,139.90),(1004,'P10',1,34.90),
(1005,'P07',4,39.90),(1005,'P19',2,19.90),
(1006,'P02',1,129.90),(1006,'P16',2,49.90),
(1007,'P04',1,149.90),(1007,'P08',1,18.50),
(1008,'P03',2,24.50),
(1009,'P11',1,79.90),(1009,'P12',2,12),
(1010,'P05',3,219),(1010,'P07',2,39.90),
(1011,'P08',1,18.50),(1011,'P19',1,19.90),
(1012,'P13',2,64.90),(1012,'P17',1,22.50),
(1013,'P04',1,149.90),(1013,'P06',1,89.50),
(1014,'P01',1,59.90),(1014,'P09',2,12),
(1015,'P14',1,16.90),
(1016,'P02',2,119.90),(1016,'P10',2,34.90),
(1017,'P06',1,89.50),(1017,'P15',1,54.90),
(1018,'P11',2,79.90),(1018,'P13',2,64.90),
(1019,'P07',2,39.90),(1019,'P16',1,49.90),
(1020,'P05',1,219),(1020,'P15',2,54.90),
(1021,'P03',1,24.50),(1021,'P20',2,27.50),
(1022,'P17',2,22.50),(1022,'P08',3,17.50),
(1023,'P12',4,12),(1023,'P06',1,89.50),
(1024,'P09',1,12);
COMMIT;
