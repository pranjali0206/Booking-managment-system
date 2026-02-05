create database bmtdb;

use bmtdb;

create table genres (
    genre_id   int  auto_increment primary key,
    name   char(25) not null
);

alter table genres change column name genre char(25) not null; 

select * from genres;

insert into genres (name) values ('Action'),('Comedy'),('Drama'),('Sci-Fi'),('Romance'),('Animation'),('Horror'),('Thriller');

create table languages (
    language_id   int  auto_increment primary key,
    name   char(25) not null
);

insert into languages (name) values ('Hindi'),('English'),('Telagu'),('Tamil'),('Kannad'),('Malayalam'),('Bhojpuri'),('Punjabi'),('Gujrati'),('Bngla'),('Marathi');

select * from languages;

create table status (
    status_id   int  auto_increment primary key,
    status   char(25) not null
);

insert into status (status) values ('Active'),('Inactive'),('Closed'),('Blocked'),('Coming Soon'),('Released');

create table states (
    state_id   int  auto_increment primary key,
    state   char(25) not null
);

INSERT INTO states (state) VALUES
('Andhra Pradesh'),
('Arunachal Pradesh'),
('Assam'),
('Bihar'),
('Chhattisgarh'),
('Goa'),
('Gujarat'),
('Haryana'),
('Himachal Pradesh'),
('Jharkhand'),
('Karnataka'),
('Kerala'),
('Madhya Pradesh'),
('Maharashtra'),
('Manipur'),
('Meghalaya'),
('Mizoram'),
('Nagaland'),
('Odisha'),
('Punjab'),
('Rajasthan'),
('Sikkim'),
('Tamil Nadu'),
('Telangana'),
('Tripura'),
('Uttar Pradesh'),
('Uttarakhand'),
('West Bengal');

create table cities (
    city_id	   int  auto_increment primary key,
    city   char(25) not null,
    state_id   int  not null,
    constraint fk_cities_states foreign key (state_id) references states (state_id)
);

INSERT INTO cities  (city, state_id) VALUES
-- Andhra Pradesh
('Visakhapatnam', 1),
('Vijayawada', 1),
('Guntur', 1),
('Tirupati', 1),
('Nellore', 1),

-- Arunachal Pradesh
('Itanagar', 2),
('Naharlagun', 2),
('Pasighat', 2),
('Tawang', 2),
('Ziro', 2),

-- Assam
('Guwahati', 3),
('Silchar', 3),
('Dibrugarh', 3),
('Jorhat', 3),
('Tezpur', 3),

-- Bihar
('Patna', 4),
('Gaya', 4),
('Bhagalpur', 4),
('Muzaffarpur', 4),
('Darbhanga', 4),

-- Chhattisgarh
('Raipur', 5),
('Bilaspur', 5),
('Durg', 5),
('Bhilai', 5),
('Korba', 5),

-- Goa
('Panaji', 6),
('Margao', 6),
('Vasco da Gama', 6),
('Mapusa', 6),
('Ponda', 6),

-- Gujarat
('Ahmedabad', 7),
('Surat', 7),
('Vadodara', 7),
('Rajkot', 7),
('Bhavnagar', 7),

-- Haryana
('Gurugram', 8),
('Faridabad', 8),
('Panipat', 8),
('Ambala', 8),
('Hisar', 8),

-- Himachal Pradesh
('Shimla', 9),
('Manali', 9),
('Dharamshala', 9),
('Solan', 9),
('Mandi', 9),

-- Jharkhand
('Ranchi', 10),
('Jamshedpur', 10),
('Dhanbad', 10),
('Bokaro', 10),
('Hazaribagh', 10),

-- Karnataka
('Bengaluru', 11),
('Mysuru', 11),
('Mangaluru', 11),
('Hubballi', 11),
('Belagavi', 11),

-- Kerala
('Thiruvananthapuram', 12),
('Kochi', 12),
('Kozhikode', 12),
('Kollam', 12),
('Thrissur', 12),

-- Madhya Pradesh
('Bhopal', 13),
('Indore', 13),
('Gwalior', 13),
('Jabalpur', 13),
('Ujjain', 13),

-- Maharashtra
('Mumbai', 14),
('Pune', 14),
('Nagpur', 14),
('Thane', 14),
('Nashik', 14),

-- Manipur
('Imphal', 15),
('Thoubal', 15),
('Churachandpur', 15),
('Bishnupur', 15),
('Ukhrul', 15),

-- Meghalaya
('Shillong', 16),
('Tura', 16),
('Nongstoin', 16),
('Jowai', 16),
('Baghmara', 16),

-- Mizoram
('Aizawl', 17),
('Lunglei', 17),
('Champhai', 17),
('Serchhip', 17),
('Kolasib', 17),

