-- Ən yüksək maaş alan 3 işçinin adını və maaşını göstər.
SELECT
    FIRST_NAME,
    SALARY
FROM
    HR.EMPLOYEES
ORDER BY
    SALARY DESC
FETCH FIRST 3 ROWS ONLY;