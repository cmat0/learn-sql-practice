CREATE DATABASE record_company;
USE record_company;
CREATE TABLE bands (
	id INT NOT NULL AUTO_INCREMENT,
	name VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
    );
CREATE TABLE albums(
	id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    release_year INT,
    band_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (band_id) REFERENCES bands(id)
);

INSERT INTO bands (name)
VALUES ('Iron Maiden');

INSERT INTO bands (name)
VALUES ('Kid Kapichi'),('Le Sserafim'),('The Reytons');

SELECT * FROM bands ORDER BY name DESC;

INSERT INTO albums (name, release_year, band_id)
VALUES ('This Time Next Year', 2019, 2),
	   ('There Goes the Neighbourhood', 2022, 2),
       ('Alcopops and Charity Shops', 2018, 4),
       ('This Time Next Year', 2019, 3),
       ('Test Album', NULL, 1);
       
SELECT * FROM albums;

SELECT DISTINCT name FROM albums;

UPDATE albums 
SET name = 'ANTIFRAGILE' WHERE id = 4;

SELECT * FROM albums;

SELECT * FROM albums
WHERE release_year < 2020;

SELECT * FROM albums
WHERE release_year IS NULL;

DELETE FROM albums WHERE id = 5;

SELECT * FROM albums;

SELECT * FROM bands
INNER JOIN albums ON bands.id = albums.band_id;

SELECT AVG(release_year) FROM albums;

SELECT band_id, COUNT(band_id) FROM albums
GROUP BY band_id;

SELECT b.name AS band_name, COUNT(a.id) AS num_albums
FROM bands AS b
LEFT JOIN albums AS a ON b.id = a.band_id
GROUP BY b.id;