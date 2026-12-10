create database Personal_Loan;
use Personal_Loan;

create table Loan (
Applicant_Id varchar(50),
Age	int,
Gender	varchar(50),
Marital_Status varchar(20),
City_Tier varchar(10),
State varchar(50),
Employment_Type	varchar(50),
Bank_Account_Vintage_Years	decimal(10,2),
Monthly_Income_Inr decimal(10,2),
Existing_Loans_Count	int,
Existing_Emi_Monthly_Inr	decimal(10,2),
Credit_Utilization_Ratio_Pct decimal(10,2),	
Num_Credit_Inquiries_Last_6M int,
Late_Payments_Last_12M	int,
Loan_Amount_Requested_Inr	int,
Loan_Tenure_Months	int,
Loan_Purpose	varchar(50),
Collateral_Provided	varchar(10),
Cibil_Score	int,
Interest_Rate_Offered_Pct	decimal(10,2),
Default_Risk_Score	decimal(10,2),
Default_Flag int );

load data infile "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Personal_Loan_Risk.csv"
into table Loan
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select * from Loan;

# Q1. Filter customers whose CIBIL score is above 750 and income is above ₹60,000.
select * from Loan
where Cibil_Score > 750 and Monthly_Income_Inr > 60000;

# Q2. Find customers who are either from City Tier 1 or have more than 2 existing loans.
select * from Loan
where City_Tier = "Tier 1" and Existing_Loans_Count > 2;

# # Q3. Find customers whose employment type belongs to Salaried or Self-Employed.
select * from Loan
where Employment_Type in ('Salaried - Private', 'Self-Employed Professional');

# Q4. Sort records by loan amount from highest to lowest.
select * from Loan
order by Loan_Amount_Requested_Inr desc;

# Q5. Find the top 15 State by monthly income using nlargest().
select State, concat( round( sum(Monthly_Income_Inr) / 100000, 2), "M") as Total_Revenue
from Loan
group by State
order by Total_Revenue desc limit 5;

# Q6. Find the 10 Application ID with the lowest interest rates using nsmallest().
select Applicant_Id, Interest_Rate_Offered_Pct
from Loan 
order by Interest_Rate_Offered_Pct asc limit 10;

# Find applicants from Tier 1 and Tier 2 cities with requested loan above ₹2 lakh.
select * from Loan 
where City_Tier in  ('Tier 1' and 'Tier 2') and Loan_Amount_Requested_Inr > 200000;

# Calculate the number of applicants by employment type.
select Employment_Type, count(Applicant_Id) as Total_Applicants
from Loan
group by Employment_Type
order by Total_Applicants desc;

# Find the percentage of applicants who have at least one late payment.
select count(case when Late_Payments_Last_12M >= 1  then 1 end) as Applicants_With_Late_Payments, 
count(*) as Total_Applicants, round(count(case when Late_Payments_Last_12M >= 1 then 1 end) * 100.0 / count(*),2) as Late_Payment_Pct
from Loan;

# Find applicants whose income is higher than the overall average income.
select Applicant_Id, Monthly_Income_Inr
from Loan 
where Monthly_Income_Inr > (select avg(Monthly_Income_Inr) from Loan)
order by Monthly_Income_Inr asc;

# Find applicants whose CIBIL score is higher than their employment type's average CIBIL score.
with Employment_Type as (
select Employment_Type, avg(Cibil_Score) as Avg_Cibil_Score
from Loan 
group by Employment_Type )
select L.Applicant_Id, L.Employment_Type, round(E.Avg_Cibil_Score, 2) as Avg_Cibil_Score, L.Cibil_Score
from Loan as L 
join Employment_Type as E
on L.Employment_Type = E.Employment_Type
where L.Cibil_Score > E.Avg_Cibil_Score;

# Find states where the default rate is higher than the overall default rate.
select State, count(*) as Total_Applicants, sum(Default_Flag) as Total_Defaults, 
round(sum(Default_Flag) * 100.0 / count(*), 2) As State_Default_Rate
from Loan
group by State
having sum(Default_Flag) * 100.0 / count(*) > ( select sum(Default_Flag) * 100.0 / count(*) 
from Loan
)
order by State_Default_Rate desc;



