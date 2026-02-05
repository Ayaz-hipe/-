INSERT INTO genre(name) VALUES 
('Rock'),
('Pop'),
('Hip-Hop'),
('Jazz'),
('Electronic')
ON CONFLICT (name) DO NOTHING;

INSERT INTO artist(name) VALUES 
('The Beatles'),
('Taylor Swift'),
('Kendrick Lamar'),
('Miles Davis'),
('Daft Punk'),
('Adele'),
('Ed Sheeran')
ON CONFLICT DO NOTHING;

INSERT INTO album(title, release_year) VALUES 
('Abbey Road', 1969),
('1989', 2014),
('To Pimp a Butterfly', 2015),
('Kind of Blue', 1959),
('Random Access Memories', 2013),
('25', 2015),
('÷ (Divide)', 2017),
('The Dark Side of the Moon', 1973)
ON CONFLICT DO NOTHING;

INSERT INTO artistgenre (artist_id, genre_id)
SELECT a.id, g.id
FROM artist a, genre g
WHERE (a.name = 'The Beatles' AND g.name IN ('Rock', 'Pop'))
   OR (a.name = 'Taylor Swift' AND g.name = 'Pop')
   OR (a.name = 'Kendrick Lamar' AND g.name = 'Hip-Hop')
   OR (a.name = 'Miles Davis' AND g.name = 'Jazz')
   OR (a.name = 'Daft Punk' AND g.name IN ('Electronic', 'Pop'))
   OR (a.name = 'Adele' AND g.name = 'Pop')
   OR (a.name = 'Ed Sheeran' AND g.name = 'Pop')
ON CONFLICT DO NOTHING;

INSERT INTO albumartist (album_id, artist_id)
SELECT al.id, ar.id
FROM album al, artist ar
WHERE (al.title = 'Abbey Road' AND ar.name = 'The Beatles')
   OR (al.title = '1989' AND ar.name = 'Taylor Swift')
   OR (al.title = 'To Pimp a Butterfly' AND ar.name = 'Kendrick Lamar')
   OR (al.title = 'Kind of Blue' AND ar.name = 'Miles Davis')
   OR (al.title = 'Random Access Memories' AND ar.name = 'Daft Punk')
   OR (al.title = '25' AND ar.name = 'Adele')
   OR (al.title = '÷ (Divide)' AND ar.name = 'Ed Sheeran')
   OR (al.title = 'The Dark Side of the Moon' AND ar.name = 'The Beatles');

INSERT INTO track (title, duration, album_id)
SELECT 
    track.title,
    track.duration,
    album.id
FROM (
    VALUES 
        ('Come Together', 259, 'Abbey Road'),
        ('Something', 182, 'Abbey Road'),
        ('Maxwells Silver Hammer', 207, 'Abbey Road'),
        ('Oh! Darling', 207, 'Abbey Road'),
        ('Shake It Off', 219, '1989'),
        ('Blank Space', 231, '1989'),
        ('Style', 231, '1989'),
        ('King Kunta', 234, 'To Pimp a Butterfly'),
        ('Alright', 307, 'To Pimp a Butterfly'),
        ('These Walls', 307, 'To Pimp a Butterfly'),
        ('So What', 562, 'Kind of Blue'),
        ('Freddie Freeloader', 588, 'Kind of Blue'),
        ('Get Lucky', 369, 'Random Access Memories'),
        ('Instant Crush', 337, 'Random Access Memories'),
        ('Hello', 295, '25'),
        ('Send My Love', 223, '25'),
        ('Shape of You', 233, '÷ (Divide)'),
        ('Castle on the Hill', 261, '÷ (Divide)'),
        ('Speak to Me', 67, 'The Dark Side of the Moon'),
        ('Breathe', 163, 'The Dark Side of the Moon'),
        ('On the Run', 223, 'The Dark Side of the Moon')
) AS track(title, duration, album_title)
JOIN album ON track.album_title = album.title
ON CONFLICT DO NOTHING;

INSERT INTO collection (title, release_year) VALUES 
('Best of 2010s', 2020),
('Classic Rock Collection', 2018),
('Jazz Legends', 2021),
('Pop Hits 2022', 2022),
('Essential Hip-Hop', 2019),
('Electronic Vibes', 2023);

INSERT INTO collectiontrack (collection_id, track_id)
SELECT c.id, t.id
FROM collection c, track t
WHERE (c.title = 'Best of 2010s' AND t.title IN ('Shake It Off', 'Blank Space', 'King Kunta', 'Alright', 'Get Lucky', 'Hello', 'Shape of You'))
   OR (c.title = 'Classic Rock Collection' AND t.title IN ('Come Together', 'Something', 'Maxwells Silver Hammer', 'Speak to Me', 'Breathe'))
   OR (c.title = 'Jazz Legends' AND t.title IN ('So What', 'Freddie Freeloader'))
   OR (c.title = 'Pop Hits 2022' AND t.title IN ('Shake It Off', 'Blank Space', 'Style', 'Hello', 'Send My Love', 'Shape of You', 'Castle on the Hill'))
   OR (c.title = 'Essential Hip-Hop' AND t.title IN ('King Kunta', 'Alright', 'These Walls'))
   OR (c.title = 'Electronic Vibes' AND t.title IN ('Get Lucky', 'Instant Crush', 'On the Run'))
ON CONFLICT DO NOTHING;