-- Del A - Normalization
-- 2. Create the database

drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner (
    owner_id int auto_increment primary key,
    name varchar(100),
    phone varchar(20)
);

create table pet (
    pet_id int auto_increment primary key,
    name varchar(100),
    species varchar(50),
    owner_id int,
    foreign key (owner_id) references owner(owner_id)
);

create table visit (
    visit_id int auto_increment primary key,
    pet_id int,
    visit_date date,
    diagnosis varchar(255),
    fee decimal(10, 2),
    foreign key (pet_id) references pet(pet_id)
);

show tables;

-- 3. insert data

insert into owner (name, phone)
values
    ('Anna Berg', '070-111 11 11'),
    ('Erik Holm', '070-222 22 22'),
    ('Sara Lind', '070-333 33 33'),
    ('Yusur Abdulwahab', '070-444 44 44');

select *
from owner;

insert into pet (name, species, owner_id)
values
    ('Rex', 'Hund', 1),
    ('Misse', 'Katt', 1),
    ('Bella', 'Hund', 2),
    ('Pelle', 'Kanin', 3),
    ('Sigrid', 'Katt', 4);

select *
from pet;

insert into visit (pet_id, visit_date, diagnosis, fee)
values
    (1, '2026-01-10', 'Vaccination', 450),
    (1, '2026-03-02', 'Kloklippning', 150),
    (2, '2026-02-14', 'Öroninflammation', 600),
    (3, '2026-01-20', 'Hälta', 800),
    (3, '2026-04-05', 'Kontroll', 300),
    (4, '2026-02-28', 'Tandkontroll', 350);

select *
from visit;

select count(*) from owner;

select count(*) from pet;

select count(*) from visit;