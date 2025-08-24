-- Hər işçinin maaşını 10% artırılmış halda göstər.
SELECT
    FIRST_NAME, LAST_NAME
    SALARY, SALARY * 1.1 SALARY_PLUS_10PERC 
FROM
    HR.EMPLOYEES