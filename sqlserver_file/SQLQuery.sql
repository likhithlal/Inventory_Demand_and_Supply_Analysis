create database test_env

use test_env

select * from [dbo].[Products]

select * from [dbo].[Test+Environment+Inventory+Dataset (1)]

select distinct product_id from [dbo].[Test+Environment+Inventory+Dataset (1)]

select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Test+Environment+Inventory+Dataset (1)]

select distinct [Availability] from [dbo].[Test+Environment+Inventory+Dataset (1)]

select distinct [Demand] from [dbo].[Test+Environment+Inventory+Dataset (1)]

----------------------------------------------------------------------------------------

select * from [dbo].[Test+Environment+Inventory+Dataset (1)] as a
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID

select a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],
b.[Product_Name],b.[Unit_Price]

from [dbo].[Test+Environment+Inventory+Dataset (1)] as a
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID

----------------------------------------------------------------------------------------

select * into new_table from
(select a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],
b.[Product_Name],b.[Unit_Price]

from [dbo].[Test+Environment+Inventory+Dataset (1)] as a
left join [dbo].[Products] as b on a.Product_ID=b.Product_ID) x

select * from new_table