-- 2. SELECT-запрос
-- 2.1. Название и продолжительность самого длительного трека
SELECT title, duration
FROM tracks
ORDER BY duration DESC
LIMIT  1;

-- 2.2. Название треков, продолжительность которых не менее 3,5 минут (210 сек.).
SELECT title, duration
FROM tracks
WHERE duration >= 210;

-- 2.3. Названия сборников, вышедших в период с 2018 по 2020 год включительно.
SELECT title, release_year
FROM compilations
WHERE release_year BETWEEN 2018 AND 2020;

-- 2.4. Исполнители, чьё имя состоит из одного слова.
SELECT name
FROM artists
WHERE name NOT LIKE '% %';

-- 2.5. Название треков, которые содержат слово «мой» или «my».
SELECT title
FROM tracks
WHERE LOWER(title) LIKE '% my %' OR LOWER(title) LIKE '% мой %';

-- 3. SELECT-запрос
-- 3.1. Количество исполнителей в каждом жанре.
SELECT g.name, COUNT(ag.artist_id)
FROM genres g
LEFT JOIN artist_genres ag on g.genre_id = ag.genre_id
GROUP BY g.name;

-- 3.2. Количество треков, вошедших в альбомы 2019–2020 годов.
SELECT a.title, COUNT(t.title), a.release_year
FROM tracks t
LEFT JOIN albums a on t.album_id = a.album_id
GROUP BY a.title, a.release_year
HAVING a.release_year BETWEEN 2019 AND 2020;

-- 3.3. Средняя продолжительность треков по каждому альбому.
SELECT a.title, AVG(t.duration), a.release_year
FROM tracks t
LEFT JOIN albums a ON t.album_id = a.album_id
GROUP BY a.title, a.release_year;

-- 3.4. Все исполнители, которые не выпустили альбомы в 2020 году.
SELECT ar.name
FROM artists ar
WHERE ar.artist_id NOT IN (
	SELECT aa.artist_id
	FROM album_artists aa
	LEFT JOIN albums al ON al.album_id = aa.album_id
	WHERE al.release_year = 2020
);

-- 3.5. Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).
SELECT c.title, c.release_year
FROM compilations c
LEFT JOIN compilation_tracks ct ON c.compilation_id = ct.compilation_id
LEFT JOIN tracks t ON ct.track_id = t.track_id
LEFT JOIN albums al ON t.album_id = al.album_id
LEFT JOIN album_artists aa ON aa.album_id = al.album_id
LEFT JOIN artists ar ON aa.artist_id = ar.artist_id 
WHERE ar.name = 'Lady Gaga';

-- 4. SELECT-запрос
-- 4.1. Названия альбомов, в которых присутствуют исполнители более чем одного жанра.
SELECT al.title, ar.name
FROM albums al
LEFT JOIN album_artists aa ON al.album_id = aa.album_id
LEFT JOIN artists ar ON aa.artist_id = ar.artist_id
LEFT JOIN artist_genres ag ON ar.artist_id = ag.artist_id
GROUP BY  al.title, ar.name
HAVING COUNT(ag.genre_id) > 1;

-- 4.2. Наименования треков, которые не входят в сборники.
SELECT t.title AS track_title
FROM Tracks t
LEFT JOIN compilation_tracks ct ON t.track_id = ct.track_id
WHERE ct.track_id IS NULL;

-- 4.3. Исполнитель или исполнители, написавшие самый короткий по продолжительности трек, — теоретически таких треков может быть несколько.
SELECT DISTINCT ar.name AS artist_name
FROM Artists ar
JOIN album_artists aa ON ar.artist_id = aa.artist_id
JOIN albums al ON aa.album_id = al.album_id
JOIN tracks t ON al.album_id = t.album_id
WHERE t.duration = (
    SELECT MIN(duration) FROM tracks
);

-- 4.4. Названия альбомов, содержащих наименьшее количество треков.
SELECT a.title AS album_title
FROM albums a
JOIN tracks t ON a.album_id = t.album_id
GROUP BY a.album_id, a.title
HAVING COUNT(t.track_id) = (
    SELECT COUNT(track_id)
    FROM Tracks
    GROUP BY album_id
    ORDER BY COUNT(track_id)
    LIMIT 1
);