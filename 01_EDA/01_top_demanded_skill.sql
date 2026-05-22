SELECT 
    sd.skills,
    COUNT(*) as demand_count
FROM job_postings_fact as jpf 
INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE 
    jpf.job_country = 'India' AND jpf.job_title_short LIKE '%Data%Engineer%'
GROUP BY
    sd.skills
ORDER BY
    demand_count DESC
LIMIT 10;

/*
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        36651 │
│ python     │        33435 │
│ aws        │        21412 │
│ azure      │        19956 │
│ spark      │        19705 │
│ databricks │        11278 │
│ snowflake  │        10783 │
│ java       │        10699 │
│ hadoop     │        10527 │
│ pyspark    │        10008 │
├────────────┴──────────────┤
│ 10 rows         2 columns │
└───────────────────────────┘
*/

-- Python, SQL, AWS, Azure, Spark, Databricks, Snowflake, Java, Hadoop, and PySpark are the top 10 most demanded skills for Data Engineer roles in India based on the job postings data.
-- These skills are essential for data engineers to manage, process, and analyze large datasets effectively, and they are highly sought after by employers in the data engineering field.
-- The high demand for these skills indicates that professionals with expertise in these areas are likely to have better job prospects and career growth opportunities in the data engineering domain.
-- Employers are looking for candidates who can work with cloud platforms (AWS, Azure), big data technologies (Spark, Hadoop), and programming languages (Python, SQL, Java) to build and maintain data pipelines and infrastructure.
-- Data engineers should focus on developing proficiency in these top skills to enhance their employability and stay competitive in the job market.