


SELECT tweet_id, CHAR_LENGTH(content)
FROM Tweets;


SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;
