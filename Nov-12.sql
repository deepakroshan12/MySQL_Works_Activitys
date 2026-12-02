create database NetflixDB;
use netflixdb;
create table netflix(
show_id int primary key,
title varchar(100),
genre varchar(50),
country varchar(50),
release_year int,
rating decimal(3,1),
total_views int,
show_type varchar(20)
);
insert into netflix values
(1,"Stranger things","Sci-fi","USA",2016,9.0,500000,"Series"),
(2,"Dark","Sci-fi","Germany",2017,8.7,300000,"Series"),
(3, 'Money Heist', 'Crime', 'Spain', 2018, 8.5, 700000, 'Series'),
(4, 'Extraction', 'Action', 'USA', 2020, 7.5, 800000, 'Movie'),
(5, 'Wednesday', 'Comedy', 'USA', 2022, 8.2, 600000, 'Series'),
(6, 'RRR', 'Action', 'India', 2022, 8.8, 900000, 'Movie'),
(7, 'Leo', 'Action', 'India', 2023, 7.8, 750000, 'Movie'),
(8, 'Lupin', 'Crime', 'France', 2021, 7.9, 400000, 'Series'),
(9, 'The Platform', 'Thriller', 'Spain', 2019, 7.0, 250000, 'Movie'),
(10, 'Dangal', 'Drama', 'India', 2016, 8.4, 650000, 'Movie');
select * from netflix;

-- count ==>no.of,occurance
select count(*) as total_rows from netflix;
-- to count movie only
select count(*) as Total_movies from netflix where Show_type='movie';
 -- sum()
 select sum(total_views) as Total_views from netflix;
 select avg(rating) as Average from netflix;
 select min(total_views) as minimum_views from netflix;
 select max(total_views) as maximum_views from netflix;
 
 -- group by
 select genre,
 count(*) as total
 from netflix
 group by genre;
 
 -- sum
 select genre,
 sum(total_views) as total
 from netflix
 group by genre;
select genre,
avg(rating) as average
from netflix
group by genre;
select genre,title,
max(rating) as Highest_rating
from netflix
group by genre,title;
select genre,
min(total_views) as minimum_views,
max(Total_views) as maximum_views
from netflix
group by genre;
select genre,
count(*) as total
from netflix
group by genre
having count(*)>=2;
-- find countries having more than 1 movie
select country,
count(*) as total_country
from netflix
where show_type="movie"
group by country having count(*)>1;
-- find the genre avg rating ablove 8
select genre,
avg(rating) as average_rating
from netflix
group by genre having avg(rating)>8;
select genre ,rating,count(*) as total
from netflix
group by genre ,rating
order by rating limit 5; 
select country,
count("Movie") as total_movies,
count("Series") as total_series
from netflix
group by country;
select country,
sum(case
when show_type='movie' then 1 else 0 end) as total_movies,
sum(case
when show_type='series' then 1 else 0 end) as total_series
from netflix
group by country;