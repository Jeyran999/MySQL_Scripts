-- Ən yüksək maaş alan işçi ilə ən aşağı maaş alan işçinin adını və maaş fərqini tap.
SELECT
    (
        SELECT
            FIRST_NAME
            || ' '
            || LAST_NAME
        FROM
            HR.EMPLOYEES
        WHERE
            SALARY = (
                SELECT
                    MAX(SALARY)
                FROM
                    HR.EMPLOYEES
            )
    ) AS HIGHEST_PAID,
    (
        SELECT
            FIRST_NAME
            || ' '
            || LAST_NAME
        FROM
            HR.EMPLOYEES
        WHERE
            SALARY = (
                SELECT
                    MIN(SALARY)
                FROM
                    HR.EMPLOYEES
            )
    ) AS LOWEST_PAID,
    (
        SELECT
            MAX(SALARY) - MIN(SALARY)
        FROM
            HR.EMPLOYEES
    ) AS SALARY_DIFFERENCE
FROM
    DUAL;