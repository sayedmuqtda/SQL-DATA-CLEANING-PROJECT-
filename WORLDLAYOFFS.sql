SELECT * FROM worldlayoff..layoff

SELECT * INTO layoff1
FROM worldlayoff..layoff
WHERE 1 = 0
SELECT * FROM layoff1
INSERT layoff1
SELECT * FROM worldlayoff..layoff
SELECT *  FROM layoff1

--سوينا جدول ثاني حتى نحافظ على الاصلي خاف نحتاجه 

-- REMOVE DUBLICATE 
--HOW TO FIND IF THERE IS ANY DUBLICATES 
WITH layoffDub AS (
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off,
percentage_laid_off, date, stage, country, funds_raised_milLions
ORDER BY company) AS rownum
FROM layoff1 
)
SELECT * FROM layoffDub
WHERE rownum >1

-- HOW TO DELETE THE DUBLICATES 

WITH layoffDub AS (
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off,
percentage_laid_off, date, stage, country, funds_raised_milLions
ORDER BY company) AS rownum
FROM layoff1 
)
DELETE  FROM layoffDub
WHERE rownum >1
 -- WHEN WE DELETE THE ROW FROM THE CTE IT WILL BE DELETED FROM THE ACTUALL TABLE

 -- STANDERIZING DATA
 UPDATE layoff1
 SET industry = TRIM(industry)
 

 --WHEN THERE IS UN-UNIFIED CATOGRY WE SHOULD UNITE ALL THE CORSPONDING CATOGORES
 SELECT DISTINCT INDUSTRY  FROM layoff1
 ORDER BY industry

 UPDATE layoff1
 SET industry = 'Crypto'
 WHERE industry LIKE '%Crypto%'

 UPDATE layoff1
 SET industry = 'Finance'
 WHERE industry LIKE 'Fin-Tech'

 SELECT DISTINCT country  FROM layoff1
 ORDER BY 1

 UPDATE layoff1
 SET country = 'United States'
 WHERE country LIKE 'United States.'

 --DATE FORMATING 
 -- 101 is the date formte type

 SELECT date FROM layoff1
 UPDATE layoff1
 SET date = CONVERT(DATE, date, 101)
 
 -- dealing with nulls
  SELECT *
 FROM layoff1
 WHERE location IS NULL

 SELECT *
 FROM layoff1
 WHERE company LIKE 'Carvana'

 --UPDATE layoff1
 --SET industry = 'Travel'
 --WHERE company LIKE 'Airbnb'

 -- UPDATE layoff1
 --SET industry = 'Consumer'
 --WHERE company LIKE 'Juul'

 -- UPDATE layoff1
 --SET industry = 'Transportation'
 --WHERE company LIKE 'Carvana'

 --هاي الطريقة ارتب واختصر بهواي 

 UPDATE T1
 SET T1.industry = T2.industry
 FROM layoff1 AS T1
 JOIN layoff1 AS T2
 ON T1.company = T2.company
 AND T1.location = T2.location
 WHERE (T1.industry IS NULL OR T1.industry = '')
 AND T2.industry IS NOT NULL

 --REMOVE ROWS WHEN BOTH THE TOTAL AND PERCENTAGE IS NULL

 DELETE 
 FROM layoff1
  WHERE (percentage_laid_off LIKE 'NULL' OR percentage_laid_off IS NULL OR percentage_laid_off LIKE '')
 AND (total_laid_off LIKE 'NULL' OR total_laid_off IS NULL OR total_laid_off LIKE '')

--SEC PROJECT

SELECT  SUM(total_laid_off) OVER(ORDER BY DATE), date
 FROM layoff1  

 GROUP BY country, DATE
 ORDER BY DATE
