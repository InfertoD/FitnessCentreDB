USE FitnessCentreDB;
GO

INSERT INTO Clients
VALUES 
(112280, N'Boichuk', N'Dmytro', N'Romanovich', '2007-09-14', N'Male', '380974717176', N'theworstcnustudent1@gmail.com', '2026-07-23', N'visits'),
(131469, N'Pupkin', N'Vasya', N'Yaroslavovich', '1991-04-11', N'Male', '380422524425', N'vasyapupkinsigma52@gmail.com', '2023-01-19', N'does not visits'),
(167671, N'Demianchuk', N'Anastasia', N'Andriivna', '2008-10-03', N'Female', '380923587467', N'thebestgroupleader67@gmail.com', '2026-08-10', N'did not visits'),
(179424, N'Hnot', N'Uliana', N'Ivanivna', '2008-06-13', N'Female', '380991557060', N'uliankahnot88@gmail.com', '2025-06-26', N'visits'),
(114883, N'Haliuk', N'Andriy', N'Romanovich', '2007-10-27', N'Male', '380985167488', N'thebestbro228@gmail.com', '2026-09-13', N'on the blacklist'),
(189424, N'Virstiuk', N'Victorya', N'Andriivna', '2007-12-05', N'Female', '380971150239', N'allboysdream43@gmail.com', '2024-05-01', N'did not visits'),
(152718, N'Tychkovskyi', N'Roman', N'Oleksandrovych', '1967-06-21', N'Male', '380674821936', N'tychkovskyiroman9@gmail.com', '2022-08-27', N'visits'),
(116394, N'Serediuk', N'Solomia', N'Romanivna', '2008-05-13', N'Female', '380937156048', N'flowerofpast102@gmail.com', '2022-06-21', N'does not visits');

INSERT INTO Positions
VALUES
(231469, N'Administrator', N'Welcomes clients, manages appointments, and oversees reception operations.', 18000.00),
(289424, N'Personal Trainer', N'Conducts individual training sessions and develops workout programs.', 25000.00),
(252718, N'Group Fitness Instructor', N'Leads group fitness classes and ensures exercises are performed correctly.', 22000.00),
(216394, N'Fitness Centre Manager', N'Organizes staff work and oversees the overall operations of the fitness centre.', 35000.00),
(272951, N'Cleaner', N'Maintains cleanliness and hygiene throughout the fitness centre.', 14000.00),
(248263, N'Massage Therapist', N'Provides sports and recovery massage services.', 20000.00),
(261583, N'Sales Manager', N'Advises clients on memberships and services and processes sales.', 19000.00),
(293627, N'Maintenance Technician', N'Maintains and repairs fitness equipment.', 17000.00);

INSERT INTO Services 
VALUES
(331469, N'Personal Training', N'Individual workout session with a personal trainer.', 600.00, '01:00:00'),
(389424, N'Group Fitness Class', N'Group workout led by a qualified fitness instructor.', 250.00, '01:00:00'),
(352718, N'Massage Therapy', N'Relaxing and recovery massage to reduce muscle tension.', 800.00, '01:00:00'),
(316394, N'Fitness Consultation', N'Consultation to assess fitness goals and develop a training plan.', 400.00, '00:30:00'),
(372951, N'Yoga Class', N'Yoga session focused on flexibility, balance, and relaxation.', 300.00, '01:00:00'),
(348263, N'Pilates Class', N'Pilates session focused on core strength, posture, and flexibility.', 350.00, '01:00:00'),
(361583, N'Body Composition Analysis', N'Assessment of body composition and basic fitness indicators.', 300.00, '00:30:00'),
(393627, N'Sauna Session', N'Sauna access for relaxation and post-workout recovery.', 200.00, '00:30:00');

