SELECT *,
row_number() OVER(
partition by company,industry,total_laid_off,percentage_laid_off, `date`)
As row_num
 FROM layoffs_staging;
 
 with duplicate_cte as (
 SELECT *,
row_number() OVER(
partition by company,location,industry,total_laid_off,percentage_laid_off, `date`,stage,country,funds_raised_millions)
As row_num
 FROM layoffs_staging
 )
 
 select * from duplicate_cte where row_num > 1;

select * from layoffs_staging where company = 'Casper';





with duplicate_cte as (
 SELECT *,
row_number() OVER(
partition by company,location,industry,total_laid_off,percentage_laid_off, `date`,stage,country,funds_raised_millions)
As row_num
 FROM layoffs_staging
 )
 
 select * from duplicate_cte where row_num > 1;
 
 
create table `layoffs_staging2` (
`company` text,
`location` text, 
`industry` text, 
`total_laid_off` int default null, 
`percentage_laid_off` text, 
`date` text, 
`stage` text,
`country` text, 
`funds_raised_millions` int default null, 
row_num int
) engine = InnoDB default charset= utf8mb4 collate=utf8mb4_0900_ai_ci;

select * from layoffs_staging2
where row_num  > 1;


insert into layoffs_staging2 select *,
row_number() OVER(
partition by company,location,industry,total_laid_off,percentage_laid_off, `date`,stage,country,funds_raised_millions)
As row_num
 FROM layoffs_staging;
 
 DELETE FROM layoffs_staging2
WHERE row_num  > 1;
 
 
select * from layoffs_staging2;

-- standardizing data

select company, TRIM(company)
from layoffs_staging2; 

update layoffs_staging2
set company = TRIM(company);


select distinct industry  
from layoffs_staging2;

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';

select distinct country, TRIM(TRAilING '.' FROM country)
from layoffs_staging2
order by 1;

update layoffs_staging2
set country = TRIM(TRAilING '.' FROM country)
where country like 'United States%';

 select `date`
from layoffs_staging2;

update layoffs_staging2
set `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

alter table layoffs_staging2
modify column `date` DATE;

select * from layoffs_staging2
where industry is  null 
;

select  t1.industry ,t2.industry
 from layoffs_staging2 t1
join layoffs_staging2 t2
on t1.company = t2.company
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

update layoffs_staging2 t1
join layoffs_staging2 t2
on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;

select * from layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

delete from layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;


ALTER Table layoffs_staging2
drop column row_num;

select * from layoffs_staging2;

