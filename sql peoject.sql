-- 1. Count & pct of F vs M that have OCD...Average Obsession score by number 
with data as (
 SELECT

Gender,
count('Patient ID') AS patient_count,
round(avg(`Y-BOCS Score (Obsessions)`),2) AS avg_obs_score

FROM hosp_schema.`hospital data`
group by 1
order by 2
)
SELECT
sum(case when Gender= 'Female' then patient_count else 0 end) as count_female, 
sum(case when Gender= 'Male' then patient_count else 0 end) as count_male,


round(sum(case when Gender= 'Female' then patient_count else 0 end)/
(sum(case when Gender= 'Female' then patient_count else 0 end)+sum(case when Gender= 'Male' then patient_count else 0 end))*100,2)
as pct_female,


round(sum(case when Gender= 'Male' then patient_count else 0 end)/
(sum(case when Gender= 'Female' then patient_count else 0 end)+sum(case when Gender= 'Male' then patient_count else 0 end))*100,2)
as pct_male

FROM data
;



-- 2. Count of by ethnicities and their respective Average obsession score

SELECT 
Ethnicity,
count(`Patient ID`) AS patient_count,
avg(`Y-BOCS Score (Obsessions)`) AS obs_score
FROM hosp_schema.`hospital data`
GROUP BY 1
ORDER BY 2;


-- 3. What is the most common Obsession Type (Count) & it's respective Average Obsession Score

Select
`Obsession Type`,
count(`Patient ID`) as patient_count,
round(avg(`Y-BOCS Score (Obsessions)`),2) as obs_score
from hosp_schema.`hospital data`
group by 1
Order by 2
;

 -- 4. What is the most common Compulsion type (Count) & it's respective Average Obsession Score

Select
`Compulsion Type`,
count(`Patient ID`) as patient_count,
round(avg(`Y-BOCS Score (Obsessions)`),2) as obs_score
from hosp_schema.`hospital data`
group by 1
Order by 2
 ;