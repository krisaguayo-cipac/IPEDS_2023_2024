WITH labels AS (
  SELECT DISTINCT TRIM(VarName) AS var_name,
         ROUND(CAST(CodeValue AS DOUBLE), 4) AS code_num,
         TRIM(valuelabel) AS label
  FROM read_csv('/Users/joseaguayo-barragan/Documents/Data_projects/IPEDS_2023_2024/data/raw/C2024A/c2024_a_key/FrequenciesRV-Table 1.csv',
                all_varchar = true)
),
cip_data AS (
  SELECT DISTINCT cip_family,
         series_title
  FROM read_csv('/Users/joseaguayo-barragan/Documents/Data_projects/IPEDS_2023_2024/data/raw/Related Data/cip_series_2020.csv')
)
SELECT h.INSTNM    AS institution,
       h.STABBR    AS state,
       prog.label  AS program,
       cip.series_title AS "program family",  -- Renamed and moved next to program
       maj.label   AS major_type,
       lvl.label   AS award_level,
       a.CTOTALT AS total_awards,
       a.CTOTALM AS total_men,
       a.CTOTALW AS total_women,
       a.CAIANT  AS amer_indian_alaska_native_total,
       a.CAIANM  AS amer_indian_alaska_native_men,
       a.CAIANW  AS amer_indian_alaska_native_women,
       a.CASIAT  AS asian_total,
       a.CASIAM  AS asian_men,
       a.CASIAW  AS asian_women,
       a.CBKAAT  AS black_total,
       a.CBKAAM  AS black_men,
       a.CBKAAW  AS black_women,
       a.CHISPT  AS hispanic_total,
       a.CHISPM  AS hispanic_men,
       a.CHISPW  AS hispanic_women,
       a.CNHPIT  AS native_hawaiian_pacific_islander_total,
       a.CNHPIM  AS native_hawaiian_pacific_islander_men,
       a.CNHPIW  AS native_hawaiian_pacific_islander_women,
       a.CWHITT  AS white_total,
       a.CWHITM  AS white_men,
       a.CWHITW  AS white_women,
       a.C2MORT  AS two_or_more_races_total,
       a.C2MORM  AS two_or_more_races_men,
       a.C2MORW  AS two_or_more_races_women,
       a.CUNKNT  AS race_unknown_total,
       a.CUNKNM  AS race_unknown_men,
       a.CUNKNW  AS race_unknown_women,
       a.CNRALT  AS nonresident_total,
       a.CNRALM  AS nonresident_men,
       a.CNRALW  AS nonresident_women
FROM '/Users/joseaguayo-barragan/Documents/Data_projects/IPEDS_2023_2024/data/raw/C2024A/c2024_a_rv.csv' a
JOIN '/Users/joseaguayo-barragan/Documents/Data_projects/IPEDS_2023_2024/data/raw/hd2024/hd2024.csv' h
  ON a.UNITID = h.UNITID
LEFT JOIN labels prog
  ON prog.var_name = 'CIPCODE'  AND prog.code_num = ROUND(CAST(a.CIPCODE AS DOUBLE), 4)
LEFT JOIN labels maj
  ON maj.var_name  = 'MAJORNUM' AND maj.code_num = a.MAJORNUM
LEFT JOIN labels lvl
  ON lvl.var_name  = 'AWLEVEL'  AND lvl.code_num = a.AWLEVEL
LEFT JOIN cip_data cip
  ON cip.cip_family = 
     CASE 
       WHEN a.CIPCODE IS NOT NULL AND a.CIPCODE != '' AND INSTR(a.CIPCODE, '.') > 0 THEN 
         CAST(SUBSTR(a.CIPCODE, 1, INSTR(a.CIPCODE, '.') - 1) AS VARCHAR)
       ELSE 
         NULL 
     END  -- Join condition with handling for empty values
WHERE a.CIPCODE IS NOT NULL AND a.CIPCODE != '' AND INSTR(a.CIPCODE, '.') > 0  -- Filter out invalid CIPCODE values
ORDER BY state
;