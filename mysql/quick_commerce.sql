select * from quick_commerce_data;
select company,
count(Order_ID) as Total_Orders,
round(avg(Order_Value),2) as Avg_Order_Value,
round(avg(Delivery_Time_Min),2) as Avg_Delivery_Time,
round(avg(Customer_Rating),2) as Avg_Customer_Rating from quick_commerce_data 
group by Company order by Total_Orders desc;
select city,
count(Order_ID) as Order_Count,
round(avg(Distance_Km),2) as Avg_Distance,
round(avg(Delivery_Time_Min),2) as Avg_Delivery_Time from quick_commerce_data
where City!='Unknown' group by city order by Avg_delivery_Time desc limit 10;
select Payment_Method,
count(Order_ID) as Order_Count,
sum(Order_Value) as Total_revenue,
round(avg(Delivery_Time_min),2) as Avg_Delivery_Time from quick_commerce_data
group by Payment_Method order by Total_revenue desc;
