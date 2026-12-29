CREATE DATABASE logistics_analytics;
USE logistics_analytics;

CREATE TABLE hubs (
    hub_id VARCHAR(10) PRIMARY KEY,
    hub_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(50),
    network_region VARCHAR(50),
    daily_sorting_capacity INT,
    storage_capacity_parcels INT,
    planned_agent_count INT
);

CREATE TABLE delivery_agents (
    agent_id VARCHAR(10) PRIMARY KEY,
    hub_id VARCHAR(10),
    agent_name VARCHAR(100),
    employment_type VARCHAR(30),
    vehicle_type VARCHAR(30),
    join_date DATE,
    target_shipments_per_day INT,
    agent_status VARCHAR(30),

    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE shipments (
    shipment_id VARCHAR(20) PRIMARY KEY,
    seller_id VARCHAR(20),
    origin_hub_id VARCHAR(10),
    destination_hub_id VARCHAR(10),
    origin_city VARCHAR(100),
    destination_city VARCHAR(100),
    payment_method VARCHAR(20),
    service_type VARCHAR(30),
    product_category VARCHAR(100),
    weight_kg DECIMAL(10,2),
    order_value DECIMAL(12,2),
    distance_km INT,
    order_datetime DATETIME,
    pickup_datetime DATETIME,
    origin_departure_datetime DATETIME,
    destination_arrival_datetime DATETIME,
    last_mile_dispatch_datetime DATETIME,
    promised_delivery_datetime DATETIME,
    actual_delivery_datetime DATETIME,
    return_completed_datetime DATETIME,
    closed_datetime DATETIME,
    shipment_status VARCHAR(30),
    agent_id VARCHAR(10),
    final_reason VARCHAR(100),

    FOREIGN KEY (origin_hub_id)
        REFERENCES hubs(hub_id),

    FOREIGN KEY (destination_hub_id)
        REFERENCES hubs(hub_id),

    FOREIGN KEY (agent_id)
        REFERENCES delivery_agents(agent_id)
);

CREATE TABLE shipment_costs (
    shipment_id VARCHAR(20) PRIMARY KEY,
    currency VARCHAR(10),
    quoted_shipping_fee DECIMAL(12,2),
    recognized_revenue DECIMAL(12,2),
    pickup_cost DECIMAL(12,2),
    sorting_cost DECIMAL(12,2),
    transport_cost DECIMAL(12,2),
    last_mile_cost DECIMAL(12,2),
    return_cost DECIMAL(12,2),
    total_operational_cost DECIMAL(12,2),

    FOREIGN KEY (shipment_id)
        REFERENCES shipments(shipment_id)
);

CREATE TABLE delivery_attempts (
    attempt_id VARCHAR(20) PRIMARY KEY,
    shipment_id VARCHAR(20),
    agent_id VARCHAR(10),
    attempt_number INT,
    attempt_datetime DATETIME,
    attempt_status VARCHAR(30),
    failure_reason VARCHAR(100),
    last_mile_distance_km DECIMAL(10,2),

    FOREIGN KEY (shipment_id)
        REFERENCES shipments(shipment_id),

    FOREIGN KEY (agent_id)
        REFERENCES delivery_agents(agent_id),

    UNIQUE (shipment_id, attempt_number)
);

CREATE TABLE customer_complaints (
    complaint_id VARCHAR(20) PRIMARY KEY,
    shipment_id VARCHAR(20),
    complaint_datetime DATETIME,
    complaint_category VARCHAR(100),
    channel VARCHAR(30),
    complaint_status VARCHAR(30),
    resolved_datetime DATETIME,
    customer_rating INT,

    FOREIGN KEY (shipment_id)
        REFERENCES shipments(shipment_id)
);

SHOW TABLES;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = ON;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE 'D:/Logistics_project/hubs.csv'
INTO TABLE hubs
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE 'D:/Logistics_project/delivery_agents.csv'
INTO TABLE delivery_agents
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE 'D:/Logistics_project/shipments.csv'
INTO TABLE shipments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    shipment_id,
    seller_id,
    origin_hub_id,
    destination_hub_id,
    origin_city,
    destination_city,
    payment_method,
    service_type,
    product_category,
    weight_kg,
    order_value,
    distance_km,
    order_datetime,
    @pickup,
    @origin_departure,
    @destination_arrival,
    @last_mile_dispatch,
    promised_delivery_datetime,
    @actual_delivery,
    @return_completed,
    @closed,
    shipment_status,
    @agent_id,
    @final_reason
)
SET
    pickup_datetime = NULLIF(@pickup, ''),
    origin_departure_datetime = NULLIF(@origin_departure, ''),
    destination_arrival_datetime = NULLIF(@destination_arrival, ''),
    last_mile_dispatch_datetime = NULLIF(@last_mile_dispatch, ''),
    actual_delivery_datetime = NULLIF(@actual_delivery, ''),
    return_completed_datetime = NULLIF(@return_completed, ''),
    closed_datetime = NULLIF(@closed, ''),
    agent_id = NULLIF(@agent_id, ''),
    final_reason = NULLIF(@final_reason, '');

