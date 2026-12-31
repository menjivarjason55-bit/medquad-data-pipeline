-- step 1 create gold table
create or replace table medquadmulti_gold as
select focus_area,
       count(*) as total_questions
from medquadmulti_silver
group by focus_area;

-- step 2 display the top 10 medical topics
select *
from medquadmulti_gold
order by total_questions desc
limit 10;

-- step 3 validate total records
select sum(total_questions)
from medquadmulti_gold;

-- grouped medical questions by their focus area
-- verified that all 16,359 silver records were accounted for
-- confirmed that no records were lost during aggregation
