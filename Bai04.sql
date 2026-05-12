DROP TABLE IF EXISTS Pharmacy_Inventory ;
CREATE TABLE Pharmacy_Inventory (
Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
Drug_Name VARCHAR (255),
Batch_Number VARCHAR(50),
Expiry_Date DATE,
Quantity INT
);

DELIMITER //
CREATE PROCEDURE SeedPharmacy()
BEGIN 
DECLARE i INT DEFAULT 1;
START TRANSACTION;
WHILE i<= 100000 DO INSERT INTO Pharmacy_Inventory (Drug_Name,Batch_Number, Expiry_Date, Quantity)
VALUES ( 
CONCAT('Thuoc_', CHAR(65 + (i % 26)), FLOOR(RAND() * 100)),
            CONCAT('BATCH_', i),
            DATE_ADD(CURRENT_DATE, INTERVAL FLOOR(RAND() * 1000) DAY),
            FLOOR(RAND() * 500)
        );
        SET i = i + 1;
    END WHILE;
    COMMIT;
END //
DELIMITER ;

CALL SeedPharmacy();

CREATE INDEX idx_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Thuoc_A50' AND Expiry_Date = '2026-12-31';

DROP INDEX idx_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry ON Pharmacy_Inventory;

CREATE INDEX idx_name_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Thuoc_A50' AND Expiry_Date = '2026-12-31';

EXPLAIN SELECT * FROM Pharmacy_Inventory WHERE Drug_Name LIKE '%A50%';

EXPLAIN SELECT * FROM Pharmacy_Inventory WHERE Drug_Name LIKE 'Thuoc_A%';

CREATE FULLTEXT INDEX ft_idx_drug_name ON Pharmacy_Inventory(Drug_Name);

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Thuoc_A50' IN NATURAL LANGUAGE MODE);
