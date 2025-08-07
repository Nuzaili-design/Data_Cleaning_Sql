-- Exploratory Data Analysis

SELECT * FROM layoffs_staging2;
 
SELECT max(total_laid_off),max(percentage_laid_off)
 FROM layoffs_staging2;
 
 SELECT * FROM layoffs_staging2
 WHERE percentage_laid_off = 1
 ORDER BY funds_raised_millions desc;
 
 SELECT country, SUM(total_laid_off) FROM 
 layoffs_staging2 group by country 
 order by 2 desc;
 
 SELECT YEAR(`date`), SUM(total_laid_off) FROM 
 layoffs_staging2 group by YEAR(`date`) 
 order by 1 desc;
 
 SELECT substring(`date`,1,7) as `month` ,sum(total_laid_off)
 from layoffs_staging2
 where substring(`date`,1,7) is not null
 group by `month`
 order by 1 asc;
 
  SELECT company, SUM(total_laid_off) FROM 
 layoffs_staging2 group by company 
 order by 2 desc;
 
  SELECT company,YEAR(`date`), SUM(total_laid_off) FROM 
 layoffs_staging2 group by company ,YEAR(`date`)
 order by 3 desc;
 
 
 
 WITH Company_Year(company ,years, total_laid_off) AS (
  SELECT company,YEAR(`date`), SUM(total_laid_off) FROM 
 layoffs_staging2 group by company ,YEAR(`date`)
 ), Company_Year_Rank AS
 (select * , dense_rank() over (partition by years order by total_laid_off desc) as Ranking
 from Company_Year
 where years is not null
 )
 select * from Company_Year_Rank
 where Ranking <= 5
 ; 