
drop table custbalance purge;

create table custbalance (
    cust_id number(3),
    cust_bal number(3)
);

insert into custbalance values (1,100);
insert into CUSTBALANCE values (2,200);
commit;

select * from CUSTBALANCE;

update CUSTBALANCE
set cust_bal = 150
where cust_id = 2;
commit;
