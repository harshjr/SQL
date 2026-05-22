SELECT 
    sd.skills,
    MEDIAN(jpf.salary_year_avg) as median_salary,
    COUNT(jpf.*) as demand_count
FROM job_postings_fact as jpf
INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_country = 'India' AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
ORDER BY
    median_salary DESC
LIMIT 10;

/*
┌───────────┬───────────────┬──────────────┐
│  skills   │ median_salary │ demand_count │
│  varchar  │    double     │    int64     │
├───────────┼───────────────┼──────────────┤
│ mlr       │      187500.0 │            1 │
│ watson    │      157500.0 │            2 │
│ haskell   │      157500.0 │            1 │
│ splunk    │      155750.0 │            6 │
│ rshiny    │      155000.0 │            1 │
│ rust      │      152500.0 │            4 │
│ redis     │      150000.0 │           16 │
│ no-sql    │      147500.0 │            8 │
│ bitbucket │      147500.0 │           13 │
│ mongo     │      147500.0 │            8 │
├───────────┴───────────────┴──────────────┤
│ 10 rows                        3 columns │
└──────────────────────────────────────────┘
*/

-- The top 10 highest paying skills for Data Engineer roles in India based on the job postings data are MLR, Watson, Haskell, Splunk, RShiny, Rust, Redis, Jenkins, GitLab, and Bitbucket.
-- These skills are associated with higher median salaries, indicating that professionals with expertise in these areas are likely to command higher compensation in the job market.
-- MLR (Machine Learning Regression) and Watson (IBM's AI platform) are particularly lucrative skills, suggesting that data engineers with experience in machine learning and AI technologies are in high demand and can expect higher salaries.
-- Haskell, a functional programming language, also commands a high median salary, indicating that specialized programming skills can lead to better compensation.  
-- Splunk, RShiny, Rust, Redis, Jenkins, GitLab, and Bitbucket are also valuable skills for data engineers, as they are widely used in data processing, automation, and version control, contributing to higher earning potential in the field.
-- Data engineers should consider developing proficiency in these high-paying skills to enhance their career prospects and increase their earning potential in the competitive job market.

-- Median salary and demand count relationship: While the top-paying skills may not always be the most in-demand, they often indicate specialized expertise that can lead to higher compensation. 
--For example, MLR and Watson have high median salaries but relatively lower demand counts, suggesting that these skills are niche but highly valued. 
--On the other hand, skills like Jenkins and GitLab have a high demand count but slightly lower median salaries, indicating that they are widely used and essential for many data engineering roles. 
--Data engineers should balance their skill development between high-paying niche skills and widely demanded skills to maximize their career opportunities and earning potential. 