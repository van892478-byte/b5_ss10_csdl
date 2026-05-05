-- KHỞI TẠO CSDL
CREATE DATABASE IF NOT EXISTS RikkeiHospital;
USE RikkeiHospital;

-- TẠO BẢNG MIỀN BẮC
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- TẠO BẢNG MIỀN NAM
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- CHÈN DỮ LIỆU MẪU
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

-- TẠO VIEW TỔNG HỢP
CREATE VIEW National_Record_View AS
SELECT 
    Record_ID, 
    Patient_Name, 
    Diagnosis, 
    Record_Date, 
    'North' AS Branch_Name 
FROM Records_North
UNION ALL
SELECT 
    Record_ID, 
    Patient_Name, 
    Diagnosis, 
    Record_Date, 
    'South' AS Branch_Name 
FROM Records_South;

-- KIỂM THỬ VIEW
SELECT * FROM National_Record_View;