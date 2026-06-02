use cluster_project

select *
from [cluster project]

--wat_lat,wat_lon
---wat_lat=latitude*total deamnd
--wat_lon=longitude*total demand
 

select * ,Destination_Latitude*Total_Demand as wat_lat,
          Destination_Longitude*Total_Demand as wat_lon
into #table_01
from [cluster project]

select ClusterNo,
SUM(wat_lat) as sum_wat_lat,
SUM(wat_lat) as sum_wat_lon,
COUNT(*) as count_store,
SUM(Total_Demand) as sum_TD,
SUM (wat_lat)/SUM(Total_Demand) as warehouse_lat,
SUM (wat_lon)/SUM(Total_Demand) as warehouse_lon,
'wh '+ cast (ClusterNo as varchar )as 'wh_number'
into #table02
from #table_01
group by ClusterNo
having COUNT(*)>15


delete from [cluster project]
where Total_Demand is null;

select *
from [cluster project]

select* 
from INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME= 'cluster project';


select *
from #table02

select *
from [input data cluster]

select warehouse_lat as wat_lat_0,
        warehouse_lon as wat_lon_0 into #loc_1
from #table02
where ClusterNo= 0

select warehouse_lat as wat_lat_2,
        warehouse_lon as wat_lon_2 into #loc_2
from #table02
where ClusterNo= 2

select warehouse_lat as wat_lat_3,
        warehouse_lon as wat_lon_3 into #loc_3
from #table02
where ClusterNo= 3

select* from #loc_1
select* from #loc_2
select* from #loc_3

select* from #loc_1
cross join #loc_2
cross join #loc_3

select* from [input data cluster]
cross join #loc_1
cross join #loc_2
cross join #loc_3


