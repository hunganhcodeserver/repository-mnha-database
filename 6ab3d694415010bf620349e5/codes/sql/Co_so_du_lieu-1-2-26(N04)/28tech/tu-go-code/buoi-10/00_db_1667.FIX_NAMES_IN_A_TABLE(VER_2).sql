CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(255)
);

INSERT INTO Users (user_id, name)
VALUES
    (1, 'aLice'),
    (2, 'bOB');

SELECT * FROM Users;