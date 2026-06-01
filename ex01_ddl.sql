-- schema.sql -> 약속된 위치, 약속된 이름으로 두면 스프링부트가 알아서 돌려준다.
-- drop database if exists member_db;
-- create database member_db;
-- use member_db;

-- drop table if exists members;
-- create table members(
--     member_id char(8) not null primary key,
--     member_name varchar(10) not null,
--     member_number tinyint not null,
--     addr char(2) not null,
--     phone1 char(3),
--     phone2 char(3),
--     height tinyint,
--     debut_date date
-- );

drop table if exists visit_history;
create table visit_history(
    visit_id int not null auto_increment primary key,
    mem_id char(8),
    visited_at date,
    foreign key(mem_id) references members(member_id) 
    on delete set null
);

-- alter table members
-- modify column phone2 char(8);
