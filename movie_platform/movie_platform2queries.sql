CREATE TABLE movies (
    movieID Serial PRIMARY KEY,
    movie_name VARCHAR(100) NOT NULL,
	movie_description VARCHAR(1000) NOT NULL,
    movie_year INT Not Null
)

select * from movies
Alter table movies
add status bit

Update movies
set status='1'

drop table movies
Insert Into movies(movie_name,movie_description,movie_year)
Values
('Kirpi Sonic 3 Sonic the Hedgehog 3',
'Süpersonik hızlarda koşabilen mavi bir kirpi olan Sonic''in maceralarını konu alan bu heyecan verici film serisinde, Sonic''in maceralarının sınırları zorlanıyor. Sonic, her zamanki gibi enerjik ve cesur kişiliğiyle tanınırken, bu kez karşısında daha önce hiç deneyimlemediği türden bir düşman buluyor. Gizemli ve güçlü bir varlık olan Shadow, Sonic ve arkadaşları için ciddi bir tehdit oluşturuyor. Shadow''un sahip olduğu benzersiz ve şaşırtıcı yetenekler, Sonic''i ve ekibinden Knuckles ile Tails''i oldukça zorluyor. ',
2024),
('Deadpool & Wolverine Deadpool 3', 
'Wade Wilson’ın paralı asker günleri, sivri dili kadar hızlı bir şekilde ardında kalmıştır. Deadpool maskesini dolaba asıp sıradan bir hayata uyum sağlamaya çabalarken, evrene yakışır bir kaosun kapıyı çalması uzun sürmez. Bu film, tam da bu noktada vites yükseltiyor. Wade’in karşısına çıkan tehdit, eski usul bir kabadayıdan fazlasıdır; dünya çapında dengeleri değiştirebilecek bir karanlık enerjiyi barındırmaktadır.',
2024
)

CREATE TABLE persons (
    personID Serial PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL
);
select * from persons
insert into persons(fullname)
values
('Jeff Fowler'),
('Ben Schwartz'), 
('Idris Elba'), 
('Jim Carrey'), 
('Keanu Reeves'),
('Shawn Levy'),
('Emma Corrin'),
('Hugh Jackman'), 
('Matthew Macfadyen'), 
('Ryan Reynolds')

CREATE TABLE roles (
    roleID Serial PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL -- 'Oyuncudusa rol adi', 'Yönetmen', 'Senarist'
);
select * from roles
insert into roles(role_name)
values
('Oyuncu'),
('Yönetmen'),
('Senarist'),
('Yapımcı')

CREATE TABLE genres(
	genreID Serial Primary Key,
	genre_name VarChar(50) Not NULL
);
select * from genres
insert into genres(genre_name)
values
('Aksiyon'),
('Komedi'),
('Macera'),
('Korku')


create table movieGenre(
	movieID Int,
	genreID Int,
	Foreign Key (movieID) References movies(movieID),
	Foreign Key (genreID) References genres(genreID)
)
select * from genres
select * from movies
insert Into movieGenre(movieID, genreID)
Values
(2,1),
(2,2),
(2,3),

(1,1),
(1,2),
(1,3)

Create table moviePersonRole(
	movieID Int,
	personID Int,
	roleID Int,
	Foreign Key (movieID) References movies(movieID),
	Foreign Key (personID) References persons(personID),
	Foreign Key (roleID) References roles(roleID)
)
select * from movies
select * from persons
select * from roles
Insert into moviePersonRole(movieID,personID,roleID)
Values
(2,6,2),
(2,7,1),
(2,8,1),
(2,9,1),
(2,10,1),

(1,1,2),
(1,2,1),
(1,3,1),
(1,4,1),
(1,5,1)

Create view Tablo as
Select m.movie_name As Name,
	m.movie_description as Description,
	m.movie_year as Year,
	STRING_AGG(DISTINCT CASE WHEN r.role_name='Cast' THEN p.fullname END, ', ') AS Cast,
    STRING_AGG(DISTINCT CASE WHEN r.role_name='Director' THEN p.fullname END, ', ') AS Directors,
    STRING_AGG(DISTINCT CASE WHEN r.role_name='Screenwriter' THEN p.fullname END, ', ') AS Screenwriters,
	STRING_AGG(DISTINCT g.genre_name, ', ') AS Genres
from movies m
Join moviePersonRole mpr On m.movieID=mpr.movieID 
Join persons p On mpr.personID=p.personID
Join roles r On mpr.roleID=r.roleID

Join movieGenre mg On m.movieID=mg.movieID
Join genres g On mg.genreID=g.genreID
where m.status='1'
Group by m.movieID

select * from Tablo
drop view Tablo
