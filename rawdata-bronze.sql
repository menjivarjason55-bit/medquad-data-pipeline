-- step 1 import raw data
-- encountered an issue where the automated csv import returned
-- 21,309 records instead of the expected 16,412 records.
-- fixed the issue by adding the escape setting to properly
-- handle quotation marks within the medical answers.
-- verified that the corrected import returned 16,412 records.
create or replace table medquad_bronze as
select *
from read_files(
    '/Volumes/workspace/default/my_files/medquad.csv',
    format => 'csv',
    header => true,
    multiLine => true,
    escape => '"'
);

-- step 2 preview records
select *
from medquad_bronze
limit 10;

-- step 3 count records
select count(*)
from medquad_bronze;

-- step 4 describe columns
describe medquad_bronze;

-- step 5 check for duplicates
select count(*)
from (
    select distinct *
    from medquad_bronze
) as unique_data;

-- step 6 check for null values
select *
from medquad_bronze
where question is null
or answer is null
or source is null
or focus_area is null;