LOAD DATA LOCAL INFILE 'D:/Logistics_project/shipment_costs.csv'
INTO TABLE shipment_costs
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


LOAD DATA LOCAL INFILE 'D:/Logistics_project/delivery_attempts.csv'
INTO TABLE delivery_attempts
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    attempt_id,
    shipment_id,
    agent_id,
    attempt_number,
    attempt_datetime,
    attempt_status,
    @failure_reason,
    last_mile_distance_km
)
SET failure_reason = NULLIF(@failure_reason, '');


LOAD DATA LOCAL INFILE 'D:/Logistics_project/customer_complaints.csv'
INTO TABLE customer_complaints
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    complaint_id,
    shipment_id,
    complaint_datetime,
    complaint_category,
    channel,
    complaint_status,
    @resolved_datetime,
    @customer_rating
)
SET
    resolved_datetime = NULLIF(@resolved_datetime, ''),
    customer_rating = NULLIF(@customer_rating, '');
    
    
    

SELECT 'hubs' AS table_name, COUNT(*) AS records
FROM hubs

UNION ALL

SELECT 'delivery_agents', COUNT(*)
FROM delivery_agents

UNION ALL

SELECT 'shipments', COUNT(*)
FROM shipments

UNION ALL

SELECT 'shipment_costs', COUNT(*)
FROM shipment_costs

UNION ALL

SELECT 'delivery_attempts', COUNT(*)
FROM delivery_attempts

UNION ALL

SELECT 'customer_complaints', COUNT(*)
FROM customer_complaints;



#1. Check for duplicate shipment IDs.
select shipment_id,count(*) as Duplicates from shipments group by shipment_id having count(*)>1;

#2. Check NULL values in important shipment columns.
SELECT *
FROM shipments
WHERE shipment_id IS NULL
   OR destination_city IS NULL
   OR payment_method IS NULL
   OR shipment_status IS NULL
   OR order_datetime IS NULL;

#3. Find distinct shipment statuses.
select distinct shipment_status from shipments;

#4. Find distinct payment methods.
select distinct payment_method from shipments;

#5. Find delivered shipments with missing delivery dates.
select * from shipments where shipment_status='Delivered' and actual_delivery_datetime is null;

#6. Find shipments delivered before their pickup dates.
select * from shipments where actual_delivery_datetime <= pickup_datetime;

#7. Check for negative operational costs.
select * from shipment_costs where total_operational_cost<0;

#8. Verify that total operational cost equals the sum of individual cost components.
select * from shipment_costs where (pickup_cost+sorting_cost+transport_cost+last_mile_cost+return_cost)<>total_operational_cost; 

#9. Find failed delivery attempts with missing failure reasons.
select * from delivery_attempts where attempt_status='Failed' and failure_reason is null;

#10. Check whether every shipment has a corresponding cost record.
SELECT s.shipment_id
FROM shipments AS s
LEFT JOIN shipment_costs AS sc
    ON s.shipment_id = sc.shipment_id
WHERE sc.shipment_id IS NULL;


#— Overall business KPIs
#1.	Calculate the total number of shipments.
select count(shipment_id) from shipments;

