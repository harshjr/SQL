SELECT 
    sd.skills,
    MEDIAN(jpf.salary_year_avg) as median_salary,
    COUNT(jpf.*) as demand_count,
    LN(median_salary) * LN(demand_count) as optimal_score -- Defination of Natural Logarithm (LN) is used to calculate the optimal score by multiplying the natural logarithm of median salary and demand count. This approach helps to balance the influence of both factors, giving a more comprehensive view of the skill's value in the job market.
FROM job_postings_fact as jpf
INNER JOIN skills_job_dim as sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_country = 'India' AND salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
ORDER BY
    optimal_score DESC
LIMIT 25;

/*
┌────────────┬───────────────┬──────────────┬────────────────────┐
│   skills   │ median_salary │ demand_count │   optimal_score    │
│  varchar   │    double     │    int64     │       double       │
├────────────┼───────────────┼──────────────┼────────────────────┤
│ python     │       96773.0 │          700 │  75.20721005174595 │
│ sql        │       96773.0 │          673 │  74.75563933941926 │
│ azure      │       96100.0 │          327 │  66.42905023975415 │
│ aws        │       93600.0 │          328 │  66.31138511492021 │
│ spark      │      120000.0 │          281 │  65.94195065417567 │
│ r          │     105991.75 │          216 │  62.19797288959579 │
│ java       │      110500.0 │          180 │ 60.304617683365926 │
│ hadoop     │       96773.0 │          179 │ 59.551828701048315 │
│ tableau    │      104625.0 │          170 │  59.36026608846855 │
│ databricks │       91154.5 │          170 │ 58.652416144833644 │
│ power bi   │       95636.5 │          160 │  58.20366573053367 │
│ excel      │       80000.0 │          172 │  58.11409004497276 │
│ nosql      │      131000.0 │          123 │  56.70174017232113 │
│ kafka      │      121802.5 │          124 │ 56.446249865988584 │
│ snowflake  │      111175.0 │          121 │  55.72162284899856 │
│ sql server │      121852.5 │          116 │  55.66723440736325 │
│ airflow    │      134241.0 │          107 │ 55.173921661965714 │
│ gcp        │       83999.5 │          129 │ 55.103304304024135 │
│ scala      │       96773.0 │          118 │ 54.768047755965554 │
│ docker     │       96100.0 │          105 │  53.39556003656042 │
│ git        │      128682.0 │           93 │   53.3264841378526 │
│ mongodb    │       96773.0 │           90 │  51.65836988124245 │
│ tensorflow │       91154.5 │           92 │ 51.640232495643005 │
│ kubernetes │      100514.5 │           88 │   51.5702218671981 │
│ redshift   │      103586.5 │           82 │  50.88950904020348 │
├────────────┴───────────────┴──────────────┴────────────────────┤
│ 25 rows                                              4 columns │
└────────────────────────────────────────────────────────────────┘
*/

-- The top 25 optimal skills for Data Engineer roles in India based on the job postings data are Python, SQL, Azure, AWS, Spark, R, Java, Hadoop, Tableau, Databricks, Power BI, Excel, NoSQL, Kafka, Snowflake, SQL Server, Airflow, GCP, Scala, Docker, Git, MongoDB, TensorFlow, Kubernetes, and Redshift.
-- These skills are ranked based on an optimal score that considers both the median salary and demand count, providing a comprehensive view of their value in the job market.
-- Python and SQL are the top optimal skills, indicating that they are not only in high demand but also associated with competitive salaries, making them essential for data engineers to master.
-- Cloud platforms like Azure and AWS also rank highly, reflecting the importance of cloud computing skills in the data engineering field, as they enable professionals to manage and process large datasets effectively.
-- Big data technologies such as Spark and Hadoop are also among the top optimal skills, highlighting their significance in handling and analyzing large volumes of data, which is a critical aspect of data engineering roles.
-- Data engineers should focus on developing proficiency in these optimal skills to enhance their career prospects and increase their earning potential in the competitive job market, as these skills are likely to provide a strong return on investment in terms of both job opportunities and salary potential.
-- The optimal score helps to identify skills that offer a balance between high demand and high compensation, guiding data engineers in prioritizing their skill development efforts to maximize their career growth and success in the field.

-- what Natural Logrithm does is it helps to balance the influence of both median salary and demand count by reducing the impact of extreme values.
-- This way, skills that have a very high median salary but low demand, or vice versa, will not disproportionately dominate the ranking, allowing for a more balanced assessment of the skills' overall value in the job market. 
-- By using the natural logarithm, we can ensure that both factors contribute to the optimal score in a way that reflects their relative importance without being skewed by outliers