-- Nagaland
('Kohima', 18),
('Dimapur', 18),
('Mokokchung', 18),
('Mon', 18),
('Tuensang', 18),

-- Odisha
('Bhubaneswar', 19),
('Cuttack', 19),
('Rourkela', 19),
('Sambalpur', 19),
('Berhampur', 19),

-- Punjab
('Amritsar', 20),
('Ludhiana', 20),
('Patiala', 20),
('Jalandhar', 20),
('Bathinda', 20),

-- Rajasthan
('Jaipur', 21),
('Jodhpur', 21),
('Udaipur', 21),
('Ajmer', 21),
('Kota', 21),

-- Sikkim
('Gangtok', 22),
('Namchi', 22),
('Mangan', 22),
('Geyzing', 22),
('Ravangla', 22),

-- Tamil Nadu
('Chennai', 23),
('Coimbatore', 23),
('Madurai', 23),
('Tiruchirappalli', 23),
('Salem', 23),

-- Telangana
('Hyderabad', 24),
('Warangal', 24),
('Nizamabad', 24),
('Khammam', 24),
('Karimnagar', 24),

-- Tripura
('Agartala', 25),
('Udaipur', 25),
('Kailashahar', 25),
('Dharmanagar', 25),
('Ambassa', 25),

-- Uttar Pradesh
('Lucknow', 26),
('Kanpur', 26),
('Varanasi', 26),
('Agra', 26),
('Prayagraj', 26),

-- Uttarakhand
('Dehradun', 27),
('Haridwar', 27),
('Rishikesh', 27),
('Nainital', 27),
('Almora', 27),

-- West Bengal
('Kolkata', 28),
('Darjeeling', 28),
('Siliguri', 28),
('Howrah', 28),
('Durgapur', 28);

select city_id,city,s.state_id,state from cities as c inner join states as s where c.state_id=s.state_id;

create table certificates (
    certificate_id   int  auto_increment primary key,
    name   char(10) not null
);

select * from certificates;

insert into certificates (name) values ('U'),('UA'),('UA 7+'),('UA 13+'),('UA 16+'),('A'),('S'),('V/U');

create table actors (
    actor_id   int  auto_increment primary key,
    name   char(35) not null,
    profile_pic	   char(100) default 'static/media/images/vikki_kaushal.jpeg'
);

insert into actors (name) values ('Vikki Kaushal'),('Hritik Roshan'),('Allu Arjun'),('Prabhas'),('Yash'),('Nagachaitanya'),('Nagarjun'),('Mahesh Babu'),('Rashmika Mandana'),('Samantha'),('Tamanna Bhatiya'),('Aliya Bhatta'),('Jony Lever'),('Varun Dhavan'),('Lorence Vishnoi'),('Bobby Deol'),('Sanjay Dutta');

create table user_types (
    user_type_id   int  auto_increment primary key,
    type     char(25) not null
);

insert into user_types (type) values ('Audience'),('Producer'),('Multiplex Company');
insert into user_types (type) value ('Multiplex Manager');

create table users 
(
    user_id	   int  auto_increment primary key,
    name   char(70) not null,
    email   char(255) not null unique,
    password   varchar(500) not null,
    city_id	   int  not null,
    contact	   char(10) not null unique,
    profile_pic	   char(100),
    status_id   int  not null default 2,
    activation_code 	char(100),
    user_type_id   int  not null,
    constraint fk_users_cities foreign key (city_id) references cities (city_id),
    constraint fk_users_status foreign key (status_id) references status (status_id),
    constraint fk_users_utypes foreign key (user_type_id) references user_types (user_type_id)
);

insert into users (name,email,password,contact,city_id,user_type_id) 
value (?,?,?,?,?,?);

select * from users where email=?;
 
create table multiplexes (
    multiplex_id   int  auto_increment primary key,
    name   char(70) not null,
    manager	 char(35) not null,
    email   char(255) not null unique, 
    password   varchar(500) not null,
    city_id	 int not null,
    address	  varchar(500) not null,
    contact	 char(10) not null unique,
    status_id   int  not null default 2,
    user_id	 int not null,
    screens	 int not null default 0,
    constraint fk_multiplexes_users foreign key (user_id) references users (user_id),
    constraint fk_multiplexes_cities foreign key (city_id) references cities (city_id),
    constraint fk_multiplexes_status foreign key (status_id) references status (status_id)
);

alter table multiplexes change column status_id status_id int not null default 1;
alter table multiplexes add column added_on datetime not null after contact;
alter table multiplexes add column pic char(255) not null default 'multiplex.png';

insert into multiplexes (name,manager,email,password,contact,address,city_id,user_id)
value (?,?,?,?,?,?,?,?);

