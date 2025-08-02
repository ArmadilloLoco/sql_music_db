-- 1. Заполнение таблицы данными
-- Исполнители
INSERT INTO artists (name, description) VALUES
('No Doubt', 'Musical style are ska punk, pop rock, new wave, reggae fusion'),
('Lady Gaga', 'Оne of the best selling music artists of all time'),
('Drake', 'Credited with popularizing R&B sensibilities in hip-hop music'),
('Daft Punk', 'They achieved popularity as part of the French house movement');

-- Жанры
INSERT INTO genres (name) VALUES
('Rock'),
('Pop'),
('Hip-hop'),
('Electronic');

-- Связать исполнителей с жанрами
INSERT INTO artist_genres (artist_id, genre_id) VALUES
(1, 1), -- No Doubt - Rock
(1, 2), -- No Doubt - Pop
(2, 2), -- Lady Gaga - Pop
(2, 4), -- Lady Gaga - Electronic
(3, 2), -- Drake - Pop
(3, 3), -- Drake - Hip-hop
(4, 2), -- Daft Punk - Pop
(4, 4); -- Daft Punk - Electronic

-- Добавляем альбомы (не менее 3)
INSERT INTO albums (title, release_year) VALUES
('Rock Steady', 2001),
('The Fame Monster', 2009),
('Certified Lover Boy', 2021),
('Random Access Memories', 2013),
('Chromatica', 2020);

-- Связываем альбомы с исполнителями
INSERT INTO album_artists  (album_id, artist_id) VALUES
(1, 1), -- No Doubt
(2, 2), -- Lady Gaga
(3, 3), -- Drake
(4, 4), -- Daft Punk
(5, 2); -- Lady Gaga

-- Треки
INSERT INTO tracks (title, duration, album_id) VALUES
('Hella Good', 242, 1),
('Bad Romance', 294, 2),
('Way 2 Sexy', 257, 3),
('Get Lucky', 369, 4),
('In My Head', 205, 1),
('Alejandro', 274, 2),
('Rain on Me', 242, 5);

-- Сборники
INSERT INTO compilations (title, release_year) VALUES
('Best Hits of the 00s', 2020),
('Dance Party', 2015),
('Most Sexy Songs', 2025),
('All Time Favourites', 2017);

-- Связываем сборники с треками (CompilationTracks)
INSERT INTO compilation_tracks  (compilation_id, track_id) VALUES
(1, 1), -- Best Hits of the 00s - Hella Good
(1, 2), -- Best Hits of the 00s - Bad Romance
(2, 2), -- Dance Party - Bad Romance
(2, 4), -- Dance Party - Get Lucky
(3, 3), -- Most Sexy Songs - Way 2 Sexy
(3, 4), -- Most Sexy Songs - Get Lucky
(4, 6), -- All Time Favourites - Alejandro
(4, 4); -- All Time Favourites - Get Lucky