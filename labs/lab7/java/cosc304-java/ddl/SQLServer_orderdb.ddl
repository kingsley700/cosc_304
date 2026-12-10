IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'orders')
BEGIN
  CREATE DATABASE orders;
END;
go

USE orders;
go

DROP TABLE IF EXISTS review;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS productinventory;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS orderproduct;
DROP TABLE IF EXISTS incart;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS category;
DROP TABLE IF EXISTS ordersummary;
DROP TABLE IF EXISTS paymentmethod;
DROP TABLE IF EXISTS customer;
go

CREATE TABLE customer (
    customerId          INT IDENTITY,
    firstName           VARCHAR(40),
    lastName            VARCHAR(40),
    email               VARCHAR(50),
    phonenum            VARCHAR(20),
    address             VARCHAR(50),
    city                VARCHAR(40),
    state               VARCHAR(20),
    postalCode          VARCHAR(20),
    country             VARCHAR(40),
    userid              VARCHAR(20),
    password            VARCHAR(30),
    PRIMARY KEY (customerId)
);

CREATE TABLE paymentmethod (
    paymentMethodId     INT IDENTITY,
    paymentType         VARCHAR(20),
    paymentNumber       VARCHAR(30),
    paymentExpiryDate   DATE,
    customerId          INT,
    PRIMARY KEY (paymentMethodId),
    FOREIGN KEY (customerId) REFERENCES customer(customerid)
        ON UPDATE CASCADE ON DELETE CASCADE 
);

CREATE TABLE ordersummary (
    orderId             INT IDENTITY,
    orderDate           DATETIME,
    totalAmount         DECIMAL(10,2),
    shiptoAddress       VARCHAR(50),
    shiptoCity          VARCHAR(40),
    shiptoState         VARCHAR(20),
    shiptoPostalCode    VARCHAR(20),
    shiptoCountry       VARCHAR(40),
    customerId          INT,
    PRIMARY KEY (orderId),
    FOREIGN KEY (customerId) REFERENCES customer(customerid)
        ON UPDATE CASCADE ON DELETE CASCADE 
);

CREATE TABLE category (
    categoryId          INT IDENTITY,
    categoryName        VARCHAR(50),    
    PRIMARY KEY (categoryId)
);

CREATE TABLE product (
    productId           INT IDENTITY,
    productName         VARCHAR(40),
    productPrice        DECIMAL(10,2),
    productImageURL     VARCHAR(100),
    productImage        VARBINARY(MAX),
    productDesc         VARCHAR(1000),
    categoryId          INT,
    PRIMARY KEY (productId),
    FOREIGN KEY (categoryId) REFERENCES category(categoryId)
);