#2.	Calculate total delivered, cancelled, RTO and ongoing shipments.
select shipment_status,count(*) as Count from shipments group by shipment_status order by Count desc;
 
#3.	Calculate the delivery success rate to date.
select round(
sum(case when shipment_status='Delivered' then 1 else 0 End)*100.0 /count(*),2)
as delivary_Success_rate from shipments;

#4.	Calculate the RTO rate.
select round(
sum(case when shipment_status='RTO' then 1 else 0 End)*100.0/count(*),2)
as RTO_rate from shipments;

#5.	Calculate the on-time delivery rate among delivered shipments.
select round(
sum(case when promised_delivery_datetime>=actual_delivery_datetime then 1 else 0 End)*100.0 /
count(*) ,2
)as On_time_delivary_rate from shipments where shipment_status='Delivered';

#6.	Calculate the average delivery duration in days for successfully delivered shipments.
select round(
avg(datediff(actual_delivery_datetime,pickup_datetime)),2
) as avg_delivary_duration
from shipments where shipment_status='Delivered';

#7.	Calculate total recognized revenue, operational cost and contribution (revenue minus operational cost).
select sum(recognized_revenue),sum(total_operational_cost),sum(recognized_revenue-total_operational_cost)as contribution from shipment_costs ;

#8.	Calculate contribution margin percentage.
select sum(quoted_shipping_fee) from shipment_costs;
select round(
sum(recognized_revenue-total_operational_cost) *100.0/sum(recognized_revenue)
,2) as Contribution_margin from shipment_costs;

#9.	Calculate the average operational cost per shipment.
select avg(total_operational_cost) from shipment_costs;

#10.Calculate the first-attempt delivery success rate.
select round(
sum(case when attempt_status='Delivered' then 1 else 0 End)*100.0/count(*),2)
from delivery_attempts where attempt_number=1;


#2 — City-wise performance

#11.	Calculate the total shipments by destination city.
select destination_city,count(shipment_id) from shipments group by destination_city;

#12.	Calculate delivery success rates for each city and rank them from lowest to highest.
with city_performance as(
select destination_city,round(sum(case when shipment_status='Delivered' then 1 else 0 end)*100.0/count(*),2) as delivary_success
from shipments group by destination_city
)
select destination_city,delivary_success,rank() over(order by delivary_success) as Rank_city from city_performance;

#13.	Calculate city-wise RTO rates.
with city_RTO as(
select destination_city,round(sum(case when shipment_status='RTO' then 1 else 0 end)*100.0/count(*),2) as Rto_rate 
from shipments group by destination_city
)

select destination_city,Rto_rate,dense_rank() over(order by Rto_rate desc) from city_RTO;

#14.	Identify cities with the highest average delivery duration.
select destination_city,round(avg(datediff(actual_delivery_datetime,pickup_datetime)),2)as avg_delivary_duration 
from shipments group by destination_city order by avg_delivary_duration desc;

#15.	Calculate city-wise revenue, operational cost and contribution.
select s.destination_city,sum(sc.recognized_revenue) as revenue,sum(sc.total_operational_cost) as operational_cost
 ,sum(sc.recognized_revenue-sc.total_operational_cost) as contribution
from shipments as s left join shipment_costs as sc on s.shipment_id=sc.shipment_id group by s.destination_city;

#16.	Identify the city with the highest cost per shipment.
select s.destination_city,avg(sc.total_operational_cost) as hight_cost_per_shipment from shipments as s left join shipment_costs as sc 
on s.shipment_id=sc.shipment_id group by destination_city order by hight_cost_per_shipment desc limit 1;

#17.	Identify the three most common delivery failure reasons in each city
with failed_city as(
select destination_city,failure_reason,count(*) as failure_count from shipments left join delivery_attempts
on shipments.shipment_id=delivery_attempts.shipment_id
 where attempt_status='Failed' and failure_reason is not null group by destination_city,failure_reason 
 ),
 ranked_faileed as(select destination_city,failure_reason,failure_count,rank() over(partition by destination_city order by failure_count desc )as 
 fail_rank from failed_city)
 select * from ranked_faileed where fail_rank<=3 order by destination_city,fail_rank;


