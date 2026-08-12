create database mumbai_transit_db;
use mumbai_transit_db;

create table stations(
station_id int primary key,
station_name varchar(50) not null,
line varchar(20) not null,
zone varchar(20) not null,
platform_count int );

create table trains(
train_id int primary key,
line varchar(20) not null,
train_type varchar(20) not null,
source_station_id int,
destination_station_id int,
scheduled_departure time,
scheduled_arrival time,
foreign key(source_station_id) references stations(station_id),
foreign key(destination_station_id) references stations(station_id)
);

create table ticket_sales(
ticket_id int primary key,
station_id int,
passenger_type varchar(20) not null,
fare int not null,
purchase_date date not null,
purchase_time time not null,
train_id int,
foreign key (station_id) references stations(station_id),
foreign key (train_id) references trains(train_id)
);

create table delay_incidents(
delay_id int primary key,
train_id int,
delay_date date not null ,
delay_minutes int not null,
reason varchar(50),
foreign key (train_id) references trains(train_id)
);

INSERT INTO stations VALUES (1, 'Churchgate', 'Western', 'Mumbai', 3);
INSERT INTO stations VALUES (2, 'Marine Lines', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (3, 'Charni Road', 'Western', 'Mumbai', 3);
INSERT INTO stations VALUES (4, 'Grant Road', 'Western', 'Mumbai', 4);
INSERT INTO stations VALUES (5, 'Mumbai Central', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (6, 'Mahalaxmi', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (7, 'Lower Parel', 'Western', 'Mumbai', 6);
INSERT INTO stations VALUES (8, 'Prabhadevi', 'Western', 'Mumbai', 4);
INSERT INTO stations VALUES (9, 'Dadar', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (10, 'Matunga Road', 'Western', 'Mumbai', 3);
INSERT INTO stations VALUES (11, 'Mahim', 'Western', 'Mumbai', 4);
INSERT INTO stations VALUES (12, 'Bandra', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (13, 'Khar Road', 'Western', 'Mumbai', 4);
INSERT INTO stations VALUES (14, 'Santacruz', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (15, 'Vile Parle', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (16, 'Andheri', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (17, 'Jogeshwari', 'Western', 'Mumbai', 3);
INSERT INTO stations VALUES (18, 'Goregaon', 'Western', 'Mumbai', 3);
INSERT INTO stations VALUES (19, 'Malad', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (20, 'Kandivali', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (21, 'Borivali', 'Western', 'Mumbai', 2);
INSERT INTO stations VALUES (22, 'CSMT', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (23, 'Byculla', 'Central', 'Mumbai', 3);
INSERT INTO stations VALUES (24, 'Chinchpokli', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (25, 'Currey Road', 'Central', 'Mumbai', 6);
INSERT INTO stations VALUES (26, 'Parel', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (27, 'Matunga', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (28, 'Sion', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (29, 'Kurla', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (30, 'Vidyavihar', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (31, 'Ghatkopar', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (32, 'Vikhroli', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (33, 'Kanjurmarg', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (34, 'Bhandup', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (35, 'Mulund', 'Central', 'Mumbai', 3);
INSERT INTO stations VALUES (36, 'Thane', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (37, 'Kalwa', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (38, 'Dombivli', 'Central', 'Mumbai', 2);
INSERT INTO stations VALUES (39, 'Kalyan', 'Central', 'Mumbai', 4);
INSERT INTO stations VALUES (40, 'Wadala', 'Harbour', 'Mumbai', 6);
INSERT INTO stations VALUES (41, 'GTB Nagar', 'Harbour', 'Mumbai', 2);
INSERT INTO stations VALUES (42, 'Chembur', 'Harbour', 'Mumbai', 3);
INSERT INTO stations VALUES (43, 'Govandi', 'Harbour', 'Mumbai', 3);
INSERT INTO stations VALUES (44, 'Mankhurd', 'Harbour', 'Mumbai', 2);
INSERT INTO stations VALUES (45, 'Vashi', 'Harbour', 'Navi Mumbai', 4);
INSERT INTO stations VALUES (46, 'Sanpada', 'Harbour', 'Navi Mumbai', 2);
INSERT INTO stations VALUES (47, 'Nerul', 'Harbour', 'Navi Mumbai', 4);
INSERT INTO stations VALUES (48, 'CBD Belapur', 'Harbour', 'Navi Mumbai', 3);
INSERT INTO stations VALUES (49, 'Kharghar', 'Harbour', 'Navi Mumbai', 4);
INSERT INTO stations VALUES (50, 'Panvel', 'Harbour', 'Navi Mumbai', 6);


INSERT INTO trains VALUES (1, 'Harbour', 'Slow', 42, 41, '23:45:00', '00:34:00');
INSERT INTO trains VALUES (2, 'Western', 'Slow', 18, 3, '23:00:00', '23:51:00');
INSERT INTO trains VALUES (3, 'Harbour', 'Slow', 48, 46, '15:35:00', '16:58:00');
INSERT INTO trains VALUES (4, 'Central', 'Semi-Fast', 29, 27, '12:05:00', '13:08:00');
INSERT INTO trains VALUES (5, 'Central', 'Fast', 32, 36, '14:45:00', '15:19:00');
INSERT INTO trains VALUES (6, 'Harbour', 'Slow', 46, 42, '15:10:00', '16:37:00');
INSERT INTO trains VALUES (7, 'Western', 'Semi-Fast', 3, 18, '23:25:00', '00:33:00');
INSERT INTO trains VALUES (8, 'Central', 'Slow', 37, 36, '07:05:00', '08:04:00');
INSERT INTO trains VALUES (9, 'Harbour', 'Semi-Fast', 50, 41, '06:55:00', '07:59:00');
INSERT INTO trains VALUES (10, 'Harbour', 'Semi-Fast', 50, 47, '14:55:00', '16:09:00');
INSERT INTO trains VALUES (11, 'Central', 'Slow', 22, 36, '16:10:00', '16:49:00');
INSERT INTO trains VALUES (12, 'Western', 'Slow', 7, 10, '09:55:00', '10:51:00');
INSERT INTO trains VALUES (13, 'Central', 'Semi-Fast', 37, 24, '10:35:00', '11:51:00');
INSERT INTO trains VALUES (14, 'Central', 'Slow', 26, 35, '22:20:00', '23:38:00');
INSERT INTO trains VALUES (15, 'Harbour', 'Fast', 46, 43, '09:05:00', '09:52:00');
INSERT INTO trains VALUES (16, 'Western', 'Slow', 8, 1, '20:45:00', '21:33:00');
INSERT INTO trains VALUES (17, 'Central', 'Semi-Fast', 22, 26, '18:40:00', '19:52:00');
INSERT INTO trains VALUES (18, 'Harbour', 'Slow', 45, 42, '21:45:00', '22:16:00');
INSERT INTO trains VALUES (19, 'Harbour', 'Fast', 48, 46, '17:30:00', '18:45:00');
INSERT INTO trains VALUES (20, 'Central', 'Slow', 34, 23, '11:05:00', '11:56:00');
INSERT INTO trains VALUES (21, 'Western', 'Semi-Fast', 4, 11, '06:05:00', '06:30:00');
INSERT INTO trains VALUES (22, 'Western', 'Fast', 18, 4, '16:45:00', '17:13:00');
INSERT INTO trains VALUES (23, 'Western', 'Slow', 20, 13, '09:50:00', '10:47:00');
INSERT INTO trains VALUES (24, 'Harbour', 'Slow', 45, 47, '08:05:00', '09:32:00');
INSERT INTO trains VALUES (25, 'Central', 'Semi-Fast', 37, 31, '07:10:00', '07:48:00');
INSERT INTO trains VALUES (26, 'Central', 'Fast', 30, 37, '10:40:00', '11:07:00');
INSERT INTO trains VALUES (27, 'Harbour', 'Semi-Fast', 45, 42, '22:00:00', '23:03:00');
INSERT INTO trains VALUES (28, 'Western', 'Fast', 9, 17, '16:10:00', '17:20:00');
INSERT INTO trains VALUES (29, 'Harbour', 'Semi-Fast', 48, 50, '15:50:00', '16:43:00');
INSERT INTO trains VALUES (30, 'Western', 'Slow', 8, 13, '12:15:00', '13:43:00');
INSERT INTO trains VALUES (31, 'Harbour', 'Fast', 40, 50, '13:35:00', '14:33:00');
INSERT INTO trains VALUES (32, 'Harbour', 'Slow', 49, 45, '19:55:00', '21:04:00');
INSERT INTO trains VALUES (33, 'Western', 'Slow', 8, 4, '12:35:00', '13:25:00');
INSERT INTO trains VALUES (34, 'Western', 'Semi-Fast', 16, 20, '05:35:00', '06:44:00');
INSERT INTO trains VALUES (35, 'Western', 'Slow', 4, 13, '11:35:00', '12:22:00');
INSERT INTO trains VALUES (36, 'Harbour', 'Semi-Fast', 45, 41, '17:35:00', '18:51:00');
INSERT INTO trains VALUES (37, 'Western', 'Semi-Fast', 6, 21, '09:00:00', '09:44:00');
INSERT INTO trains VALUES (38, 'Central', 'Fast', 26, 37, '16:10:00', '16:51:00');
INSERT INTO trains VALUES (39, 'Western', 'Slow', 21, 4, '21:55:00', '22:37:00');
INSERT INTO trains VALUES (40, 'Western', 'Semi-Fast', 7, 1, '13:15:00', '14:17:00');
INSERT INTO trains VALUES (41, 'Western', 'Fast', 19, 11, '13:40:00', '14:58:00');
INSERT INTO trains VALUES (42, 'Western', 'Semi-Fast', 12, 15, '23:40:00', '00:58:00');
INSERT INTO trains VALUES (43, 'Western', 'Slow', 18, 5, '21:40:00', '22:07:00');
INSERT INTO trains VALUES (44, 'Western', 'Slow', 20, 1, '09:10:00', '09:53:00');
INSERT INTO trains VALUES (45, 'Harbour', 'Fast', 41, 48, '06:25:00', '07:51:00');
INSERT INTO trains VALUES (46, 'Harbour', 'Fast', 40, 43, '11:20:00', '11:50:00');
INSERT INTO trains VALUES (47, 'Harbour', 'Slow', 47, 48, '05:05:00', '06:26:00');
INSERT INTO trains VALUES (48, 'Harbour', 'Slow', 48, 49, '21:15:00', '22:15:00');
INSERT INTO trains VALUES (49, 'Harbour', 'Semi-Fast', 48, 47, '21:15:00', '22:13:00');
INSERT INTO trains VALUES (50, 'Western', 'Slow', 15, 5, '18:05:00', '19:20:00');


INSERT INTO ticket_sales VALUES (1, 21, 'Single Journey', 19, '2026-05-31', '12:13:00', 8);
INSERT INTO ticket_sales VALUES (2, 50, 'Single Journey', 18, '2026-07-22', '17:09:00', 9);
INSERT INTO ticket_sales VALUES (3, 30, 'Single Journey', 15, '2026-05-13', '11:31:00', 43);
INSERT INTO ticket_sales VALUES (4, 15, 'Single Journey', 20, '2026-06-25', '22:25:00', 27);
INSERT INTO ticket_sales VALUES (5, 13, 'Single Journey', 20, '2026-05-12', '17:01:00', 36);
INSERT INTO ticket_sales VALUES (6, 30, 'Single Journey', 19, '2026-05-03', '10:33:00', 33);
INSERT INTO ticket_sales VALUES (7, 5, 'Single Journey', 12, '2026-05-30', '21:06:00', 17);
INSERT INTO ticket_sales VALUES (8, 18, 'Single Journey', 23, '2026-05-24', '08:08:00', 44);
INSERT INTO ticket_sales VALUES (9, 17, 'Single Journey', 25, '2026-07-08', '19:36:00', 45);
INSERT INTO ticket_sales VALUES (10, 21, 'Single Journey', 23, '2026-05-08', '18:11:00', 5);
INSERT INTO ticket_sales VALUES (11, 18, 'Quarterly Pass', 897, '2026-07-21', '07:16:00', 39);
INSERT INTO ticket_sales VALUES (12, 15, 'Single Journey', 23, '2026-05-16', '13:21:00', 18);
INSERT INTO ticket_sales VALUES (13, 40, 'Single Journey', 15, '2026-07-07', '17:07:00', 17);
INSERT INTO ticket_sales VALUES (14, 4, 'Single Journey', 16, '2026-06-09', '16:33:00', 19);
INSERT INTO ticket_sales VALUES (15, 29, 'Return', 20, '2026-05-23', '08:51:00', 17);
INSERT INTO ticket_sales VALUES (16, 3, 'Single Journey', 25, '2026-07-04', '15:12:00', 16);
INSERT INTO ticket_sales VALUES (17, 29, 'Single Journey', 22, '2026-07-23', '12:31:00', 33);
INSERT INTO ticket_sales VALUES (18, 20, 'Monthly Pass', 340, '2026-05-30', '09:53:00', 26);
INSERT INTO ticket_sales VALUES (19, 23, 'Quarterly Pass', 1234, '2026-05-17', '06:40:00', 17);
INSERT INTO ticket_sales VALUES (20, 28, 'Single Journey', 19, '2026-05-11', '17:24:00', 39);
INSERT INTO ticket_sales VALUES (21, 16, 'Monthly Pass', 373, '2026-05-06', '13:10:00', 29);
INSERT INTO ticket_sales VALUES (22, 1, 'Single Journey', 20, '2026-06-12', '21:35:00', 16);
INSERT INTO ticket_sales VALUES (23, 3, 'Quarterly Pass', 855, '2026-06-09', '08:11:00', 22);
INSERT INTO ticket_sales VALUES (24, 25, 'Single Journey', 17, '2026-06-05', '14:12:00', 33);
INSERT INTO ticket_sales VALUES (25, 50, 'Single Journey', 22, '2026-06-03', '18:09:00', 38);
INSERT INTO ticket_sales VALUES (26, 3, 'Single Journey', 12, '2026-06-08', '09:14:00', 38);
INSERT INTO ticket_sales VALUES (27, 34, 'Monthly Pass', 404, '2026-05-20', '17:45:00', 49);
INSERT INTO ticket_sales VALUES (28, 21, 'Monthly Pass', 342, '2026-07-03', '08:46:00', 3);
INSERT INTO ticket_sales VALUES (29, 46, 'Monthly Pass', 434, '2026-07-20', '12:44:00', 9);
INSERT INTO ticket_sales VALUES (30, 34, 'Monthly Pass', 309, '2026-07-12', '18:51:00', 44);
INSERT INTO ticket_sales VALUES (31, 38, 'Monthly Pass', 363, '2026-07-27', '20:41:00', 6);
INSERT INTO ticket_sales VALUES (32, 2, 'Single Journey', 22, '2026-07-21', '10:06:00', 29);
INSERT INTO ticket_sales VALUES (33, 36, 'Single Journey', 17, '2026-05-03', '16:43:00', 32);
INSERT INTO ticket_sales VALUES (34, 17, 'Single Journey', 12, '2026-05-09', '18:32:00', 43);
INSERT INTO ticket_sales VALUES (35, 34, 'Single Journey', 18, '2026-06-30', '08:04:00', 16);
INSERT INTO ticket_sales VALUES (36, 47, 'Monthly Pass', 431, '2026-05-30', '18:29:00', 25);
INSERT INTO ticket_sales VALUES (37, 5, 'Return', 39, '2026-07-27', '09:02:00', 41);
INSERT INTO ticket_sales VALUES (38, 42, 'Single Journey', 19, '2026-07-16', '08:16:00', 40);
INSERT INTO ticket_sales VALUES (39, 37, 'Single Journey', 13, '2026-07-01', '07:17:00', 45);
INSERT INTO ticket_sales VALUES (40, 14, 'Monthly Pass', 423, '2026-06-07', '17:18:00', 30);
INSERT INTO ticket_sales VALUES (41, 30, 'Monthly Pass', 426, '2026-07-10', '08:05:00', 2);
INSERT INTO ticket_sales VALUES (42, 19, 'Return', 28, '2026-07-04', '20:28:00', 25);
INSERT INTO ticket_sales VALUES (43, 14, 'Quarterly Pass', 927, '2026-05-27', '07:05:00', 48);
INSERT INTO ticket_sales VALUES (44, 34, 'Single Journey', 18, '2026-06-16', '07:52:00', 8);
INSERT INTO ticket_sales VALUES (45, 46, 'Single Journey', 22, '2026-07-03', '19:31:00', 2);
INSERT INTO ticket_sales VALUES (46, 11, 'Single Journey', 19, '2026-07-02', '17:25:00', 47);
INSERT INTO ticket_sales VALUES (47, 10, 'Single Journey', 20, '2026-06-18', '09:53:00', 1);
INSERT INTO ticket_sales VALUES (48, 21, 'Monthly Pass', 355, '2026-06-20', '07:59:00', 46);
INSERT INTO ticket_sales VALUES (49, 1, 'Quarterly Pass', 1056, '2026-06-07', '08:04:00', 25);
INSERT INTO ticket_sales VALUES (50, 38, 'Single Journey', 11, '2026-06-24', '18:54:00', 18);

INSERT INTO delay_incidents VALUES (1, 7, '2026-05-07', 15, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (2, 10, '2026-06-01', 12, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (3, 33, '2026-06-10', 10, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (4, 24, '2026-06-24', 2, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (5, 49, '2026-07-20', 25, 'Heavy Rainfall');
INSERT INTO delay_incidents VALUES (6, 36, '2026-05-27', 5, 'Signal Fault');
INSERT INTO delay_incidents VALUES (7, 47, '2026-06-22', 35, 'Heavy Rainfall');
INSERT INTO delay_incidents VALUES (8, 49, '2026-05-18', 15, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (9, 4, '2026-07-10', 7, 'Overcrowding');
INSERT INTO delay_incidents VALUES (10, 31, '2026-06-23', 18, 'Technical Fault');
INSERT INTO delay_incidents VALUES (11, 20, '2026-06-02', 12, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (12, 42, '2026-05-31', 15, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (13, 36, '2026-07-25', 25, 'Signal Fault');
INSERT INTO delay_incidents VALUES (14, 11, '2026-07-22', 8, 'Signal Fault');
INSERT INTO delay_incidents VALUES (15, 14, '2026-07-04', 45, 'Heavy Rainfall');
INSERT INTO delay_incidents VALUES (16, 15, '2026-06-27', 18, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (17, 29, '2026-06-24', 7, 'Heavy Rainfall');
INSERT INTO delay_incidents VALUES (18, 13, '2026-06-01', 5, 'Overcrowding');
INSERT INTO delay_incidents VALUES (19, 22, '2026-07-11', 5, 'Technical Fault');
INSERT INTO delay_incidents VALUES (20, 16, '2026-06-17', 12, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (21, 37, '2026-05-26', 2, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (22, 27, '2026-06-19', 30, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (23, 34, '2026-05-27', 25, 'Technical Fault');
INSERT INTO delay_incidents VALUES (24, 22, '2026-05-08', 45, 'Technical Fault');
INSERT INTO delay_incidents VALUES (25, 37, '2026-06-16', 7, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (26, 33, '2026-07-07', 10, 'Signal Fault');
INSERT INTO delay_incidents VALUES (27, 18, '2026-06-01', 25, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (28, 42, '2026-06-27', 30, 'Technical Fault');
INSERT INTO delay_incidents VALUES (29, 2, '2026-05-17', 3, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (30, 46, '2026-06-30', 45, 'Signal Fault');
INSERT INTO delay_incidents VALUES (31, 5, '2026-06-20', 35, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (32, 16, '2026-05-14', 10, 'Overcrowding');
INSERT INTO delay_incidents VALUES (33, 10, '2026-07-06', 5, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (34, 47, '2026-07-29', 35, 'Signal Fault');
INSERT INTO delay_incidents VALUES (35, 36, '2026-05-06', 2, 'Late Running from Origin');
INSERT INTO delay_incidents VALUES (36, 9, '2026-05-30', 3, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (37, 46, '2026-06-08', 7, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (38, 17, '2026-07-07', 30, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (39, 49, '2026-05-15', 5, 'Signal Fault');
INSERT INTO delay_incidents VALUES (40, 20, '2026-07-07', 10, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (41, 17, '2026-05-29', 2, 'Signal Fault');
INSERT INTO delay_incidents VALUES (42, 35, '2026-06-08', 35, 'Technical Fault');
INSERT INTO delay_incidents VALUES (43, 21, '2026-07-22', 10, 'Track Maintenance');
INSERT INTO delay_incidents VALUES (44, 34, '2026-05-31', 10, 'Signal Fault');
INSERT INTO delay_incidents VALUES (45, 27, '2026-07-23', 15, 'Signal Fault');
INSERT INTO delay_incidents VALUES (46, 2, '2026-05-25', 45, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (47, 42, '2026-06-23', 5, 'Technical Fault');
INSERT INTO delay_incidents VALUES (48, 15, '2026-07-25', 30, 'Technical Fault');
INSERT INTO delay_incidents VALUES (49, 15, '2026-07-03', 3, 'Chain Pulling');
INSERT INTO delay_incidents VALUES (50, 22, '2026-06-23', 20, 'Chain Pulling');

