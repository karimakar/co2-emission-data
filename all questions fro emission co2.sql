USE co2;

SELECT  top 9 * FROM co2_emission;

-- how have global emissions of carbon dioxide co2 changed over time?
SELECT year ,sum(co2) as Sum_co2 FROM co2_emission
GROUP BY year
ORDER BY sum(co2) desc;

-- who emits the most co2 each year ?
SELECT country,year,sum(co2) total_co2 FROM co2_emission
GROUP BY year,country
ORDER BY sum(co2) DESC

-- where in the world doses the average person emit the most carbon dioxide co2 each year?

SELECT year,country,co2_per_capita FROM co2_emission
ORDER BY co2_per_capita DESC ;

-- how have global emissions of carbon dioxide 
-- co2 from fossil fuels and land use changed over time?




--- retrive all data 
SELECT co2_including_luc FROM co2_emission
------------------------from table co2_emission----------------------------------------------
SELECT year,
SUM(co2_including_luc) as total_co2_including_luc,
SUM(co2_including_luc_growth_abs) as total_co2_including_luc_growth_abs , 
SUM(co2_including_luc_per_unit_energy) as total_co2_including_luc_per_unit_energy,
SUM(co2_including_luc_per_gdp) as total_co2_including_luc_per_gdp,
SUM(co2_including_luc_per_capita) as total_co2_including_luc_per_capita,
SUM(co2_including_luc_growth_prct) as total_co2_including_luc_growth_prct
FROM co2_emission 
GROUP BY year
ORDER BY total_co2_including_luc_growth_abs desc

------------------------table of gas_metahne_dioxide---------------
SELECT year,
SUM(coal_co2) ,
sum(cumulative_coal_co2) total_cumulative_coal_co2 , 
sum(cumulative_gas_co2 ) total_cumulative_gas_co2, 
sum(cumulative_luc_co2) total_cumulative_luc_co2
FROM [coal_cumulative co2] 
GROUP BY year
 
 ---------- from table gas_methane_nitrouoxide-------------
SELECT year,   
 SUM(land_use_change_co2) total_land_use_change_co2, 
SUM(gas_co2) total_gas_co2, 
SUM(land_use_change_co2_per_capita)  total_land_use_change_co2_per_capita,
SUM(methane) total_methane
FROM gas_methane_nitrouoxide
GROUP BY year


SELECT year,SUM(share_global_coal_co2) total_share_global_coal_co2 
FROM [oil_share co2] GROUP BY year ORDER BY SUM(share_global_coal_co2) 

SELECT year,
SUM(COALESCE(share_global_cumulative_coal_co2,0)) total_share_global_cumulative_coal_co2,
SUM(share_global_coal_co2) total_share_global_coal_co2
FROM [share_global _cumulative_co2] 
GROUP BY year



SELECT TOP 2 *  FROM [share_global _cumulative_co2] 

-- share_global_cumulative_gas_co2  share_global_cumulative_luc_co2
SELECT TOP 3 * FROM share_global_temprature_co2
-- share_global_gas_co2
