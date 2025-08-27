create view vw_ChurnData as
select * from prod_churn where Customer_Status In
('Churned','stayed')

select * from vw_ChurnData

create view vw_joinData as
select * from prod_Churn where Customer_Status='joined'

select * from vw_joinData