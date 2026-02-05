--Задание 2
--1. Самый длительниый трек
SELECT title,duration FROM track
ORDER BY duration DESC
LIMIT 1;

--2. Треки не менее 3,5 минут
SELECT title, duration FROM track
WHERE duration >= 210
ORDER BY duration;

--3. Сборники в период с 2018-2020 г(включительно)
SELECT title, release_year FROM collection
WHERE release_year BETWEEN 2018 AND 2020
ORDER BY release_year;

--4. Исполнители, чье имя состоит из одного слова
SELECT name FROM artist WHERE name !~ '[ -]';

--5 Слово "мой" или "my" в названии трека
SELECT title FROM track WHERE title ILIKE '%мой%' OR title ILIKE '%my%';

-- Задание 3
-- 1. Количество исполнителей в каждом жанре
SELECT g.name, COUNT(ag.artist_id) 
FROM genre g
LEFT JOIN artistgenre ag ON g.id = ag.genre_id
GROUP BY g.name;

-- 2. Количество треков 2019-2020
SELECT COUNT(*) 
FROM track t
JOIN album a ON t.album_id = a.id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность по альбомам
SELECT a.title, AVG(t.duration)::INTEGER
FROM album a
JOIN track t ON a.id = t.album_id
GROUP BY a.title;

-- 4. Исполнители без альбомов 2020
SELECT name FROM artist
WHERE id NOT IN (
    SELECT aa.artist_id FROM albumartist aa
    JOIN album a ON aa.album_id = a.id
    WHERE a.release_year = 2020
);

-- 5. Сборники с The Beatles
SELECT DISTINCT c.title 
FROM collection c
JOIN collectionTrack ct ON c.id = ct.collection_id
JOIN track t ON ct.track_id = t.id
JOIN album a ON t.album_id = a.id
JOIN albumArtist aa ON a.id = aa.album_id
JOIN artist ar ON aa.artist_id = ar.id
WHERE ar.name = 'The Beatles';


-- Задание 4
-- 1. Альбомы с исполнителями >1 жанра
SELECT a.title FROM Album a
JOIN AlbumArtist aa ON a.id = aa.album_id
JOIN artistgenre ag ON aa.artist_id = ag.artist_id
GROUP BY a.id, a.title
HAVING COUNT(DISTINCT ag.genre_id) > 1;

-- 2. Треки не в сборниках
SELECT t.title FROM Track t
LEFT JOIN CollectionTrack ct ON t.id = ct.track_id
WHERE ct.track_id IS NULL;

-- 3. Исполнители самого короткого трека
SELECT ar.name FROM Track t
JOIN Album a ON t.album_id = a.id
JOIN AlbumArtist aa ON a.id = aa.album_id
JOIN Artist ar ON aa.artist_id = ar.id
WHERE t.duration = (SELECT MIN(duration) FROM Track);

--4. Названия альбомов, содержащих наименьшее количество треков
WITH counts AS (
    SELECT a.id, a.title, COUNT(t.id) as cnt
    FROM Album a
    LEFT JOIN Track t ON a.id = t.album_id
    GROUP BY a.id, a.title
)
SELECT title FROM counts
WHERE cnt = (SELECT MIN(cnt) FROM counts);