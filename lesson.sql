--list patients in kingston 
SELECT 
PatientId,
AdmittedDate,
DischargeDate,
DATEDIFF(DAY,AdmittedDate,DischargeDate) AS LengthofStay,
DATEADD(WEEK,-2,AdmittedDate) AS Reminderdate,
DATEADD(MONTH,3,DischargeDate) AS Apptdate,
Hospital,
Ward,
Tariff
FROM PatientStay
WHERE Hospital IN ( 'Kingston', 'PRUH')
--ORDER BY Hospital ASC,Ward ASC,Tariff DESC 
ORDER BY PatientId DESC
-- AND Ward LIKE '%SURGERY%'
-- AND AdmittedDate BETWEEN '2024-02-27' AND '2024-03-02'
-- AND Tariff >= 6
--OR Hospital='PRUH'
--AND Ward='Dermatology'


SELECT
    Hospital
    Ward
    ,COUNT(*) as numberofpatients
    ,SUM(Tariff) as total
from PatientStay
GROUP BY Hospital,Ward





SELECT 
PatientId
,AdmittedDate
,h.Hospital
,HospitalType
,HospitalSize
 FROM PatientStay ps LEFT JOIN DimHospital h on ps.Hospital=h.Hospital
WHERE h.HospitalType='Teaching'

SELECT * FROM DimHospital

SELECT
    ps.PatientId
    ,ps.AdmittedDate
    ,h.Hospital    
    ,h.HospitalType
    ,h.HospitalSize
FROM
    PatientStay  ps Right JOIN DimHospitalBad h ON ps.Hospital = h.Hospital
WHERE HospitalType = 'Teaching'
