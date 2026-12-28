CREATE TABLE Users2 (
    user_id INT PRIMARY KEY,
    name VARCHAR(255)
);

INSERT INTO Users2 (user_id, name)
VALUES
    (1, 'Alice'),
    (2, 'a'),
    (3, 'Z'),
    (4, 'john doe'),
    (5, 'Alice-Bob'),
    (6, 'ALICE'),
    (7, 'bob'),
    (8, 'áLicé'),
    (9, 'alice'),
    (10, ' Alice'),
    (11, 'alice bob charlie'),
    (12, 'émmá');

SELECT * FROM Users2;