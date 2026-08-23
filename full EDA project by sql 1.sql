#    بناء جدول فرعي
create table  layoffs2   like layoffs ;
insert into layoffs2 
select *
from  layoffs
;
#               عدد التسريحات العمال فى كل شركه
select company,sum(total_laid_off)
from layoffs2
group by company
order by  sum(total_laid_off)   desc  
; 
#   علاقه الصناعه بتسريح العمال 
select industry,sum(total_laid_off)
from layoffs2
group by  industry
order by  sum(total_laid_off)   desc 
; 
#     الشركات التي افلست بسبب تسريح جميع العمال 
select company,sum(percentage_laid_off=1)
from layoffs2
group by  company
order by  sum(percentage_laid_off)   desc 
; 
#       ترتيب الدول علي حسب تسريح العمال مع تجاهل القيم الفارغه 
select  sum(total_laid_off),country
from layoffs2
group by country
having sum(total_laid_off) is not null
order by  sum(total_laid_off)  desc 
; 
#        اكثر مراحل التي تشهد تسريح الموظفين 
select   sum(total_laid_off)  , stage
from  layoffs2
group by  stage
having  stage is not null
order by  sum(total_laid_off)  desc 
; 
#            اكثر الشركات تلقت ضررا من تسريح العمال من الاكثر الي الاقل 
select   company ,sum(funds_raised_millions)
from  layoffs2
group by  company
order by  sum(funds_raised_millions)  desc 
; 
#             اكثر ينه تعرضا لافلاس الشركات  
 select     year(str_to_date(`date`,"%m/%d/%y")) as ddd,sum(percentage_laid_off=1)
from  layoffs2
group by  ddd
; 
#            اكثر الشركات تلقت ضررا من تسريح العمال من الاكثر الي الاقل 
select   company ,sum(funds_raised_millions)
from  layoffs2
group by  company
order by  sum(funds_raised_millions)  desc 
; 
#                 ترتيب الاشهر تدريجيا بناء علي عدد تسريح العمال 
select  sum(total_laid_off) ,substring(`date`,1,1) as wwe
from  layoffs2
group by  wwe 
having  wwe is not null
order by    sum(total_laid_off) desc 
; 
with qwe as(
select  sum(total_laid_off) as dfg ,substring(`date`,1,1) as wwe
from  layoffs2
group by  wwe 
having  wwe is not null
)
select  dfg, wwe , sum(dfg) over(order by wwe)
from   qwe ;
##     تسريح العمال كل سنه لكل شركه   
select   company ,
     year(str_to_DATE(`date`,'%m/%d/%Y' )) as dfg , 
      sum(total_laid_off) 
from  layoffs 
group by  company , dfg
;
###    حساب  اعلي 5 شركات تسريحات عملاء كل سنه 
with tabel_year as (
select   company ,
     year(str_to_DATE(`date`,'%m/%d/%Y' )) as dfg , 
      sum(total_laid_off) as dow
from  layoffs 
group by  company , dfg
),
tabel_ye   as  (
select    company ,
       dfg ,  
       dow ,
dENSE_RANK()   over(partition by   dfg  order by  dow desc )as alternative
from tabel_year
where   dfg is not null 
)
select   *
from   tabel_ye   
where   alternative<=5
;
#################################
select  *
from layoffs2
;