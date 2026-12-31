-- step 1 remove duplicates and incomplete records
create or replace table medquadmulti_silver as
select distinct *
from medquad_bronze
where question is not null
and answer is not null
and trim(question) != ''
and trim(answer) != '';

-- step 2 validate record count
select count(*)
from medquadmulti_silver;

-- step 3 check for missing questions or answers
select count(*)
from medquadmulti_silver
where question is null
or answer is null
or trim(question) = ''
or trim(answer) = '';

-- removed 48 duplicate records and 5 incomplete records
-- reduced the dataset from 16,412 to 16,359 records
-- verified that no missing questions or answers remained