INSERT INTO Memberships 
VALUES
(431469, N'Basic Monthly', N'Monthly', 12, '2026-10-01', '2026-10-31', N'Active'),
(489424, N'Student Monthly', N'Monthly', 12, '2026-10-05', '2026-11-04', N'Active'),
(452718, N'Unlimited Monthly', N'Monthly', 0, '2026-10-01', '2026-10-31', N'Active'),
(416394, N'Quarterly Membership', N'Quarterly', 36, '2026-10-01', '2026-12-31', N'Active'),
(472951, N'Annual Membership', N'Annual', 144, '2026-01-01', '2026-12-31', N'Active'),
(448263, N'10-Visit Pass', N'Visit Package', 10, '2026-09-15', '2026-12-15', N'Active'),
(461583, N'Weekend Membership', N'Weekend', 8, '2026-10-01', '2026-10-31', N'Active'),
(493627, N'Trial Membership', N'Trial', 3, '2026-10-10', '2026-10-20', N'Expired');

INSERT INTO SportHalls 
VALUES
(531469, N'Main Gym', N'Gym', 20, 250.0000, N'Main training area equipped with cardio machines and strength training equipment.', N'Available'),
(589424, N'Group Fitness Studio', N'Group Training', 25, 120.0000, N'Studio designed for group workouts, aerobics, and functional training.', N'Available'),
(552718, N'Yoga Studio', N'Mind and Body', 15, 80.0000, N'Quiet studio for yoga, meditation, and stretching sessions.', N'Available'),
(516394, N'Pilates Studio', N'Pilates', 12, 70.0000, N'Specialized studio equipped for Pilates and flexibility exercises.', N'Available'),
(572951, N'Boxing Room', N'Combat Sports', 10, 100.0000, N'Training room equipped with punching bags and boxing equipment.', N'Available'),
(548263, N'Indoor Cycling Studio', N'Cardio', 18, 90.0000, N'Studio equipped with stationary bikes for indoor cycling classes.', N'Available'),
(561583, N'Functional Training Zone', N'Functional Training', 15, 110.0000, N'Area for functional exercises, circuit training, and bodyweight workouts.', N'Under Maintenance'),
(593627, N'Private Training Room', N'Personal Training', 5, 40.0000, N'Private room for individual training sessions and fitness consultations.', N'Available');

INSERT INTO Employees 
VALUES
(631469, N'Holobyn', N'Yaroslav', N'Andriiovych', N'380671234501', '2007-09-03', N'slavaholobyn67@gmail.com', '2022-05-10', 231469, N'Active'),
(689424, N'Ivasyuk', N'Ivan', N'Yaroslavovich', N'380931234502', '1975-08-27', N'matanking99@gmail.com', '2023-02-15', 289424, N'Active'),
(652718, N'Sykora', N'Anastasia', N'Mykhailivna', N'380501234503', '2008-11-09', N'bestinstructorever4@gmail.com', '2021-09-01', 252718, N'Active'),
(616394, N'Drahomyretskyi', N'Andriy', N'Ivanovich', N'380671234504', '2008-01-18', N'dndowner77@gmail.com', '2020-01-20', 216394, N'Active'),
(672951, N'Klimovich', N'Andriy', N'Lyubomyrovych', N'380931234505', '2008-12-10', N'strongestmanalive12@gmail.com', '2024-04-08', 272951, N'Active'),
(648263, N'Zelenskyy', N'Volodymyr', N'Oleksandrovych', N'380501234506', '1993-12-05', N'mrpresident95@gmail.com', '2022-07-12', 248263, N'Active'),
(661583, N'Son', N'Goku', N'Bardokovich', N'380671234507', '1991-04-19', N'hopeofuniverse7@gmail.com', '2023-11-06', 261583, N'Active'),
(693627, N'Boichuk', N'Stanislav', N'Vyacheslavovych', N'380931234508', '2003-04-01', N'boichukstas11@gmail.com', '2024-06-03', 293627, N'Active'),
(625184, N'Zolo', N'Ivan', N'Vasylovich', N'380501234509', '2004-02-11', N'dumpkingcola0@gmail.com', '2019-08-19', 289424, N'On Leave'),
(657302, N'Potter', N'Harry', N'Jamesovich', N'380671234510', '1999-07-30', N'hogwardsstudent23@gmail.com', '2025-01-13', 293627, N'Active');

