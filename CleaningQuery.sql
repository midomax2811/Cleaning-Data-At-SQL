--create database Stores
--use Stores;

select * from Store_1;


select count(*)as Total_Rows,

	sum(case when Transaction_ID is null then 1 else 0 end) as nulls_TRAID,
	sum(case when Customer_ID is null then 1 else 0 end) as nulls_CUSID,
	sum(case when Category is null then 1 else 0 end) as nulls_CAT,
	sum(case when Item is null then 1 else 0 end) as nulls_ITM,
	sum(case when Price_Per_Unit is null then 1 else 0 end) as nulls_PRI,
	sum(case when Quantity is null then 1 else 0 end) as nulls_QUA,
	sum(case when Total_Spent is null then 1 else 0 end) as nulls_SPENT,
	sum(case when Payment_Method is null then 1 else 0 end) as nulls_PAY,
	sum(case when Location is null then 1 else 0 end) as nulls_LOC,
	sum(case when Transaction_Date is null then 1 else 0 end) as nulls_TRA_DATE,
	sum(case when Discount_Applied is null then 1 else 0 end) as nulls_Dis

from Store_1;

--select * into Cleaning_Store1 from Store_1;
--Drop Table Cleaning_Store1;

Select * from Cleaning_Store1;

update Cleaning_Store1
	set Price_Per_Unit = Total_Spent / Quantity 
	where Price_Per_Unit IS NULL AND  Total_Spent is not null and Quantity is not null;

select count(Price_Per_Unit) as Total_Rows
,sum(case when Price_Per_Unit is null then 1 else 0 end) as nulls_PRI
from Cleaning_Store1;

SELECT AVG(Quantity)AS QNT_AVG  FROM Cleaning_Store1;
 
update Cleaning_Store1
	set Quantity=
		case

		when Quantity is null and Total_Spent is null 
		then 6

		when Total_Spent is not null and Quantity is null
		then Total_Spent / Price_Per_Unit
		
		else Quantity

		END;

Update Cleaning_Store1
	set Total_Spent = 
		Quantity * Price_Per_Unit;

select
Category, Item,Price_Per_Unit
from Cleaning_Store1 where Item like 'Item_%' order by Item desc;

UPDATE Cleaning_Store1
SET Item = COALESCE(
    'Item_' +
    CASE Price_Per_Unit
        WHEN  5    THEN '1'
        WHEN 6.5  THEN '2'
        WHEN 8    THEN '3'
        WHEN 9.5  THEN '4'
        WHEN 11   THEN '5'
        WHEN 12.5 THEN '6'
        WHEN 14   THEN '7'
        WHEN 15.5 THEN '8'
        WHEN 17   THEN '9'
        WHEN 18.5 THEN '10'
        WHEN 20   THEN '11'
        WHEN 21.5 THEN '12'
        WHEN 23   THEN '13'
        WHEN 24.5 THEN '14'
        WHEN 26   THEN '15'
        WHEN 27.5 THEN '16'
        WHEN 29   THEN '17'
        WHEN 30.5 THEN '18'
        WHEN 32   THEN '19'
        WHEN 33.5 THEN '20'
        WHEN 35   THEN '21'
        WHEN 36.5 THEN '22'
        WHEN 38   THEN '23'
        WHEN 39.5 THEN '24'
        WHEN 41   THEN '25'
        else null
    END
    + '_' +
    CASE Category
        WHEN 'Patisserie' THEN 'PAT'
        WHEN 'Milk Products' THEN 'MILK'
        WHEN 'Butchers' THEN 'BUT'
        WHEN 'Beverages' THEN 'BEV'
        WHEN 'Food' THEN 'FOOD'
        WHEN 'Furniture' THEN 'FUR'
        WHEN 'Electric household essentials' THEN 'EHE'
        WHEN 'Computers and electric accessories' THEN 'CEA'
        else null
    END,
    'Unknown')
WHERE Item IS NULL ;

select count(*)as Total_Rows,

	sum(case when Transaction_ID is null then 1 else 0 end) as nulls_TRAID,
	sum(case when Customer_ID is null then 1 else 0 end) as nulls_CUSID,
	sum(case when Category is null then 1 else 0 end) as nulls_CAT,
	sum(case when Item is null then 1 else 0 end) as nulls_ITM,
	sum(case when Price_Per_Unit is null then 1 else 0 end) as nulls_PRI,
	sum(case when Quantity is null then 1 else 0 end) as nulls_QUA,
	sum(case when Total_Spent is null then 1 else 0 end) as nulls_SPENT

from Cleaning_Store1;

--create view Cleaned_Store1 as Select * from Cleaning_Store1;     
-- With view we will do EDA