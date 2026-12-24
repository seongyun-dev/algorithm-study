# 사원별 성과금 정보 조회
# 사번, 성명, 평가 등급, 성과금 조회
# 평가등급 GRADE, 성과금 컬럼명 BONUS
WITH CASE1 AS (
    SELECT
        EMP_NO,
        CASE
            WHEN AVG(SCORE) >= 96 THEN "S"
            WHEN AVG(SCORE) >= 90 THEN "A"
            WHEN AVG(SCORE) >= 80 THEN "B"
            ELSE "C"
        END AS GRADE
    FROM HR_GRADE
    GROUP BY EMP_NO
),
CASE2 AS (
    SELECT
        HR.EMP_NO,
        HR.EMP_NAME,
        C1.GRADE,
        CASE
            WHEN C1.GRADE = "S" THEN 0.2
            WHEN C1.GRADE = "A" THEN 0.15
            WHEN C1.GRADE = "B" THEN 0.1
            ELSE 0
        END AS BONUS_SCORE,
        HR.SAL
    FROM CASE1 C1
    JOIN HR_EMPLOYEES HR
        ON C1.EMP_NO = HR.EMP_NO 
)
SELECT 
    EMP_NO,
    EMP_NAME,
    GRADE,
    (SAL * BONUS_SCORE) AS BONUS
FROM CASE2;
    