-- Social Media Engagement

CREATE OR REPLACE VIEW posts AS
   SELECT *, Likes + Shares + Comments AS engagement
   FROM read_csv_auto('SocialMediaPosts.csv');

-- 1. How large is the dataset and how much engagement does it contain?
SELECT COUNT(*) AS posts, COUNT(DISTINCT UserID) AS authors,
       ROUND(AVG(engagement), 2) AS avg_engagement,
       ROUND(100 * AVG(CAST(HasMedia AS DOUBLE)), 1) AS media_pct
FROM posts;

-- 2. How does average engagement compare by platform?
SELECT Platform, COUNT(*) AS posts, ROUND(AVG(engagement), 2) AS avg_engagement
FROM posts GROUP BY Platform ORDER BY avg_engagement DESC;

-- 3. How does engagement differ between posts with and without media within each platform?
SELECT Platform, HasMedia, COUNT(*) AS posts, ROUND(AVG(engagement), 2) AS avg_engagement
FROM posts GROUP BY Platform, HasMedia ORDER BY Platform, HasMedia;

-- 4. Which posting hours average the most engagement among hours with at least 10 posts?
SELECT HOUR(PostDate) AS posting_hour, COUNT(*) AS posts,
       ROUND(AVG(engagement), 2) AS avg_engagement
FROM posts GROUP BY posting_hour HAVING COUNT(*) >= 10 ORDER BY avg_engagement DESC;

-- 5. Which are the three highest-engagement posts per platform?
WITH ranked AS (
    SELECT Platform, PostID, engagement,
           ROW_NUMBER() OVER (PARTITION BY Platform ORDER BY engagement DESC, PostID) AS position
    FROM posts
)
SELECT * FROM ranked WHERE position <= 3 ORDER BY Platform, position;
