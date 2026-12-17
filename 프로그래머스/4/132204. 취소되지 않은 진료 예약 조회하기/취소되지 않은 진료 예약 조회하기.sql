# 2022년 4월 13일 취소되지 않은 흉부외과 (CS) 진료 예약 내역 조회
# 진료예약번호, 환자이름, 환자번호, 진료과코드, 의사이름, 진료예약일시 
# 진료예약일시 기준 오름차순
# PATIENT 환자번호, 환자이름, 성별코드, 나이, 전화번호
# DOCTOR 의사이름, 의사ID, 면허번호, 고용일자, 진료과코드, 전화번호
# APPOINTMENT 진료 예약일시, 진료예약번호, 환자번호, 진려과코드, 의사ID, 예약취소여부, 예약취소날짜
# 취소되지 않은 -> APNT_CNCL_YN = N
# APNT_YMD = '2022-04-13'
WITH CASE1 AS (
    SELECT 
        A.APNT_NO,
        P.PT_NAME,
        P.PT_NO,
        A.APNT_YMD,
        A.MDDR_ID,
        A.MCDP_CD
    FROM APPOINTMENT A
    JOIN PATIENT P
        ON A.PT_NO = P.PT_NO
    WHERE A.APNT_CNCL_YN = 'N'
        AND A.APNT_YMD >= '2022-04-13'
        AND A.APNT_YMD <  '2022-04-14'
        AND MCDP_CD = 'CS'
)
SELECT 
    C1.APNT_NO AS APNT_NO,
    C1.PT_NAME AS PT_NAME,
    C1.PT_NO AS PT_NO,
    C1.MCDP_CD AS MCDP_CD,
    D.DR_NAME AS DR_NAME,
    C1.APNT_YMD AS APNT_YMD
FROM CASE1 C1
JOIN DOCTOR D
    ON C1.MDDR_ID = D.DR_ID
ORDER BY C1.APNT_YMD ASC;