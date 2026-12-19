CREATE TABLE Patients (
    PatientID     INT PRIMARY KEY,
    PatientName   VARCHAR(100) NOT NULL,
    Age           INT NOT NULL,
    Disease       VARCHAR(100) NOT NULL,
    BillAmount    DECIMAL(10,2) NOT NULL,
    Status        VARCHAR(20) NOT NULL,
    DischargeDate DATE          -- NULL allowed (not yet discharged)
);
INSERT INTO Patients (PatientID, PatientName, Age, Disease, BillAmount, Status, DischargeDate) VALUES
(201, 'Arun',    25, 'Fever',         5000,  'Paid',    '2026-12-10'),
(202, 'Priya',   45, 'Diabetes',      25000, 'Pending', NULL),
(203, 'Karthik', 60, 'Heart Disease', 85000, 'Pending', NULL),
(204, 'Divya',   32, 'Fever',         4500,  'Paid',    '2026-12-12'),
(205, 'Ravi',    55, 'Diabetes',      35000, 'Paid',    '2026-12-14'),
(206, 'Meena',   28, 'Asthma',        12000, 'Pending', NULL),
(207, 'Suresh',  65, 'Heart Disease', 95000, 'Paid',    '2026-12-15'),
(208, 'Kavya',   19, 'Fever',         3000,  'Pending', NULL),
(209, 'Rajesh',  48, 'Asthma',        18000, 'Paid',    '2026-12-16'),
(210, 'Anitha',  38, 'Diabetes',      28000, 'Pending', NULL);
-- a) Display patients aged between 25 and 60 who suffer from Diabetes or Asthma, have pending payments and have not yet been discharged.
-- b) Display the top three patients with the highest pending bill amounts. Display PatientName as Patient and BillAmount as Outstanding_Amount.
-- c) Calculate the total pending bill amount, average pending bill amount, highest pending bill amount and number of patients with pending payments who have not been discharged.
-- d) Display patients whose names contain 'a' as the second character and whose disease is neither Fever nor Asthma. Sort the results by age in descending order.
-- e) Provide a 15% discount on the bill amount for patients aged 60 or above whose payment status is Pending and whose discharge date is NULL.
-- f) Insert the following new patient record and display all patients with pending payments in descending order of their bill amount.

select * from Patients where age between 25 and 60 and disease in ('Diabetes','Asthma') and status='Pending' and dischargedate is null;
select PatientName as Patient, BillAmount as Outstanding_Amount from Patients where status='Pending' order by BillAmount desc limit 3;
select sum(BillAmount) as total_pending, avg(BillAmount) as average_pending, max(BillAmount) as highest_pending, count(*) as pending_patients from Patients where status='Pending' and dischargedate is null;
select * from Patients where PatientName like '_a%' and disease not in ('Fever','Asthma') order by age desc;
update Patients set BillAmount=BillAmount*0.85 where age>=60 and status='Pending' and dischargedate is null;
insert into Patients (PatientID, PatientName, Age, Disease, BillAmount, Status, DischargeDate) values (211, 'Name', 0, 'Disease', 0, 'Pending', NULL);
select * from Patients where status='Pending' order by BillAmount desc;