CREATE TABLE orderproduct (
    orderId             INT,
    productId           INT,
    quantity            INT,
    price               DECIMAL(10,2),  
    PRIMARY KEY (orderId, productId),
    FOREIGN KEY (orderId) REFERENCES ordersummary(orderId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE incart (
    orderId             INT,
    customerId          INT,
    productId           INT,
    quantity            INT,
    price               DECIMAL(10,2),
    PRIMARY KEY (orderId, productId),
    FOREIGN KEY (orderId) REFERENCES ordersummary(orderId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (customerId) REFERENCES customer(customerId)
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE warehouse (
    warehouseId         INT IDENTITY,
    warehouseName       VARCHAR(30),    
    PRIMARY KEY (warehouseId)
);

CREATE TABLE shipment (
    shipmentId          INT IDENTITY,
    shipmentDate        DATETIME,   
    shipmentDesc        VARCHAR(100),   
    warehouseId         INT, 
    PRIMARY KEY (shipmentId),
    FOREIGN KEY (warehouseId) REFERENCES warehouse(warehouseId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE productinventory ( 
    productId           INT,
    warehouseId         INT,
    quantity            INT,
    price               DECIMAL(10,2),  
    PRIMARY KEY (productId, warehouseId),   
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE NO ACTION,
    FOREIGN KEY (warehouseId) REFERENCES warehouse(warehouseId)
        ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE review (
    reviewId            INT IDENTITY,
    reviewRating        INT NOT NULL,
    reviewDate          DATETIME NOT NULL DEFAULT GETDATE(),   
    customerId          INT NOT NULL,
    productId           INT NOT NULL,
    reviewComment       VARCHAR(1000),
    verified            BIT NOT NULL DEFAULT 0,
    PRIMARY KEY (reviewId),
    FOREIGN KEY (customerId) REFERENCES customer(customerId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (productId) REFERENCES product(productId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO category(categoryName) 
VALUES 
    ('Breakfast'),
    ('Beef'),
    ('Chicken'),
    ('Sandwiches & Wraps'),
    ('Snacks & Sides'),
    ('Deserts & Shakes'),
    ('Beverages'),
    ('Cafe');

INSERT INTO product(productName, categoryId, productDesc)
VALUES
    ('Egg Bacon Lettuce Breakfast Wrap', 1, 'Egg, bacon, lettuce, tomato, cheese and crispy potato in a soft tortilla.'),
    ('Egg and Cheese Breakfast Muffin', 1, 'Egg and cheese served on a toasted breakfast muffin.'),
    ('Sausage and Egg Breakfast Muffin', 1, 'Sausage and egg served on a toasted breakfast muffin.'),
    ('Breakfast Burrito', 1, 'Egg and breakfast filling wrapped in a flour tortilla.'),
    ('Hash Brown', 1, 'Crispy shredded potato patty.'),
    ('Hotcakes with Syrup', 1, 'Stack of hotcakes served with syrup and butter.'),

    ('Classic Beef Burger', 2, 'Beef patty served on a bun with standard toppings.'),
    ('Cheeseburger', 2, 'Beef patty with cheese on a bun.'),
    ('Double Cheeseburger', 2, 'Two beef patties with cheese on a bun.'),
    ('Quarter Pound Beef Cheeseburger', 2, 'Beef patty with cheese and standard toppings.'),

    ('Crispy Chicken Sandwich', 3, 'Breaded chicken breast served on a bun.'),
    ('Spicy Crispy Chicken Sandwich', 3, 'Spiced breaded chicken breast served on a bun.'),
    ('Chicken Nuggets (6 pieces)', 3, 'Six bite-sized pieces of breaded chicken.'),
    ('Grilled Chicken Sandwich', 3, 'Grilled chicken breast served on a bun.'),
    ('Junior Chicken Burger', 3, 'Small breaded chicken sandwich.'),

    ('Fish Fillet Sandwich', 4, 'Breaded fish fillet served on a bun.'),
    ('Double Fish Fillet Sandwich', 4, 'Two breaded fish fillets served on a bun.'),
    ('Crispy Chicken Ranch Wrap', 4, 'Crispy chicken and ranch-style dressing in a wrap.'),
    ('Grilled Chicken and Bacon Wrap', 4, 'Grilled chicken and bacon wrapped with vegetables.'),

    ('French Fries (Small)', 5, 'Small serving of fried potato strips.'),
    ('French Fries (Medium)', 5, 'Medium serving of fried potato strips.'),
    ('Classic Poutine (Regular)', 5, 'French fries topped with cheese curds and gravy.'),
    ('Chocolate Chunk Cookie', 5, 'Cookie with chocolate chunks.'),
    ('Apple Pie', 5, 'Baked pastry filled with apple.'),

    ('Chocolate Milkshake (Small)', 6, 'Small chilled chocolate-flavoured milkshake.'),
    ('Vanilla Milkshake (Small)', 6, 'Small chilled vanilla-flavoured milkshake.'),
    ('Strawberry Milkshake (Small)', 6, 'Small chilled strawberry-flavoured milkshake.'),
    ('Vanilla Ice Cream Cone', 6, 'Vanilla soft-serve ice cream in a cone.'),
    ('Hot Fudge Sundae', 6, 'Vanilla soft-serve topped with chocolate fudge.'),

    ('Lemon Fruit Drink (Small)', 7, 'Small lemon-flavoured fruit drink.'),
    ('Cola (Small)', 7, 'Small serving of cola.'),
    ('Orange Juice (Small)', 7, 'Small serving of orange juice.'),
    ('Apple Juice (Small)', 7, 'Small serving of apple juice.'),
    ('Bottled Water', 7, 'Bottled drinking water.'),

    ('Brewed Coffee (Small)', 8, 'Small serving of brewed coffee.'),
    ('Black Tea (Small)', 8, 'Small serving of brewed black tea.'),
    ('Cappuccino (Small)', 8, 'Small espresso drink topped with steamed milk foam.'),
    ('Latte (Small)', 8, 'Small espresso drink with steamed milk.');

INSERT INTO warehouse(warehouseName) VALUES ('Main warehouse');
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (1, 1, 19, 8.29);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (2, 1, 20, 7.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (3, 1, 40, 8.29);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (4, 1, 39, 3.29);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (5, 1, 51, 1.79);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (6, 1, 75, 4.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (7, 1, 93, 2.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (8, 1, 33, 3.39);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (9, 1, 56, 5.19);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (10, 1, 19, 8.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (11, 1, 27, 8.39);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (12, 1, 99, 8.79);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (13, 1, 82, 7.79);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (14, 1, 26, 6.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (15, 1, 15, 3.89);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (16, 1, 30, 7.59);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (17, 1, 19, 17.29);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (18, 1, 33, 10.19);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (19, 1, 83, 10.19);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (20, 1, 42, 3.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (21, 1, 50, 5.19);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (22, 1, 61, 6.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (23, 1, 91, 1.49);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (24, 1, 48, 1.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (25, 1, 20, 3.39);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (26, 1, 70, 3.39);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (27, 1, 77, 3.39);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (28, 1, 95, 1.79);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (29, 1, 21, 2.79);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (30, 1, 93, 1.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (31, 1, 18, 1.99);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (32, 1, 54, 1.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (33, 1, 91, 1.69);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (34, 1, 33, 2.89);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (35, 1, 38, 1.49);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (36, 1, 44, 1.49);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (37, 1, 0, 2.59);
INSERT INTO productInventory(productId, warehouseId, quantity, price) VALUES (38, 1, 91, 2.59);



INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Arnold', 'Anderson', 'a.anderson@gmail.com', '204-111-2222', '103 AnyWhere Street', 'Winnipeg', 'MB', 'R3X 45T', 'Canada', 'arnold' , '304Arnold!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Bobby', 'Brown', 'bobby.brown@hotmail.ca', '572-342-8911', '222 Bush Avenue', 'Boston', 'MA', '22222', 'United States', 'bobby' , '304Bobby!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Candace', 'Cole', 'cole@charity.org', '333-444-5555', '333 Central Crescent', 'Chicago', 'IL', '33333', 'United States', 'candace' , '304Candace!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Darren', 'Doe', 'oe@doe.com', '250-807-2222', '444 Dover Lane', 'Kelowna', 'BC', 'V1V 2X9', 'Canada', 'darren' , '304Darren!');
INSERT INTO customer (firstName, lastName, email, phonenum, address, city, state, postalCode, country, userid, password) VALUES ('Elizabeth', 'Elliott', 'engel@uiowa.edu', '555-666-7777', '555 Everwood Street', 'Iowa City', 'IA', '52241', 'United States', 'beth' , '304Beth!');

-- Order 1 can be shipped as have enough inventory
DECLARE @orderId int
INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (1, '2026-10-15 10:25:55', 91.70)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 1, 1, 18)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 2, 21.35)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 10, 1, 31);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (2, '2026-10-16 18:00:00', 106.75)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 5, 21.35);

-- Order 3 cannot be shipped as do not have enough inventory for item 7
INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (3, '2026-10-15 3:30:22', 140)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 6, 2, 25)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 7, 3, 30);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (2, '2026-10-17 05:45:11', 327.85)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 3, 4, 10)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 8, 3, 40)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 13, 3, 23.25)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 28, 2, 21.05)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 29, 4, 14);

INSERT INTO ordersummary (customerId, orderDate, totalAmount) VALUES (5, '2026-10-15 10:25:55', 277.40)
SELECT @orderId = @@IDENTITY
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 5, 4, 21.35)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 19, 2, 81)
INSERT INTO orderproduct (orderId, productId, quantity, price) VALUES (@orderId, 20, 3, 10);

-- New SQL DDL for lab 8
UPDATE Product SET productImageURL = 'img/prod1.jpg' WHERE ProductId = 1;
UPDATE Product SET productImageURL = 'img/prod2.jpg' WHERE ProductId = 2;
UPDATE Product SET productImageURL = 'img/prod3.jpg' WHERE ProductId = 3;
UPDATE Product SET productImageURL = 'img/prod4.jpg' WHERE ProductId = 4;
UPDATE Product SET productImageURL = 'img/prod5.jpg' WHERE ProductId = 5;
UPDATE Product SET productImageURL = 'img/prod6.jpg' WHERE ProductId = 6;
UPDATE Product SET productImageURL = 'img/prod7.jpg' WHERE ProductId = 7;
UPDATE Product SET productImageURL = 'img/prod8.jpg' WHERE ProductId = 8;
UPDATE Product SET productImageURL = 'img/prod9.jpg' WHERE ProductId = 9;
UPDATE Product SET productImageURL = 'img/prod10.jpg' WHERE ProductId = 10;
UPDATE Product SET productImageURL = 'img/prod11.jpg' WHERE ProductId = 11;
UPDATE Product SET productImageURL = 'img/prod12.jpg' WHERE ProductId = 12;
UPDATE Product SET productImageURL = 'img/prod13.jpg' WHERE ProductId = 13;
