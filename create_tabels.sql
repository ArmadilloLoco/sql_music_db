-- 1. Создание таблицы жанров
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Создание таблицы исполнителей
CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 3. Создание связующей таблицы "Исполнитель-Жанр" (многие-ко-многим)
CREATE TABLE artist_genres (
    artist_id INTEGER REFERENCES artists(artist_id) ON DELETE CASCADE,
    genre_id INTEGER REFERENCES genres(genre_id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

-- 4. Создание таблицы альбомов
CREATE TABLE albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INTEGER
);

-- 5. Создание связующей таблицы "Исполнитель-Альбом" (многие-ко-многим)
CREATE TABLE album_artists (
    album_id INTEGER REFERENCES albums(album_id) ON DELETE CASCADE,
    artist_id INTEGER REFERENCES artists(artist_id) ON DELETE CASCADE,
    PRIMARY KEY (album_id, artist_id)
);

-- 6. Создание таблицы треков
CREATE TABLE tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    duration INTEGER NOT NULL, -- в секундах
    album_id INTEGER REFERENCES albums(album_id) ON DELETE CASCADE,
);

-- 7. Создание таблицы сборников
CREATE TABLE compilations (
    compilation_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INTEGER
);

-- 8. Создание связующей таблицы "Сборник-Трек" (многие-ко-многим)
CREATE TABLE compilation_tracks (
    compilation_id INTEGER REFERENCES compilations(compilation_id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES tracks(track_id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id)
);