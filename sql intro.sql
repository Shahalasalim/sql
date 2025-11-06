show databases;
create database data_science;
use data_science;
create table student(stdid int,stdname char(20),years int,gender char(20));
select * from student;
insert into student values(1,"shahala",2025,"female"),(2,"shana",2025,"female"),(3,"sherin",2025,"female"),(4,"liya",2025,"female");
select * from spotify_history;
alter table spotify_history drop column ÿspotify_track_uri;
select * from student where stdid=1 and gender="female";
select * from student where stdid=1 or gender="female";
select count(stdid) as total_student from student;
select stdid from student where stdid<>3;
select stdid from student where stdid>3;
select stdid,stdname,gender from student where stdname like "l%";
describe student;
alter table student modify column stdid char(20);
show tables;
#aggrigation functions sum,avg,count,min,max
select *  from global_superstore2;
select Category,Quantity,sum(Sales) as total_sales 
from global_superstore2 
group by Category ,Quantity 
having quantity>5
order by total_sales
limit 10;
select sum(sales)from global_superstore2;
#constraines
create table students(stdid int primary key,stdname char(20) unique,years int,gender char(20));
insert into student values(1,"shahala",2025,"female"),(2,"shana",2025,"female"),(3,"sherin",2025,"female"),(4,"liya",2025,"female"),(5,"fidha",2025,"female");
describe students;
select * from students where stdname is null;

create table empdetails(empid int primary key,fullname varchar(20),mid int,doj date,city varchar(20));
INSERT INTO empdetails VALUES ('121', 'john snow', '321', '2019-01-31', 'toronto'),('321', 'walter white', '986', '2020-01-30', 'california'),
('421', 'kuldeep rana', '786', '2021-11-27', 'new delhi');
select * from empdetails;
create table empsalry(empid int primary key,project varchar(20),salary int,variable int,foreign key(empid) references empdetails(empid));
INSERT INTO empsalry VALUES ('121', 'p1', '8000', '500'), ('321', 'p2', '10000', '1000'),('421', 'p1', '12000', '0');
select * from empsalry;
select*from empdetails where city='toronto'and mid=321;
select * from empdetails where city='california' or mid=321;
select empid from empdetails where empid in (select empid from empsalry);
select * from empsalry where salary>9000;
select * from empdetails where doj>2019;
select * from empsalry where variable=0;
select count(empid)from empdetails where city like"%O%";
#joins
#join(natural join),inner join,left join,right join,left join,cross join
use  sakila;
SELECT * FROM sakila.actor;
select * from actor join language on actor.last_update=language.last_update;
select * from actor  inner join language on actor.last_update=language.last_update;
select * from actor left join language on actor.last_update=language.last_update;
select * from actor right  join language on actor.last_update=language.last_update;
select* from actor  cross join  language;
select first_name , last_name from actor;
select * from film;
select title,category_id from film join film_category on film.film_id=film_category.film_id;
select film_id,title from film;
select film_actor.actor_id,film_actor.film_id from film_actor join actor on actor.actor_id=film_actor.actor_id join film on film.film_id=film_actor.film_id;
select film_category.film_id,title from film join film_category on film_category.film_id=film.film_id join category on category.category_id=film_category.category_id;
select first_name,last_name,title from actor join film_actor on actor.actor_id=film_actor.actor_id join film  on film.film_id=film_actor.film_id;
select first_name,last_name,name from film_category join category on film_category.category_id=category.category_id join film_actor on film_category.film_id=film_actor.film_id 
join actor on film_actor.actor_id=actor.actor_id where name="Action";
select * from category;
SELECT actor_id, COUNT(film_id) AS total_films
FROM film_actor
GROUP BY actor_id
ORDER BY total_films DESC;
SELECT GROUP_CONCAT(CONCAT(first_name, ' ', last_name) SEPARATOR ', ') AS actors,film.title,category.name AS category_name FROM actor
JOIN film_actor ON actor.actor_id = film_actor.actor_id
JOIN film ON film.film_id = film_actor.film_id
JOIN film_category ON film.film_id = film_category.film_id
JOIN category ON film_category.category_id = category.category_id
GROUP BY film.title, category.name;
select category.name,count(distinct(actor_id) from actor join ;
#cte
# withinte ullil condition ezhutha oru table il onnilathikam coloumthinn condition vechitt values idkkan ann use,
#withinte ullil oru teporary data set create cheyyaa with name then aa name use akkettt condition applay akkiya mathy
select * from film;
with g_rating as(select title,film_id ,rating,replacement_cost from film where rating="g")
select title,rating, replacement_cost from g_rating where replacement_cost >20;
#subquery
select film_id ,title from film where film_id in(select film_id from film_category where category_id=(select category_id from category where name="Action"));
select title from film where film_id in(select film_id from film_category);
select * from film_actor;
select concat(first_name, ' ', last_name) as name from actor where actor_id in(select actor_id from film_actor where film_id in(106,23,438,361));
#window functins
select * from global_superstore2;
select `Product ID`,Quantity,sum(sales)over(partition by Quantity order by Quantity) as total_sales from global_superstore2;

create table employi(id int,names char(20),salary int,manager_id int);
insert into employi values(1,"joe",70000,3),(2,"henry",80000,4),(3,"sam",60000,null),(4,"max",90000,null);
SELECT e.names AS Employee_Name,m.names AS Manager_Name FROM employi e
JOIN employi m ON e.manager_id = m.id WHERE e.salary > m.salary;
create table person(id int,email char(20));
insert into person values(1,"a@b.com"),(2,"b@c.com"),(3,"a@b.com");
select*from  person;
select email from person group by email having count(email)>1;
create table persons(id int,email char(20));
insert into persons values(1,"john@exple.com"),(2,"henry@example.com"),(3,"john@exple.com");
select*from persons;
drop table persons;
delete p1 
from persons p1
join persons p2
on p1.email=p2.email
and p1.id>p2.id;
set sql_safe_updates=0;
CREATE TABLE Employee (employee_id INT PRIMARY KEY,name VARCHAR(50),experience_years INT);
INSERT INTO Employee (employee_id, name, experience_years) VALUES
(1, 'Khaled', 3),
(2, 'Ali', 2),
(3, 'John', 1),
(4, 'Doe', 2);
CREATE TABLE Project (project_id INT,employee_id INT,PRIMARY KEY (project_id, employee_id),FOREIGN KEY (employee_id) REFERENCES Employee(employee_id));
INSERT INTO Project(project_id, employee_id) VALUES(1, 1),(1, 2),(1, 3),(2, 1),(2, 4);
select *from project;
#Final query to find average experience years for each project
SELECT 
p.project_id,ROUND(AVG(e.experience_years), 2) AS average_years FROM Project p JOIN Employee e
ON p.employee_id = e.employee_id
GROUP BY p.project_id;
use world;
select *from city;
select *from country;
create view countryees as SELECT country.name, countrylanguage.language 
FROM country 
JOIN countrylanguage 
ON country.countrycode = countrylanguage.countrycode;
delimiter $$
create procedure worlds()
begin
	select city.name,city.countrycode from city;
end $$
delimiter ;
call worlds();
