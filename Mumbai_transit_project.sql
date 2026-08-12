




#KPI 1: What is the platform capacity at each station?
select platform_count , station_name, line from stations;

#KPI 2: What is the total platform infrastructure per line?
select sum(platform_count), line from stations
group by line ;


#Category: Trains (Service Reliability)KPI 3: Which line has the highest average delay?
select t.line, avg(d.delay_minutes) as avg_delay_mins 
from delay_incidents d
join trains t on  d.train_id = t.train_id 
group by t.line 
order by avg_delay_mins desc;

#KPI 4: Do faster trains delay more or less than slower ones?
select avg(d.delay_minutes) as avg_delay, t.train_type from trains t
 join delay_incidents d on d.train_id= t.train_id 
 group by t.train_type ;

#KPI 5: Which trains have recurring delay problems (more than 1 incident)?
 select t.train_id , count(d.delay_id) as delays from trains t join delay_incidents d on d.train_id = t.train_id
 group by train_id having delays>1 order by delays desc;
 
 #Category: Ticket Sales (Revenue & Demand)
 
 #KPI 6: What is the peak ticket-purchase hour of the day?
select hour(purchase_time) as hour_of_the_day , count(*) as ticket_sold
from ticket_sales group by hour_of_the_day order by ticket_sold Desc;

#KPI 7: How many tickets were sold per passenger type?
select count(ticket_id) as tickets_sold, passenger_type  from ticket_sales 
group by passenger_type;

#KPI 8: Which are the top 5 stations by ticket revenue?

 SELECT s.station_name, SUM(ts.fare) AS ticket_revenue 
FROM ticket_sales ts 
JOIN stations s ON ts.station_id = s.station_id
GROUP BY s.station_name
ORDER BY ticket_revenue DESC
LIMIT 5;

 #KPI 9: How does revenue compare between Mumbai and Navi Mumbai zones?
 select sum(ts.fare), s.zone from stations s join ticket_sales ts on s.station_id=ts.station_id 
 group by s.zone;

#KPI 10: What is the total revenue per line?
select sum(ts.fare), s.line from stations s join ticket_sales ts on s.station_id = ts.station_id
group by s.line;

#KPI 11: What is the average fare by passenger type?
select avg(fare), passenger_type from ticket_sales group by passenger_type;

#KPI 12: What is the monthly ticket sales trend?
select date_format(purchase_date, '%Y-%m') as month , count(*) as tickets_sold, sum(fare) as revenue from ticket_sales 
group by month  
order  by month;

#KPI 13: Which stations bought only season passes (Monthly/Quarterly)?
SELECT ticket_id, passenger_type, fare
FROM ticket_sales
WHERE passenger_type IN ('Monthly Pass', 'Quarterly Pass');

#KPI 14: What are the top 10 highest-value tickets, and how do I paginate through results?
select ticket_id, passenger_type, fare from ticket_sales
order by fare desc 
limit 10;

#KPI 15: How do stations rank by revenue within their own line?
SELECT s.line, s.station_name,
SUM(ts.fare) AS total_revenue,
RANK() OVER (PARTITION BY s.line ORDER BY SUM(ts.fare) DESC) AS revenue_rank
FROM ticket_sales ts
JOIN stations s ON ts.station_id = s.station_id   -- INNER JOIN
GROUP BY s.line, s.station_name;

#Category: Delays/Incidents (Operational Risk)

# KPI 16: What are the most common delay reasons per line?
select t.line , d.reason , count(*) as incident_count from delay_incidents d 
join trains t on t.train_id=d.train_id
group by t.line, d.reason
order by t.line , incident_count desc;

#KPI 17: Which delays were severe (over 30 minutes)?
select * from delay_incidents where delay_minutes>30;

#KPI 18: How do delays break down by severity category?
SELECT
    CASE
        WHEN delay_minutes < 10 THEN 'Minor'
        WHEN delay_minutes <= 25 THEN 'Moderate'
        ELSE 'Severe'
    END AS delay_category,
    COUNT(*) AS incident_count
FROM delay_incidents
GROUP BY delay_category
ORDER BY incident_count DESC;

#KPI 19: What is the average delay rounded up, by line? (rounding functions)
select t.line, ceil(avg(d.delay_minutes)) as avg_delay_rounded_up 
from delay_incidents  d
inner join trains t on d.train_id=t.train_id
group by line;


#KPI 20: What is the average fare rounded down, by passenger type?
select passenger_type, FLOOR(avg(fare)) as avg_fare_rounded_down
from ticket_sales
group by passenger_type;


#KPI 21: Which delays were caused by weather or track issues?
SELECT delay_id, reason, delay_minutes
FROM delay_incidents
WHERE reason IN ('Heavy Rainfall', 'Track Maintenance');

#Category: Data Quality & Formatting 

#KPI 22: Which stations start with "V"? (pattern matching)
select station_name from stations where station_name like 'V%';
# reasons where fault

#KPI 23: Which delay reasons mention "Fault"?
select reason from delay_incidents where reason like '%Fault%';

#KPI 24: How do I ensure data integrity — no negative fares allowed?
Alter table ticket_sales
add constraint check_fare_positive check(fare>0);


#KPI 25: How can I build a readable station label for reporting? (string concatenation)
select concat(station_name,'(',line,'Line)') as station_label from stations;

#KPI 26: How many days ago was each ticket purchased?
select ticket_id	, purchase_date, datediff(curdate(),purchase_date) as days_since_purchase from ticket_sales;

select * from stations;
select line, platform_count from stations
order by platform_count  desc
limit 1 offset 4;

select count(station_name) , line from stations
group by line;

select * from ticket_sales;
select  * from ticket_sales ts  left join trains t on ts.train_id=t.train_id
left join delay_incidents d on t.train_id= d.train_id;