select * from multiplexes as m inner join cities as c inner join states as s where m.city_id=c.city_id and c.state_id=s.state_id and user_id=? order by added_on desc;

select * from multiplexes as m inner join cities as c where email=? and m.city_id=c.city_id;

update multiplexes set screens=screens+1 where multiplex_id=?;


create table screens (
    screen_id   int  auto_increment primary key,
    multiplex_id   int  not null,
    label   char(3) not null,
    capacity   int  not null default 0,
    constraint fk_screens_multiplexes foreign key (multiplex_id) references multiplexes (multiplex_id)
);

insert into screens (multiplex_id,label) value (?,?);

select * from screens where multiplex_id=? order by screen_id;

update screens set capacity=capacity+? where screen_id=?;

create table levels (
    level_id   int  auto_increment primary key,
    screen_id   int  not null,
    label   char(15) not null,
    capacity   int  default 0,
    rowz   int  not null,
    columns	 int not null,
    disabled   varchar(1000),
    constraint fk_levels_screens foreign key (screen_id) references screens (screen_id) 
);

insert into levels (screen_id,label,capacity,rowz,columns,disabled) 
value (?,?,?,?,?,?);

select * from levels where screen_id=? order by level_id;

create table movies (
    movie_id   int  auto_increment primary key,
    user_id	 int not null,
    title   char(35) not null,
    genre_id   int  not null,
    description	  varchar(2000) not null,
    duration   int  not null,
    status_id   int  not null default 5,
    certificate_id   int  not null,
    rating   int  not null default 0,
    thumbnail   char(100) not null,
    launch_date	 date not null,
    director   char(35) not null,
    constraint fk_movies_users foreign key (user_id) references users (user_id),
    constraint fk_movies_genres foreign key (genre_id) references genres (genre_id),
    constraint fk_movies_status foreign key (status_id) references status (status_id),
    constraint fk_movies_certificates foreign key (certificate_id) references certificates (certificate_id)
);

insert into movies (user_id,title,description,duration,genre_id,certificate_id,director,thumbnail,launch_date) value (?,?,?,?,?,?,?,?,?);

select * from movies as m inner join genres as g inner join certificates as c inner join status as s 
where m.genre_id=g.genre_id and m.certificate_id=c.certificate_id and m.status_id=s.status_id and user_id=? order by launch_date desc;

create table movie_languages (
    movie_language_id   int  auto_increment primary key,
    movie_id   int  not null,
    language_id   int  not null,
    constraint fk_mlanguages_movies foreign key (movie_id) references movies (movie_id),
    constraint fk_mlanguages_languages foreign key (language_id) references languages (language_id)
);

insert into movie_languages (movie_id,language_id) value (?,?);

create table movie_dimensions (
    movie_dimension_id   int  auto_increment primary key,
    movie_language_id   int  not null,
    dimension   int  not null,
    constraint fk_mdimensions_mlanguages foreign key (movie_language_id) references movie_languages (movie_language_id)
);

insert into movie_dimensions (movie_language_id,dimension) value (?,?);

create table movie_clips (
    movie_clip_id   int  auto_increment primary key,
    movie_language_id   int  not null,
    clip   char(100) not null,
    clip_type   bool not null,
    constraint fk_mclips_mlanguages foreign key (movie_language_id) references movie_languages (movie_language_id)
);

create table movie_cast (
    movie_cast_id   int  auto_increment primary key,
    movie_id   int  not null,
    actor_id   int  not null,
    constraint fk_mcast_movies foreign key (movie_id) references movies (movie_id),
    constraint fk_mcast_actors foreign key (actor_id) references actors (actor_id)    
);

create table shows (
    show_id	 int auto_increment primary key,
    movie_dimension_id   int  not null,
    screen_id   int  not null, 
    schedule   datetime not null,
    bookings   int  not null default 0,
    constraint fk_shows_mdimensions foreign key (movie_dimension_id) references movie_dimensions (movie_dimension_id),
    constraint fk_shows_screens foreign key (screen_id) references screens (screen_id)
);

create table show_price (
    show_price_id   int  auto_increment primary key,
    show_id	 int not null,
    level_id   int  not null,
    price   int  not null,
    constraint fk_showprice_shows foreign key (show_id) references shows (show_id),
    constraint fk_showprice_levels foreign key (level_id) references levels (level_id)
);

create table bookings (
    booking_id   int  auto_increment primary key,
    show_price_id   int  not null,
    seat_numbers   varchar(1000) not null,
    booking_time   datetime not null,
    seat_count   int  not null,
    constraint fk_bookings_showprice foreign key (show_price_id) references show_price (show_price_id)
);