INSERT INTO GettingServices 
VALUES
(731469, 112280, 331469, 631469, '2026-10-01 09:00:00'),
(789424, 131469, 389424, 689424, '2026-10-02 10:30:00'),
(752718, 167671, 352718, 652718, '2026-10-03 12:00:00'),
(716394, 189424, 316394, 616394, '2026-10-04 14:00:00'),
(772951, 114883, 372951, 672951, '2026-10-05 16:30:00'),
(748263, 189424, 348263, 648263, '2026-10-06 11:00:00'),
(761583, 152718, 361583, 661583, '2026-10-07 13:30:00'),
(793627, 116394, 393627, 693627, '2026-10-08 15:00:00'),
(725184, 179424, 352718, 689424, '2026-10-09 17:00:00'),
(757302, 116394, 389424, 631469, '2026-10-10 18:30:00');

INSERT INTO Trainings 
VALUES
(831469, '2026-10-15', '08:00:00', '01:00:00', 689424, 531469, 15, N'Scheduled'),
(889424, '2026-10-15', '09:00:00', '01:00:00', 652718, 589424, 20, N'Scheduled'),
(852718, '2026-10-15', '10:30:00', '00:45:00', 648263, 552718, 12, N'Scheduled'),
(816394, '2026-10-15', '11:30:00', '01:00:00', 689424, 516394, 10, N'Scheduled'),
(872951, '2026-10-16', '13:00:00', '01:00:00', 652718, 561583, 10, N'Scheduled'),
(848263, '2026-10-16', '14:00:00', '00:45:00', 661583, 548263, 18, N'Scheduled'),
(861583, '2026-10-16', '15:30:00', '01:00:00', 648263, 552718, 12, N'Scheduled'),
(893627, '2026-10-17', '16:30:00', '01:30:00', 631469, 531469, 15, N'Scheduled'),
(825184, '2026-10-17', '18:00:00', '01:00:00', 689424, 589424, 20, N'Completed'),
(857302, '2026-10-18', '19:00:00', '00:45:00', 652718, 548263, 18, N'Cancelled');

INSERT INTO RecordTrainings 
VALUES
(931469, 112280, 831469, 331469, N'Confirmed'),
(989424, 131469, 889424, 389424, N'Confirmed'),
(952718, 167671, 852718, 352718, N'Confirmed'),
(916394, 179424, 816394, 316394, N'Confirmed'),
(972951, 114883, 872951, 316394, N'Pending'),
(948263, 189424, 848263, 372951, N'Confirmed'),
(961583, 152718, 861583, 348263, N'Cancelled'),
(993627, 116394, 893627, 361583, N'Confirmed'),
(925184, 167671, 825184, 393627, N'Completed'),
(957302, 189424, 857302, 389424, N'Cancelled');

INSERT INTO Payment
VALUES
(1031469, 112280, 431469, NULL, 2500.00, '2026-10-01 09:15:00', N'Card', N'Completed'),
(1089424, 131469, NULL, 331469, 600.00, '2026-10-02 10:00:00', N'Cash', N'Completed'),
(1052718, 167671, 489424, NULL, 4500.00, '2026-10-03 12:30:00', N'Bank Transfer', N'Completed'),
(1016394, 179424, NULL, 389424, 400.00, '2026-10-04 14:15:00', N'Card', N'Completed'),
(1072951, 114883, 452718, NULL, 18000.00, '2026-10-05 16:45:00', N'Card', N'Completed'),
(1048263, 189424, NULL, 352718, 350.00, '2026-10-06 11:30:00', N'Cash', N'Pending'),
(1061583, 152718, 416394, NULL, 1200.00, '2026-10-07 13:45:00', N'Card', N'Completed'),
(1093627, 116394, NULL, 316394, 200.00, '2026-10-08 15:30:00', N'Cash', N'Completed'),
(1025184, 112280, 472951, NULL, 1800.00, '2026-10-09 17:15:00', N'Bank Transfer', N'Pending'),
(1057302, 131469, NULL, 372951, 250.00, '2026-10-10 18:45:00', N'Card', N'Cancelled');

