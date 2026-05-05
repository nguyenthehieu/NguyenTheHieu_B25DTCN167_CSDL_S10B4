CREATE DATABASE pharmacy_lab;
USE pharmacy_lab;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT NOT NULL
);

INSERT INTO Pharmacy_Inventory
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol 500mg', 'B001', '2026-03-10', 200),
('Paracetamol 500mg', 'B002', '2025-12-15', 120),
('Amoxicillin 250mg', 'B003', '2025-08-20', 90),
('Amoxicillin 250mg', 'B004', '2026-01-05', 140),
('Vitamin C 1000mg', 'B005', '2025-09-01', 300),
('Vitamin C 1000mg', 'B006', '2025-11-18', 180);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg' AND Expiry_Date <= '2025-12-31';

CREATE INDEX idx_drug_name
ON Pharmacy_Inventory(Drug_Name);

CREATE INDEX idx_expiry_date
ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg'  AND Expiry_Date <= '2025-12-31';

DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg' AND Expiry_Date <= '2025-12-31';

SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg'  AND Expiry_Date <= '2025-12-31';

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%cetamol%';

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Paracetamol%';

ALTER TABLE Pharmacy_Inventory
ADD FULLTEXT INDEX ft_drug_name (Drug_Name);

SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name)
AGAINST('Paracetamol');

-- Phân tích
-- INDEX (Drug_Name, Expiry_Date) cho phép MySQL:
-- lọc trước theo Drug_Name
-- tiếp tục lọc ngay trên vùng dữ liệu đó theo Expiry_Date
-- Nó giảm số dòng phải quét đáng kể. Ngược lại, 2 index đơn lẻ thường chỉ tận dụng tốt một index chính, index còn lại có thể ít hiệu quả hơn.