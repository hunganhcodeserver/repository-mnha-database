CREATE TABLE Spotify (
    id INT PRIMARY KEY,
    track_name VARCHAR(255) NOT NULL,
    artist VARCHAR(100) NOT NULL
);

INSERT INTO Spotify (id, track_name, artist)
VALUES
(303651, 'Heart Won''t Forget', 'Sia'),
(1046089, 'Shape of you', 'Ed Sheeran'),
(33445, 'I''m the one', 'DJ Khaled'),
(811266, 'Young Dumb & Broke', 'DJ Khalid'),
(505727, 'Happier', 'Ed Sheeran');

-- Kiểm tra dữ liệu
SELECT * FROM Spotify;