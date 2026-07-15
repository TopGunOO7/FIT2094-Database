select * from custbalance;

update CUSTBALANCE
set cust_bal = 100
where cust_id = 2;
rollback;
