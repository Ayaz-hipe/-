CREATE TABLE IF NOT EXISTS genre (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artist (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artistgenre (
    artist_id INTEGER REFERENCES artist(id),
    genre_id INTEGER REFERENCES genre(id),
    CONSTRAINT pk_artist_genre PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE IF NOT EXISTS album (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    release_year INTEGER,
    CONSTRAINT chk_album_release_year
        CHECK (release_year BETWEEN 1900 AND EXTRACT(YEAR FROM CURRENT_DATE) + 1)
);

CREATE TABLE IF NOT EXISTS albumartist (
    album_id INTEGER REFERENCES album(id),
    artist_id INTEGER REFERENCES artist(id),
    CONSTRAINT pk_album_artist PRIMARY KEY (album_id, artist_id)
);

CREATE TABLE IF NOT EXISTS track (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    duration INTEGER NOT NULL,
    album_id INTEGER NOT NULL REFERENCES album(id),
    CONSTRAINT chk_track_duration
        CHECK (duration BETWEEN 1 AND 3600),
    CONSTRAINT chk_track_title_length
        CHECK (LENGTH(TRIM(title)) >= 1)
);

CREATE TABLE IF NOT EXISTS collection (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    release_year INTEGER,
    CONSTRAINT chk_collection_release_year
        CHECK (release_year BETWEEN 1900 AND EXTRACT(YEAR FROM CURRENT_DATE) + 1),
    CONSTRAINT unq_collection_title_year UNIQUE (title, release_year)
);

CREATE TABLE IF NOT EXISTS collectiontrack (
    collection_id INTEGER REFERENCES collection(id),
    track_id INTEGER REFERENCES track(id),
    CONSTRAINT pk_collection_track PRIMARY KEY (collection_id, track_id)
);