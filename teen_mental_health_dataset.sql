SELECT * FROM hr_analysis.teen_mental_health_dataset;
use hr_analysis;
SELECT 
  gender,
  AVG(stress_level) AS avg_stress,
  AVG(anxiety_level) AS avg_anxiety,
  AVG(addiction_level) AS avg_addiction,
  AVG(sleep_hours) AS avg_sleep,
  AVG(daily_social_media_hours) AS avg_social_media,
  COUNT(*) AS total_people
FROM teen_mental_health_dataset
GROUP BY gender;

SELECT * FROM teen_mental_health_dataset
WHERE stress_level > 7 
  AND anxiety_level > 7 
  AND depression_label = 'Yes';
SELECT social_interaction_level, COUNT(*) AS total
FROM teen_mental_health_dataset;
GROUP BY social_interaction_level
ORDER BY total DESC;
