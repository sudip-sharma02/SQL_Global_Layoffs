-- Data Cleaning --

select *
from world_layoff.layoffs;

-- 1. Remove duplicates
-- 2. standardize the data
-- 3. null values or blank values
-- 4. Remove any column


CREATE table  world_layoff.layoffs_staging
LIKE world_layoff.layoffs;   

select *
from world_layoff.layoffs_staging;

INSERT world_layoff.layoffs_staging -- inserting the layoffs data into the layoffs_staging 
SELECT *
FROM world_layoff.layoffs;

-- Starting project ie cleaning the data
 
select *,
ROW_NUMBER() over(
partition by company, industry, total_laid_off, percentage_laid_off, `date`) as row_num
from world_layoff.layoffs_staging;

with duplicate_cte as 
(
select *,
ROW_NUMBER() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, stage, country, funds_raised_millions, `date`) as row_num
from world_layoff.layoffs_staging
)
select *
from duplicate_cte
where row_num > 1;


select *
from world_layoff.layoffs_staging
where company = 'Casper';



CREATE TABLE `world_layoff`.`layoffs_staging2` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);

select *
from world_layoff.layoffs_staging2
where row_num > 1;

select *
from world_layoff.layoffs_staging2;

insert into world_layoff.layoffs_staging2
select *,
ROW_NUMBER() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, stage, country, funds_raised_millions, `date`) as row_num
from world_layoff.layoffs_staging;

SET SQL_SAFE_UPDATES = 0;

delete
from world_layoff.layoffs_staging2
where row_num > 1;

select *
from world_layoff.layoffs_staging2
where row_num > 1;


-- Standardizing Data --

select company , trim(company)
from world_layoff.layoffs_staging2;

update  world_layoff.layoffs_staging2
set company =  trim(company);

select distinct industry
from world_layoff.layoffs_staging2
;

update world_layoff.layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';

select distinct country, trim(trailing '.' from country)
from world_layoff.layoffs_staging2
order by 1 ;

update  world_layoff.layoffs_staging2
set country =  trim(trailing '.' from country)
where country like 'United States%';

select `date`
from world_layoff.layoffs_staging2;


update  world_layoff.layoffs_staging2
set `date` =  str_to_date(`date`, '%m/%d/%Y');


Alter table world_layoff.layoffs_staging2
modify column `date` Date;


select *
from world_layoff.layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select *
from world_layoff.layoffs_staging2
where industry is null
or industry = '';


select *
from world_layoff.layoffs_staging2
where company = 'Airbnb';


-- it looks like airbnb is a travel, but this one just isn't populated.
-- I'm sure it's the same for the others. What we can do is
-- write a query that if there is another row with the same company name, it will update it to the non-null industry values
-- makes it easy so if there were thousands we wouldn't have to manually check them all

-- we should set the blanks to nulls since those are typically easier to work with
UPDATE world_layoff.layoffs_staging2
SET industry = NULL
WHERE industry = '';


-- now if we check those are all null

SELECT *
FROM world_layoff.layoffs_staging2
WHERE industry IS NULL 
OR industry = ''
ORDER BY industry;


-- now we need to populate those nulls if possible

UPDATE world_layoff.layoffs_staging2 t1
JOIN world_layoff.layoffs_staging2 t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

-- and if we check it looks like Bally's was the only one without a populated row to populate this null values
SELECT *
FROM world_layoff.layoffs_staging2
WHERE industry IS NULL 
OR industry = ''
ORDER BY industry;

-- test here with the prevous query
select *
from world_layoff.layoffs_staging2
where company = 'Airbnb';


-- Total layoffs by company
SELECT company, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY company
ORDER BY total_layoffs DESC;

-- Layoffs by year
SELECT YEAR(date) AS year, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY year
ORDER BY year;

-- Layoffs by industry
SELECT industry, SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE industry IS NOT NULL
GROUP BY industry
ORDER BY total_layoffs DESC;













