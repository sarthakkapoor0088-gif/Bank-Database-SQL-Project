create table accountholders(
cust_id varchar(6),
fname varchar(30),
mname varchar(30),
lname varchar(30),
city varchar(30),
mnumber varchar(10),
occupation varchar(30),
dob date,
constraint customer_id primary key(cust_id)
);
create table accountdetails(
acnumber varchar(6),
custid varchar(6),
bid varchar(6),
opening_balance int(7),
aod date,
atype varchar(10),
astatus varchar(10),
constraint account_number primary key(acnumber),
constraint accountdetails_custid foreign key(custid) references accountholders(cust_id)
);
insert into accountholders values('C00001',"ANIL","KUMAR","MITTAL",'DELHI','9899341265','SERVICE','1999-01-01');
insert into accountholders values('C00002',"MS","KUMAR","GUPTA",'BIHAR','9897641565','DRIVER','1988-05-21');
insert into accountholders values('C00003',"RAHUL",'',"SHARMA",'MUMBAI','9897629885','BUSINESS','1971-02-09');
INSERT INTO accountdetails VALUES('A00001','C00001','B00001','1000','2015-12-09','SAVINGS','ACTIVE');
INSERT INTO accountdetails VALUES('A00002','C00002','B00002','1000','2018-11-12','SAVINGS','ACTIVE');
INSERT INTO accountdetails VALUES('A00003','C00003','B00003','2000','2019-01-11','SAVINGS','ACTIVE');
select * from accountholders inner join accountdetails on accountholders.cust_id = accountdetails.custid;
select fname,mname from accountholders left join accountdetails on accountholders.cust_id = accountdetails.custid;
select city,mnumber from accountholders right join accountdetails on accountdetails.custid = accountholders.cust_id;
select s1.cust_id , s1.fname
from accountholders as s1;
create table account_holders_updated(
cust_id varchar(6),
fname varchar(30),
mname varchar(30),
lname varchar(30),
mnumber varchar(10)
);
insert into account_holders_updated
select cust_id,fname,mname,lname,mnumber from accountholders
where cust_id='c00001';
select * from account_holders_updated;
set sql_safe_updates = 0;
update account_holders_updated
 set cust_id = 'c0002'
 where cust_id in(select cust_id from accountholders where cust_id <>'c00002');
 select * from account_holders_updated;
 create view bankdetails as
 select cust_id,fname,mname,lname
 from accountholders;
 SELECT * from bankdetails;