USE [master]
GO
/****** Object:  Database [RestaurantSystem]    Script Date: 13.05.2026 02:54:06 ******/
CREATE DATABASE [RestaurantSystem]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'RestaurantSystem', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\RestaurantSystem.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'RestaurantSystem_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\RestaurantSystem_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [RestaurantSystem] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [RestaurantSystem].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [RestaurantSystem] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [RestaurantSystem] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [RestaurantSystem] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [RestaurantSystem] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [RestaurantSystem] SET ARITHABORT OFF 
GO
ALTER DATABASE [RestaurantSystem] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [RestaurantSystem] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [RestaurantSystem] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [RestaurantSystem] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [RestaurantSystem] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [RestaurantSystem] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [RestaurantSystem] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [RestaurantSystem] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [RestaurantSystem] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [RestaurantSystem] SET  ENABLE_BROKER 
GO
ALTER DATABASE [RestaurantSystem] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [RestaurantSystem] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [RestaurantSystem] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [RestaurantSystem] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [RestaurantSystem] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [RestaurantSystem] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [RestaurantSystem] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [RestaurantSystem] SET RECOVERY FULL 
GO
ALTER DATABASE [RestaurantSystem] SET  MULTI_USER 
GO
ALTER DATABASE [RestaurantSystem] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [RestaurantSystem] SET DB_CHAINING OFF 
GO
ALTER DATABASE [RestaurantSystem] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [RestaurantSystem] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [RestaurantSystem] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [RestaurantSystem] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [RestaurantSystem] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [RestaurantSystem] SET QUERY_STORE = ON
GO
ALTER DATABASE [RestaurantSystem] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [RestaurantSystem]
GO
/****** Object:  Table [dbo].[ArchivedOrderItems]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ArchivedOrderItems](
	[archived_item_id] [int] IDENTITY(1,1) NOT NULL,
	[archived_order_id] [int] NULL,
	[product_id] [int] NULL,
	[quantity] [int] NULL,
	[price] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[archived_item_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ArchivedOrders]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ArchivedOrders](
	[archived_order_id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NULL,
	[table_id] [int] NULL,
	[waiter_id] [int] NULL,
	[total_price] [decimal](10, 2) NULL,
	[order_date] [datetime] NULL,
	[closed_date] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[archived_order_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customer]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customer](
	[customer_id] [int] IDENTITY(1,1) NOT NULL,
	[full_name] [nvarchar](100) NULL,
	[phone] [nvarchar](20) NULL,
	[email] [nvarchar](100) NULL,
	[password] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[customer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DiningTable]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DiningTable](
	[table_id] [int] IDENTITY(1,1) NOT NULL,
	[table_no] [int] NULL,
	[capacity] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[table_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Order_Item]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Order_Item](
	[order_item_id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NULL,
	[product_id] [int] NULL,
	[quantity] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[order_item_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Orders]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[order_id] [int] IDENTITY(1,1) NOT NULL,
	[table_id] [int] NULL,
	[waiter_id] [int] NULL,
	[order_date] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[order_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[product_id] [int] IDENTITY(1,1) NOT NULL,
	[product_name] [nvarchar](100) NULL,
	[price] [decimal](10, 2) NULL,
	[category_name] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Reservation]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reservation](
	[reservation_id] [int] IDENTITY(1,1) NOT NULL,
	[customer_id] [int] NULL,
	[table_id] [int] NULL,
	[date_time] [datetime] NULL,
	[guest_count] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[reservation_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Waiter]    Script Date: 13.05.2026 02:54:07 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Waiter](
	[waiter_id] [int] IDENTITY(1,1) NOT NULL,
	[full_name] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[waiter_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[ArchivedOrderItems] ON 

INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (1, 1, 1, 2, CAST(320.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (2, 1, 6, 2, CAST(35.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (3, 2, 4, 1, CAST(250.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (4, 3, 3, 1, CAST(90.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (5, 3, 1, 1, CAST(320.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (6, 4, 4, 1, CAST(250.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (7, 5, 3, 1, CAST(90.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (8, 6, 1, 1, CAST(320.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (9, 7, 2, 1, CAST(310.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (10, 7, 7, 2, CAST(50.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (11, 8, 5, 1, CAST(300.00 AS Decimal(10, 2)))
INSERT [dbo].[ArchivedOrderItems] ([archived_item_id], [archived_order_id], [product_id], [quantity], [price]) VALUES (12, 8, 8, 2, CAST(140.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[ArchivedOrderItems] OFF
GO
SET IDENTITY_INSERT [dbo].[ArchivedOrders] ON 

INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (1, 10, 1, 1, CAST(710.00 AS Decimal(10, 2)), CAST(N'2026-05-11T21:25:52.513' AS DateTime), CAST(N'2026-05-12T20:45:39.327' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (2, 15, 1, 1, CAST(250.00 AS Decimal(10, 2)), CAST(N'2026-05-12T20:08:45.107' AS DateTime), CAST(N'2026-05-12T20:45:39.613' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (3, 16, 1, 1, CAST(410.00 AS Decimal(10, 2)), CAST(N'2026-05-12T20:09:34.080' AS DateTime), CAST(N'2026-05-12T20:45:39.710' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (4, 17, 1, 1, CAST(250.00 AS Decimal(10, 2)), CAST(N'2026-05-12T20:44:19.533' AS DateTime), CAST(N'2026-05-12T20:45:39.740' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (5, 18, 1, 1, CAST(90.00 AS Decimal(10, 2)), CAST(N'2026-05-12T21:15:35.070' AS DateTime), CAST(N'2026-05-12T21:17:27.863' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (6, 19, 1, 1, CAST(320.00 AS Decimal(10, 2)), CAST(N'2026-05-13T01:52:52.797' AS DateTime), CAST(N'2026-05-13T01:53:35.630' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (7, 11, 2, 2, CAST(410.00 AS Decimal(10, 2)), CAST(N'2026-05-11T21:25:52.513' AS DateTime), CAST(N'2026-05-13T01:53:40.900' AS DateTime))
INSERT [dbo].[ArchivedOrders] ([archived_order_id], [order_id], [table_id], [waiter_id], [total_price], [order_date], [closed_date]) VALUES (8, 13, 4, 1, CAST(580.00 AS Decimal(10, 2)), CAST(N'2026-05-11T21:25:52.513' AS DateTime), CAST(N'2026-05-13T02:12:36.740' AS DateTime))
SET IDENTITY_INSERT [dbo].[ArchivedOrders] OFF
GO
SET IDENTITY_INSERT [dbo].[Customer] ON 

INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (121, N'Ahmet Yılmaz', N'05551234501', N'ahmet@gmail.com', N'1234')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (122, N'Zeynep Kaya', N'05551234502', N'zeynep@gmail.com', N'1234')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (123, N'Burak Demir', N'05551234503', N'burak@gmail.com', N'1234')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (124, N'Elif Acar', N'05551234504', N'elif4@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (125, N'Can Özkan', N'05551234505', N'can5@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (126, N'Merve Şahin', N'05551234506', N'merve6@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (127, N'Emir Koç', N'05551234507', N'emir7@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (128, N'Ayşe Yıldız', N'05551234508', N'ayse8@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (129, N'Mehmet Arslan', N'05551234509', N'mehmet9@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (130, N'Seda Çelik', N'05551234510', N'seda10@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (131, N'Kerem Aksoy', N'05551234511', N'kerem11@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (132, N'Derya Kurt', N'05551234512', N'derya12@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (133, N'Ali Türkmen', N'05551234513', N'ali13@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (134, N'Ece Polat', N'05551234514', N'ece14@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (135, N'Furkan Ateş', N'05551234515', N'furkan15@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (136, N'Buse Kılıç', N'05551234516', N'buse16@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (137, N'Onur Güneş', N'05551234517', N'onur17@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (138, N'Yasemin Taş', N'05551234518', N'yasemin18@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (139, N'Tolga Eren', N'05551234519', N'tolga19@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (140, N'Gamze Işık', N'05551234520', N'gamze20@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (141, N'Oğuzhan Karaca', N'05551234521', N'oguzhan21@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (142, N'Nazlı Erdoğan', N'05551234522', N'nazli22@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (143, N'Samet Yavuz', N'05551234523', N'samet23@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (144, N'Melisa Tekin', N'05551234524', N'melisa24@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (145, N'Kaan Erdem', N'05551234525', N'kaan25@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (146, N'İrem Şen', N'05551234526', N'irem26@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (147, N'Barış Bozkurt', N'05551234527', N'baris27@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (148, N'Cansu Bulut', N'05551234528', N'cansu28@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (149, N'Murat Soylu', N'05551234529', N'murat29@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (150, N'Selin Avcı', N'05551234530', N'selin30@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (151, N'Hakan Yüce', N'05551234531', N'hakan31@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (152, N'Pelin Doğan', N'05551234532', N'pelin32@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (153, N'Umut Kaplan', N'05551234533', N'umut33@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (154, N'Sinem Akın', N'05551234534', N'sinem34@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (155, N'Batuhan Sezer', N'05551234535', N'batuhan35@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (156, N'Gizem Özdemir', N'05551234536', N'gizem36@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (157, N'Enes Çetin', N'05551234537', N'enes37@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (158, N'Tuğçe Er', N'05551234538', N'tugce38@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (159, N'Serkan Aydın', N'05551234539', N'serkan39@gmail.com', N'123')
INSERT [dbo].[Customer] ([customer_id], [full_name], [phone], [email], [password]) VALUES (160, N'Dilara Yalçın', N'05551234540', N'dilara40@gmail.com', N'123')
SET IDENTITY_INSERT [dbo].[Customer] OFF
GO
SET IDENTITY_INSERT [dbo].[DiningTable] ON 

INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (1, 1, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (2, 2, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (3, 3, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (4, 1, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (5, 2, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (6, 3, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (7, 1, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (8, 2, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (9, 3, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (10, 1, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (11, 2, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (12, 3, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (13, 1, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (14, 2, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (15, 3, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (16, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (17, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (18, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (19, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (20, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (21, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (22, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (23, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (24, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (25, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (26, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (27, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (28, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (29, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (30, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (31, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (32, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (33, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (34, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (35, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (36, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (37, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (38, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (39, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (40, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (41, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (42, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (43, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (44, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (45, 5, 8)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (46, 1, 2)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (47, 2, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (48, 3, 4)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (49, 4, 6)
INSERT [dbo].[DiningTable] ([table_id], [table_no], [capacity]) VALUES (50, 5, 8)
SET IDENTITY_INSERT [dbo].[DiningTable] OFF
GO
SET IDENTITY_INSERT [dbo].[Order_Item] ON 

INSERT [dbo].[Order_Item] ([order_item_id], [order_id], [product_id], [quantity]) VALUES (20, 12, 4, 3)
INSERT [dbo].[Order_Item] ([order_item_id], [order_id], [product_id], [quantity]) VALUES (21, 12, 6, 3)
SET IDENTITY_INSERT [dbo].[Order_Item] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([order_id], [table_id], [waiter_id], [order_date]) VALUES (12, 3, 3, CAST(N'2026-05-11T21:25:52.513' AS DateTime))
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Product] ON 

INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (1, N'Adana Kebap', CAST(320.00 AS Decimal(10, 2)), N'Ana Yemek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (2, N'Urfa Kebap', CAST(310.00 AS Decimal(10, 2)), N'Ana Yemek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (3, N'Lahmacun', CAST(90.00 AS Decimal(10, 2)), N'Ana Yemek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (4, N'Hamburger', CAST(250.00 AS Decimal(10, 2)), N'Ana Yemek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (5, N'Pizza', CAST(300.00 AS Decimal(10, 2)), N'Ana Yemek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (6, N'Ayran', CAST(35.00 AS Decimal(10, 2)), N'İçecek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (7, N'Kola', CAST(50.00 AS Decimal(10, 2)), N'İçecek')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (8, N'Künefe', CAST(140.00 AS Decimal(10, 2)), N'Tatlı')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (9, N'Baklava', CAST(160.00 AS Decimal(10, 2)), N'Tatlı')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (10, N'Çorba', CAST(80.00 AS Decimal(10, 2)), N'Başlangıç')
INSERT [dbo].[Product] ([product_id], [product_name], [price], [category_name]) VALUES (54, N'Pasta', CAST(180.00 AS Decimal(10, 2)), N'Tatlı')
SET IDENTITY_INSERT [dbo].[Product] OFF
GO
SET IDENTITY_INSERT [dbo].[Reservation] ON 

INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (39, 121, 1, CAST(N'2026-05-12T19:00:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (40, 122, 2, CAST(N'2026-05-12T20:00:00.000' AS DateTime), 4)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (41, 123, 3, CAST(N'2026-05-13T18:30:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (42, 124, 4, CAST(N'2026-05-13T21:00:00.000' AS DateTime), 5)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (43, 125, 5, CAST(N'2026-05-14T19:15:00.000' AS DateTime), 6)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (44, 126, 6, CAST(N'2026-05-14T20:45:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (45, 127, 7, CAST(N'2026-05-15T18:00:00.000' AS DateTime), 4)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (46, 128, 8, CAST(N'2026-05-15T22:00:00.000' AS DateTime), 7)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (47, 129, 9, CAST(N'2026-05-16T19:40:00.000' AS DateTime), 3)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (48, 130, 10, CAST(N'2026-05-16T20:20:00.000' AS DateTime), 8)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (49, 131, 11, CAST(N'2026-05-17T18:10:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (50, 132, 12, CAST(N'2026-05-17T21:30:00.000' AS DateTime), 4)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (51, 133, 13, CAST(N'2026-05-18T19:50:00.000' AS DateTime), 3)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (52, 134, 14, CAST(N'2026-05-18T20:40:00.000' AS DateTime), 5)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (53, 135, 15, CAST(N'2026-05-19T18:25:00.000' AS DateTime), 8)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (54, 136, 16, CAST(N'2026-05-19T21:15:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (55, 137, 17, CAST(N'2026-05-20T19:00:00.000' AS DateTime), 4)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (56, 138, 18, CAST(N'2026-05-20T20:10:00.000' AS DateTime), 6)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (57, 139, 19, CAST(N'2026-05-21T18:45:00.000' AS DateTime), 2)
INSERT [dbo].[Reservation] ([reservation_id], [customer_id], [table_id], [date_time], [guest_count]) VALUES (58, 140, 20, CAST(N'2026-05-21T21:00:00.000' AS DateTime), 5)
SET IDENTITY_INSERT [dbo].[Reservation] OFF
GO
SET IDENTITY_INSERT [dbo].[Waiter] ON 

INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (1, N'Ahmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (2, N'Mehmet Can')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (3, N'Ahmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (4, N'Mehmet Can')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (5, N'Ahmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (6, N'Mehmet Can')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (7, N'Ahmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (8, N'Mehmet Can')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (9, N'Ahmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (10, N'Mehmet Can')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (11, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (12, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (13, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (14, N'Merve Şahin')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (15, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (16, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (17, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (18, N'Merve Şahin')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (19, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (20, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (21, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (22, N'Merve Şahin')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (23, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (24, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (25, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (26, N'Merve Şahin')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (27, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (28, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (29, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (30, N'Merve Şahin')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (31, N'Mehmet Kaya')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (32, N'Ayşe Demir')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (33, N'Ali Çelik')
INSERT [dbo].[Waiter] ([waiter_id], [full_name]) VALUES (34, N'Merve Şahin')
SET IDENTITY_INSERT [dbo].[Waiter] OFF
GO
ALTER TABLE [dbo].[Order_Item]  WITH CHECK ADD FOREIGN KEY([order_id])
REFERENCES [dbo].[Orders] ([order_id])
GO
ALTER TABLE [dbo].[Order_Item]  WITH CHECK ADD FOREIGN KEY([product_id])
REFERENCES [dbo].[Product] ([product_id])
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD FOREIGN KEY([table_id])
REFERENCES [dbo].[DiningTable] ([table_id])
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD FOREIGN KEY([waiter_id])
REFERENCES [dbo].[Waiter] ([waiter_id])
GO
ALTER TABLE [dbo].[Reservation]  WITH CHECK ADD FOREIGN KEY([customer_id])
REFERENCES [dbo].[Customer] ([customer_id])
GO
ALTER TABLE [dbo].[Reservation]  WITH CHECK ADD FOREIGN KEY([table_id])
REFERENCES [dbo].[DiningTable] ([table_id])
GO
USE [master]
GO
ALTER DATABASE [RestaurantSystem] SET  READ_WRITE 
GO
