-- Hər departament üzrə işçilərin orta maaşını tap və yalnız orta maaşı 8000-dən böyük olan departamentləri göstər.
SELECT
    DEPARTMENT_ID,
    AVG(SALARY) AS AVG_SALARY
FROM
    HR.EMPLOYEES
GROUP BY
    DEPARTMENT_ID
HAVING
    AVG(SALARY) > 8000;