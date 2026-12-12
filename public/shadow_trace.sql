BEGIN TRANSACTION;
CREATE TABLE access_logs (
  log_id INTEGER PRIMARY KEY,
  artifact_id INTEGER REFERENCES digital_artifacts(artifact_id),
  person_id INTEGER REFERENCES persons(person_id),
  system_label TEXT NOT NULL,
  event_at DATETIME NOT NULL,
  action_label TEXT NOT NULL,
  result_label TEXT NOT NULL,
  note TEXT
);
INSERT INTO "access_logs" VALUES(1,1,14,'Holloway Archive Registry','2025-02-14 10:00:00','view index','allowed','Routine archive index view.');
INSERT INTO "access_logs" VALUES(2,2,6,'Civic Signal Media Archive','2025-03-03 10:00:00','preserve public capture','allowed','Preservation action.');
INSERT INTO "access_logs" VALUES(3,3,7,'Pinecrest Call Records','2025-03-11 10:00:00','export metadata','allowed','Authorized metadata export.');
INSERT INTO "access_logs" VALUES(4,4,7,'Blue Quay Finance Archive','2025-04-04 14:00:00','view invoice set','allowed','Normal finance review.');
INSERT INTO "access_logs" VALUES(5,5,10,'Eastbank Research Archive','2025-04-24 10:00:00','compare profile metadata','allowed','Analyst review.');
INSERT INTO "access_logs" VALUES(6,6,14,'Atlas Repository','2025-05-12 09:00:00','read-only review','allowed','Scheduled visitor session.');
INSERT INTO "access_logs" VALUES(7,7,17,'Civic Calendar Archive','2025-05-31 09:00:00','view calendar record','allowed','Witness correction.');
INSERT INTO "access_logs" VALUES(8,8,21,'Northbridge Registry','2025-06-17 10:00:00','view company extract','allowed','Public registry consultation.');
INSERT INTO "access_logs" VALUES(9,9,21,'Atlas Repository','2025-07-03 13:00:00','view index scan','allowed','Custodian verified the record.');
INSERT INTO "access_logs" VALUES(10,10,NULL,'Public Social Archive','2025-07-04 13:00:00','capture public repost','allowed','Public content capture.');
INSERT INTO "access_logs" VALUES(11,11,14,'Ternion Records Room','2023-06-13 09:00:00','deposit registry copy','allowed','Original deposit entry.');
INSERT INTO "access_logs" VALUES(12,12,14,'Ternion Records Room','2023-06-14 09:00:00','deposit originator record','allowed','Separate original deposit.');
INSERT INTO "access_logs" VALUES(13,13,14,'Atlas Repository','2023-06-21 09:00:00','verify custody chain','allowed','Independent custody check.');
INSERT INTO "access_logs" VALUES(14,14,16,'Clearfield Audit Archive','2025-08-04 16:00:00','review finance note','allowed','Independent audit.');
INSERT INTO "access_logs" VALUES(15,15,30,'Investigation Case System','2025-09-10 13:00:00','compile evidence digest','allowed','Final case review.');
INSERT INTO "access_logs" VALUES(16,16,77,'Operations Registry','2025-02-14 10:33:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(17,17,39,'Operations Registry','2025-03-25 10:24:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(18,18,46,'Operations Registry','2025-05-12 15:48:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(19,19,89,'Operations Registry','2025-07-18 09:12:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(20,20,93,'Operations Registry','2025-03-15 13:57:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(21,21,52,'Operations Registry','2025-05-17 12:40:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(22,22,105,'Operations Registry','2025-09-20 12:37:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(23,23,57,'Operations Registry','2025-03-16 15:15:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(24,24,31,'Operations Registry','2025-03-24 15:45:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(25,25,31,'Operations Registry','2025-06-27 10:16:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(26,26,61,'Operations Registry','2025-09-29 08:01:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(27,27,44,'Operations Registry','2025-03-10 18:05:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(28,28,111,'Operations Registry','2025-09-09 15:45:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(29,29,99,'Operations Registry','2025-02-22 18:49:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(30,30,93,'Operations Registry','2025-03-02 10:55:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(31,31,88,'Operations Registry','2025-09-13 18:06:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(32,32,80,'Operations Registry','2025-04-01 14:44:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(33,33,106,'Operations Registry','2025-07-06 10:57:00','view schedule','allowed','Routine quarterly audit access.');
INSERT INTO "access_logs" VALUES(34,34,72,'Operations Registry','2025-07-27 17:22:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(35,35,38,'Operations Registry','2025-07-23 11:52:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(36,36,76,'Operations Registry','2025-03-19 13:09:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(37,37,69,'Operations Registry','2025-10-05 18:53:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(38,38,56,'Operations Registry','2025-04-27 17:31:00','view schedule','allowed','Routine quarterly audit access.');
INSERT INTO "access_logs" VALUES(39,39,68,'Operations Registry','2025-07-30 13:30:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(40,40,98,'Operations Registry','2025-08-28 14:34:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(41,41,37,'Operations Registry','2025-07-06 18:11:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(42,42,35,'Operations Registry','2025-09-20 09:00:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(43,43,80,'Operations Registry','2025-08-03 08:23:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(44,44,119,'Operations Registry','2025-08-27 09:23:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(45,45,51,'Operations Registry','2025-07-25 15:18:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(46,46,31,'Operations Registry','2025-08-05 08:50:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(47,47,89,'Operations Registry','2025-05-19 18:29:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(48,48,41,'Operations Registry','2025-08-30 09:01:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(49,49,35,'Operations Registry','2025-02-23 16:57:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(50,50,37,'Operations Registry','2025-02-17 08:29:00','view schedule','allowed','Routine index cleanup access.');
INSERT INTO "access_logs" VALUES(51,51,55,'Operations Registry','2025-08-12 14:26:00','view schedule','allowed','Routine quarterly audit access.');
INSERT INTO "access_logs" VALUES(52,52,50,'Operations Registry','2025-04-14 14:18:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(53,53,51,'Operations Registry','2025-05-27 15:48:00','view schedule','allowed','Routine quarterly audit access.');
INSERT INTO "access_logs" VALUES(54,54,53,'Operations Registry','2025-04-21 10:44:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(55,55,104,'Operations Registry','2025-05-16 09:19:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(56,56,102,'Operations Registry','2025-04-15 11:09:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(57,57,104,'Operations Registry','2025-07-31 18:00:00','view schedule','allowed','Routine quarterly audit access.');
INSERT INTO "access_logs" VALUES(58,58,44,'Operations Registry','2025-05-14 14:15:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(59,59,67,'Operations Registry','2025-02-20 18:24:00','view schedule','allowed','Routine backup rotation access.');
INSERT INTO "access_logs" VALUES(60,60,101,'Operations Registry','2025-04-02 16:04:00','view schedule','allowed','Routine staff training access.');
INSERT INTO "access_logs" VALUES(61,61,75,'Operations Registry','2025-07-15 14:49:00','view schedule','allowed','Routine catalog migration access.');
INSERT INTO "access_logs" VALUES(62,62,105,'Operations Registry','2025-06-30 17:24:00','view schedule','allowed','Routine vendor renewal access.');
INSERT INTO "access_logs" VALUES(63,63,60,'Operations Registry','2025-07-08 16:14:00','view schedule','allowed','Routine backup rotation access.');
CREATE TABLE aliases (
  alias_id INTEGER PRIMARY KEY,
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  alias_text TEXT NOT NULL UNIQUE,
  alias_type TEXT NOT NULL,
  first_seen DATE,
  last_seen DATE,
  confidence TEXT NOT NULL DEFAULT 'medium'
);
INSERT INTO "aliases" VALUES(1,1,'C.V.','initials','2023-06-13','2025-08-20','high');
INSERT INTO "aliases" VALUES(2,1,'northstar_17','account_alias','2023-06-13','2025-09-01','high');
INSERT INTO "aliases" VALUES(3,1,'Kestrel','handle','2023-07-01','2025-05-16','medium');
INSERT INTO "aliases" VALUES(4,2,'mvenn','account_alias','2024-02-12','2025-09-02','high');
INSERT INTO "aliases" VALUES(5,2,'Riverlight','handle','2024-04-01','2025-07-10','medium');
INSERT INTO "aliases" VALUES(6,3,'HarborGhost','handle','2024-06-01','2025-06-01','medium');
INSERT INTO "aliases" VALUES(7,3,'E.Crow','initials','2024-06-01','2025-08-01','high');
INSERT INTO "aliases" VALUES(8,4,'BlueLark','handle','2024-08-19','2025-07-01','medium');
INSERT INTO "aliases" VALUES(9,5,'OH-Records','account_alias','2024-01-03','2025-03-01','medium');
INSERT INTO "aliases" VALUES(10,6,'lensandline','account_alias','2024-03-10','2025-09-01','high');
INSERT INTO "aliases" VALUES(11,7,'vh_finance','account_alias','2024-05-14','2025-08-01','high');
INSERT INTO "aliases" VALUES(12,8,'avalin_public','account_alias','2024-06-20','2025-09-01','high');
INSERT INTO "aliases" VALUES(13,9,'np_coord','account_alias','2024-07-01','2025-05-01','medium');
INSERT INTO "aliases" VALUES(14,10,'iris_observer','account_alias','2024-09-01','2025-09-01','high');
INSERT INTO "aliases" VALUES(15,11,'danreed_work','account_alias','2024-01-10','2025-01-01','high');
INSERT INTO "aliases" VALUES(16,12,'alexm_notes','account_alias','2024-02-18','2025-05-01','medium');
INSERT INTO "aliases" VALUES(17,13,'squinn_support','account_alias','2024-04-22','2025-04-01','high');
INSERT INTO "aliases" VALUES(18,14,'archive_juno','account_alias','2024-05-09','2025-08-01','high');
INSERT INTO "aliases" VALUES(19,15,'liam_b','account_alias','2024-06-04','2025-03-01','medium');
INSERT INTO "aliases" VALUES(20,16,'maya_audit','account_alias','2024-07-22','2025-09-01','high');
INSERT INTO "aliases" VALUES(21,17,'theogrant','account_alias','2024-08-15','2025-06-01','high');
INSERT INTO "aliases" VALUES(22,18,'sam_river','account_alias','2024-09-09','2025-08-01','medium');
INSERT INTO "aliases" VALUES(23,19,'mira_comms','account_alias','2024-10-01','2025-08-01','high');
INSERT INTO "aliases" VALUES(24,20,'frost_vendor','account_alias','2024-10-17','2025-02-01','high');
INSERT INTO "aliases" VALUES(25,21,'clara_records','account_alias','2024-11-02','2025-08-01','high');
INSERT INTO "aliases" VALUES(26,22,'epike_witness','account_alias','2024-11-15','2025-07-01','high');
INSERT INTO "aliases" VALUES(27,23,'robin_research','account_alias','2024-12-01','2025-07-01','high');
INSERT INTO "aliases" VALUES(28,24,'jellis_case','account_alias','2024-12-14','2025-08-01','high');
INSERT INTO "aliases" VALUES(29,25,'tmoss_vendor','account_alias','2025-01-05','2025-06-01','medium');
INSERT INTO "aliases" VALUES(30,26,'casey_b_admin','account_alias','2025-01-10','2025-09-01','high');
INSERT INTO "aliases" VALUES(31,31,'dario_costa31','handle','2025-01-17','2025-08-23','low');
INSERT INTO "aliases" VALUES(32,32,'dario_hale32','handle','2025-01-26','2025-08-08','high');
INSERT INTO "aliases" VALUES(33,33,'dario_ibarra33','handle','2025-01-04','2025-10-16','low');
INSERT INTO "aliases" VALUES(34,34,'dario_lund34','handle','2025-02-21','2025-08-22','low');
INSERT INTO "aliases" VALUES(35,35,'dario_novak35','handle','2025-01-01','2025-09-01','high');
INSERT INTO "aliases" VALUES(36,36,'dario_quinn36','handle','2025-03-02','2025-08-03','low');
INSERT INTO "aliases" VALUES(37,37,'emil_berg37','handle','2025-02-03','2025-10-25','low');
INSERT INTO "aliases" VALUES(38,38,'emil_haines38','handle','2025-02-21','2025-07-22','medium');
INSERT INTO "aliases" VALUES(39,39,'emil_kovac39','handle','2025-01-16','2025-09-15','low');
INSERT INTO "aliases" VALUES(40,40,'emil_moreau40','handle','2025-02-02','2025-08-28','high');
INSERT INTO "aliases" VALUES(41,41,'emil_novak41','handle','2025-01-26','2025-09-02','low');
INSERT INTO "aliases" VALUES(42,42,'emil_petrov42','handle','2025-01-28','2025-08-09','low');
INSERT INTO "aliases" VALUES(43,43,'emil_sato43','handle','2025-02-14','2025-08-26','low');
INSERT INTO "aliases" VALUES(44,44,'felix_berg44','handle','2025-01-17','2025-09-04','medium');
INSERT INTO "aliases" VALUES(45,45,'felix_costa45','handle','2025-01-23','2025-08-12','low');
INSERT INTO "aliases" VALUES(46,46,'felix_hale46','handle','2025-01-16','2025-09-22','low');
INSERT INTO "aliases" VALUES(47,47,'felix_novak47','handle','2025-02-07','2025-07-25','medium');
INSERT INTO "aliases" VALUES(48,48,'felix_quinn48','handle','2025-02-12','2025-10-19','high');
INSERT INTO "aliases" VALUES(49,49,'felix_sato49','handle','2025-02-16','2025-10-07','high');
INSERT INTO "aliases" VALUES(50,50,'hana_berg50','handle','2025-02-28','2025-09-25','high');
INSERT INTO "aliases" VALUES(51,51,'hana_hale51','handle','2025-01-03','2025-08-06','high');
INSERT INTO "aliases" VALUES(52,52,'hana_moreau52','handle','2025-02-10','2025-07-22','high');
INSERT INTO "aliases" VALUES(53,53,'hana_novak53','handle','2025-02-21','2025-07-28','high');
INSERT INTO "aliases" VALUES(54,54,'hana_petrov54','handle','2025-01-17','2025-07-29','medium');
INSERT INTO "aliases" VALUES(55,55,'hana_ruiz55','handle','2025-01-05','2025-09-19','high');
INSERT INTO "aliases" VALUES(56,56,'ines_berg56','handle','2025-01-22','2025-08-21','high');
INSERT INTO "aliases" VALUES(57,57,'ines_costa57','handle','2025-01-04','2025-09-20','medium');
INSERT INTO "aliases" VALUES(58,58,'ines_haines58','handle','2025-01-19','2025-10-18','high');
INSERT INTO "aliases" VALUES(59,59,'ines_ibarra59','handle','2025-02-27','2025-09-28','low');
INSERT INTO "aliases" VALUES(60,60,'ines_moreau60','handle','2025-01-30','2025-07-29','high');
INSERT INTO "aliases" VALUES(61,61,'ines_petrov61','handle','2025-02-07','2025-07-31','low');
INSERT INTO "aliases" VALUES(62,62,'jonas_berg62','handle','2025-02-26','2025-08-03','high');
INSERT INTO "aliases" VALUES(63,63,'jonas_costa63','handle','2025-01-11','2025-07-20','medium');
INSERT INTO "aliases" VALUES(64,64,'jonas_lund64','handle','2025-01-27','2025-09-02','medium');
INSERT INTO "aliases" VALUES(65,65,'jonas_moreau65','handle','2025-02-18','2025-09-01','medium');
INSERT INTO "aliases" VALUES(66,66,'jonas_novak66','handle','2025-01-17','2025-09-05','low');
INSERT INTO "aliases" VALUES(67,67,'lena_berg67','handle','2025-02-18','2025-08-24','low');
INSERT INTO "aliases" VALUES(68,68,'lena_haines68','handle','2025-01-16','2025-08-23','medium');
INSERT INTO "aliases" VALUES(69,69,'lena_hale69','handle','2025-02-26','2025-07-23','high');
INSERT INTO "aliases" VALUES(70,70,'lena_novak70','handle','2025-01-29','2025-10-06','low');
INSERT INTO "aliases" VALUES(71,71,'lena_okafor71','handle','2025-01-11','2025-09-18','medium');
INSERT INTO "aliases" VALUES(72,72,'lena_ruiz72','handle','2025-01-26','2025-10-11','low');
INSERT INTO "aliases" VALUES(73,73,'lena_sato73','handle','2025-02-11','2025-08-09','low');
INSERT INTO "aliases" VALUES(74,74,'marek_hale74','handle','2025-02-18','2025-09-15','medium');
INSERT INTO "aliases" VALUES(75,75,'marek_ibarra75','handle','2025-02-05','2025-07-31','medium');
INSERT INTO "aliases" VALUES(76,76,'marek_kovac76','handle','2025-01-25','2025-09-10','high');
INSERT INTO "aliases" VALUES(77,77,'marek_novak77','handle','2025-02-01','2025-08-24','high');
INSERT INTO "aliases" VALUES(78,78,'marek_petrov78','handle','2025-02-27','2025-08-20','medium');
INSERT INTO "aliases" VALUES(79,79,'marek_ruiz79','handle','2025-01-03','2025-09-12','high');
INSERT INTO "aliases" VALUES(80,80,'mira_berg80','handle','2025-01-26','2025-09-25','medium');
INSERT INTO "aliases" VALUES(81,81,'mira_lund81','handle','2025-01-10','2025-09-24','high');
INSERT INTO "aliases" VALUES(82,82,'mira_novak82','handle','2025-01-15','2025-09-30','low');
INSERT INTO "aliases" VALUES(83,83,'mira_ruiz83','handle','2025-02-14','2025-10-25','low');
INSERT INTO "aliases" VALUES(84,84,'noor_haines84','handle','2025-01-15','2025-10-04','low');
INSERT INTO "aliases" VALUES(85,85,'noor_ibarra85','handle','2025-01-31','2025-09-25','low');
INSERT INTO "aliases" VALUES(86,86,'noor_moreau86','handle','2025-01-04','2025-07-22','low');
INSERT INTO "aliases" VALUES(87,87,'noor_petrov87','handle','2025-03-01','2025-09-05','low');
INSERT INTO "aliases" VALUES(88,88,'noor_quinn88','handle','2025-01-24','2025-10-15','medium');
INSERT INTO "aliases" VALUES(89,89,'oskar_berg89','handle','2025-01-14','2025-09-21','low');
INSERT INTO "aliases" VALUES(90,90,'oskar_haines90','handle','2025-02-18','2025-08-26','low');
INSERT INTO "aliases" VALUES(91,91,'oskar_ibarra91','handle','2025-01-27','2025-10-13','low');
INSERT INTO "aliases" VALUES(92,92,'oskar_moreau92','handle','2025-01-02','2025-10-04','low');
INSERT INTO "aliases" VALUES(93,93,'oskar_novak93','handle','2025-01-29','2025-10-19','medium');
INSERT INTO "aliases" VALUES(94,94,'oskar_okafor94','handle','2025-01-12','2025-10-11','high');
INSERT INTO "aliases" VALUES(95,95,'oskar_quinn95','handle','2025-02-23','2025-09-05','medium');
INSERT INTO "aliases" VALUES(96,96,'priya_novak96','handle','2025-01-06','2025-09-02','medium');
INSERT INTO "aliases" VALUES(97,97,'priya_okafor97','handle','2025-02-19','2025-08-28','medium');
INSERT INTO "aliases" VALUES(98,98,'priya_quinn98','handle','2025-02-04','2025-09-15','low');
INSERT INTO "aliases" VALUES(99,99,'priya_sato99','handle','2025-01-16','2025-10-08','medium');
INSERT INTO "aliases" VALUES(100,100,'ruben_berg100','handle','2025-01-17','2025-08-13','high');
INSERT INTO "aliases" VALUES(101,101,'ruben_hale101','handle','2025-01-17','2025-10-23','high');
INSERT INTO "aliases" VALUES(102,102,'ruben_ibarra102','handle','2025-02-16','2025-10-24','high');
INSERT INTO "aliases" VALUES(103,103,'ruben_moreau103','handle','2025-02-15','2025-09-17','medium');
INSERT INTO "aliases" VALUES(104,104,'ruben_ruiz104','handle','2025-03-01','2025-09-21','low');
INSERT INTO "aliases" VALUES(105,105,'sofia_costa105','handle','2025-01-21','2025-08-29','medium');
INSERT INTO "aliases" VALUES(106,106,'sofia_hale106','handle','2025-01-16','2025-09-10','low');
INSERT INTO "aliases" VALUES(107,107,'sofia_ibarra107','handle','2025-02-26','2025-08-02','low');
INSERT INTO "aliases" VALUES(108,108,'sofia_kovac108','handle','2025-02-15','2025-09-15','low');
INSERT INTO "aliases" VALUES(109,109,'sofia_lund109','handle','2025-02-17','2025-09-26','high');
INSERT INTO "aliases" VALUES(110,110,'sofia_quinn110','handle','2025-02-06','2025-08-23','medium');
INSERT INTO "aliases" VALUES(111,111,'sofia_sato111','handle','2025-01-16','2025-08-19','low');
INSERT INTO "aliases" VALUES(112,112,'talia_novak112','handle','2025-01-16','2025-09-22','high');
INSERT INTO "aliases" VALUES(113,113,'talia_okafor113','handle','2025-01-01','2025-09-18','low');
INSERT INTO "aliases" VALUES(114,114,'talia_petrov114','handle','2025-01-15','2025-08-04','low');
INSERT INTO "aliases" VALUES(115,115,'tomas_berg115','handle','2025-01-29','2025-10-05','medium');
INSERT INTO "aliases" VALUES(116,116,'tomas_lund116','handle','2025-01-24','2025-09-01','low');
INSERT INTO "aliases" VALUES(117,117,'tomas_moreau117','handle','2025-02-22','2025-07-21','medium');
INSERT INTO "aliases" VALUES(118,118,'tomas_novak118','handle','2025-01-03','2025-09-21','high');
INSERT INTO "aliases" VALUES(119,119,'tomas_petrov119','handle','2025-02-10','2025-09-26','low');
INSERT INTO "aliases" VALUES(120,120,'tomas_quinn120','handle','2025-02-12','2025-08-28','medium');
CREATE TABLE bank_accounts (
  account_id INTEGER PRIMARY KEY,
  company_id INTEGER REFERENCES companies(company_id),
  person_id INTEGER REFERENCES persons(person_id),
  bank_label TEXT NOT NULL,
  account_ref TEXT NOT NULL UNIQUE,
  currency TEXT NOT NULL,
  opened_on DATE,
  closed_on DATE,
  CHECK ((company_id IS NOT NULL) OR (person_id IS NOT NULL))
);
INSERT INTO "bank_accounts" VALUES(1,7,NULL,'Oriole Cooperative','ACCT-CMP-007A','USD','2024-05-14',NULL);
INSERT INTO "bank_accounts" VALUES(2,5,NULL,'Oriole Cooperative','ACCT-CMP-005','USD','2024-01-01',NULL);
INSERT INTO "bank_accounts" VALUES(3,8,NULL,'North Coast Mutual','ACCT-CMP-008','USD','2024-02-01',NULL);
INSERT INTO "bank_accounts" VALUES(4,14,NULL,'North Coast Mutual','ACCT-CMP-014','CAD','2024-10-01','2025-02-01');
INSERT INTO "bank_accounts" VALUES(5,1,NULL,'Harbor Community Bank','ACCT-CMP-001','USD','2016-04-12',NULL);
INSERT INTO "bank_accounts" VALUES(6,2,NULL,'Harbor Community Bank','ACCT-CMP-002','GBP','2018-07-03',NULL);
INSERT INTO "bank_accounts" VALUES(7,3,NULL,'North Coast Mutual','ACCT-CMP-003','CAD','2019-02-11',NULL);
INSERT INTO "bank_accounts" VALUES(8,4,NULL,'Harbor Community Bank','ACCT-CMP-004','EUR','2020-06-20',NULL);
INSERT INTO "bank_accounts" VALUES(9,6,NULL,'Harbor Community Bank','ACCT-CMP-006','GBP','2017-09-30',NULL);
INSERT INTO "bank_accounts" VALUES(10,7,NULL,'Oriole Cooperative','ACCT-CMP-007','EUR','2015-01-08',NULL);
INSERT INTO "bank_accounts" VALUES(11,9,NULL,'North Coast Mutual','ACCT-CMP-009','USD','2022-02-01',NULL);
INSERT INTO "bank_accounts" VALUES(12,10,NULL,'Harbor Community Bank','ACCT-CMP-010','EUR','2013-05-22',NULL);
INSERT INTO "bank_accounts" VALUES(13,NULL,1,'Harbor Community Bank','ACCT-PER-001','USD','2023-05-01',NULL);
INSERT INTO "bank_accounts" VALUES(14,NULL,2,'Harbor Community Bank','ACCT-PER-002','GBP','2024-02-12',NULL);
INSERT INTO "bank_accounts" VALUES(15,NULL,3,'North Coast Mutual','ACCT-PER-003','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(16,NULL,31,'Maple Trust','ACCT-P-0031','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(17,NULL,32,'Maple Trust','ACCT-P-0032','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(18,NULL,33,'Oriole Cooperative','ACCT-P-0033','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(19,NULL,34,'Maple Trust','ACCT-P-0034','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(20,NULL,35,'Oriole Cooperative','ACCT-P-0035','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(21,NULL,36,'Maple Trust','ACCT-P-0036','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(22,NULL,37,'Maple Trust','ACCT-P-0037','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(23,NULL,38,'Maple Trust','ACCT-P-0038','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(24,NULL,39,'Maple Trust','ACCT-P-0039','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(25,NULL,40,'Oriole Cooperative','ACCT-P-0040','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(26,NULL,41,'Maple Trust','ACCT-P-0041','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(27,NULL,42,'Oriole Cooperative','ACCT-P-0042','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(28,NULL,43,'Oriole Cooperative','ACCT-P-0043','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(29,NULL,44,'Oriole Cooperative','ACCT-P-0044','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(30,NULL,45,'Oriole Cooperative','ACCT-P-0045','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(31,NULL,46,'Maple Trust','ACCT-P-0046','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(32,NULL,47,'Oriole Cooperative','ACCT-P-0047','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(33,NULL,48,'Maple Trust','ACCT-P-0048','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(34,NULL,49,'Oriole Cooperative','ACCT-P-0049','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(35,NULL,50,'Oriole Cooperative','ACCT-P-0050','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(36,NULL,51,'Oriole Cooperative','ACCT-P-0051','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(37,NULL,52,'Maple Trust','ACCT-P-0052','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(38,NULL,53,'Maple Trust','ACCT-P-0053','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(39,NULL,54,'Maple Trust','ACCT-P-0054','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(40,NULL,55,'Oriole Cooperative','ACCT-P-0055','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(41,NULL,56,'Maple Trust','ACCT-P-0056','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(42,NULL,57,'Maple Trust','ACCT-P-0057','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(43,NULL,58,'Oriole Cooperative','ACCT-P-0058','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(44,NULL,59,'Maple Trust','ACCT-P-0059','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(45,NULL,60,'Oriole Cooperative','ACCT-P-0060','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(46,NULL,61,'Maple Trust','ACCT-P-0061','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(47,NULL,62,'Oriole Cooperative','ACCT-P-0062','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(48,NULL,63,'Oriole Cooperative','ACCT-P-0063','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(49,NULL,64,'Maple Trust','ACCT-P-0064','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(50,NULL,65,'Maple Trust','ACCT-P-0065','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(51,NULL,66,'Maple Trust','ACCT-P-0066','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(52,NULL,67,'Oriole Cooperative','ACCT-P-0067','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(53,NULL,68,'Maple Trust','ACCT-P-0068','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(54,NULL,69,'Maple Trust','ACCT-P-0069','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(55,NULL,70,'Oriole Cooperative','ACCT-P-0070','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(56,NULL,71,'Maple Trust','ACCT-P-0071','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(57,NULL,72,'Oriole Cooperative','ACCT-P-0072','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(58,NULL,73,'Maple Trust','ACCT-P-0073','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(59,NULL,74,'Maple Trust','ACCT-P-0074','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(60,NULL,75,'Maple Trust','ACCT-P-0075','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(61,NULL,76,'Oriole Cooperative','ACCT-P-0076','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(62,NULL,77,'Maple Trust','ACCT-P-0077','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(63,NULL,78,'Oriole Cooperative','ACCT-P-0078','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(64,NULL,79,'Oriole Cooperative','ACCT-P-0079','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(65,NULL,80,'Oriole Cooperative','ACCT-P-0080','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(66,NULL,81,'Oriole Cooperative','ACCT-P-0081','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(67,NULL,82,'Maple Trust','ACCT-P-0082','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(68,NULL,83,'Maple Trust','ACCT-P-0083','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(69,NULL,84,'Oriole Cooperative','ACCT-P-0084','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(70,NULL,85,'Maple Trust','ACCT-P-0085','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(71,NULL,86,'Maple Trust','ACCT-P-0086','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(72,NULL,87,'Maple Trust','ACCT-P-0087','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(73,NULL,88,'Oriole Cooperative','ACCT-P-0088','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(74,NULL,89,'Maple Trust','ACCT-P-0089','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(75,NULL,90,'Maple Trust','ACCT-P-0090','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(76,NULL,91,'Oriole Cooperative','ACCT-P-0091','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(77,NULL,92,'Maple Trust','ACCT-P-0092','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(78,NULL,93,'Oriole Cooperative','ACCT-P-0093','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(79,NULL,94,'Maple Trust','ACCT-P-0094','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(80,NULL,95,'Maple Trust','ACCT-P-0095','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(81,NULL,96,'Maple Trust','ACCT-P-0096','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(82,NULL,97,'Maple Trust','ACCT-P-0097','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(83,NULL,98,'Maple Trust','ACCT-P-0098','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(84,NULL,99,'Oriole Cooperative','ACCT-P-0099','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(85,NULL,100,'Oriole Cooperative','ACCT-P-0100','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(86,NULL,101,'Oriole Cooperative','ACCT-P-0101','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(87,NULL,102,'Maple Trust','ACCT-P-0102','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(88,NULL,103,'Oriole Cooperative','ACCT-P-0103','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(89,NULL,104,'Oriole Cooperative','ACCT-P-0104','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(90,NULL,105,'Oriole Cooperative','ACCT-P-0105','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(91,NULL,106,'Maple Trust','ACCT-P-0106','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(92,NULL,107,'Maple Trust','ACCT-P-0107','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(93,NULL,108,'Oriole Cooperative','ACCT-P-0108','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(94,NULL,109,'Maple Trust','ACCT-P-0109','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(95,NULL,110,'Oriole Cooperative','ACCT-P-0110','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(96,NULL,111,'Maple Trust','ACCT-P-0111','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(97,NULL,112,'Oriole Cooperative','ACCT-P-0112','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(98,NULL,113,'Maple Trust','ACCT-P-0113','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(99,NULL,114,'Oriole Cooperative','ACCT-P-0114','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(100,NULL,115,'Oriole Cooperative','ACCT-P-0115','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(101,NULL,116,'Oriole Cooperative','ACCT-P-0116','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(102,NULL,117,'Oriole Cooperative','ACCT-P-0117','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(103,NULL,118,'Oriole Cooperative','ACCT-P-0118','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(104,NULL,119,'Maple Trust','ACCT-P-0119','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(105,NULL,120,'Maple Trust','ACCT-P-0120','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(106,16,NULL,'Maple Trust','ACCT-C-0016','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(107,17,NULL,'Maple Trust','ACCT-C-0017','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(108,18,NULL,'Maple Trust','ACCT-C-0018','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(109,19,NULL,'Maple Trust','ACCT-C-0019','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(110,20,NULL,'Maple Trust','ACCT-C-0020','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(111,21,NULL,'Maple Trust','ACCT-C-0021','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(112,22,NULL,'Maple Trust','ACCT-C-0022','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(113,23,NULL,'Maple Trust','ACCT-C-0023','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(114,24,NULL,'Maple Trust','ACCT-C-0024','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(115,25,NULL,'Maple Trust','ACCT-C-0025','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(116,26,NULL,'Maple Trust','ACCT-C-0026','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(117,27,NULL,'Maple Trust','ACCT-C-0027','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(118,28,NULL,'Maple Trust','ACCT-C-0028','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(119,29,NULL,'Maple Trust','ACCT-C-0029','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(120,30,NULL,'Maple Trust','ACCT-C-0030','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(121,31,NULL,'Maple Trust','ACCT-C-0031','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(122,32,NULL,'Maple Trust','ACCT-C-0032','USD','2024-06-01',NULL);
INSERT INTO "bank_accounts" VALUES(123,33,NULL,'Maple Trust','ACCT-C-0033','USD','2024-06-01',NULL);
CREATE TABLE case_connections (
  connection_id INTEGER PRIMARY KEY,
  from_case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  to_case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  connection_type TEXT NOT NULL,
  explanation TEXT NOT NULL,
  CHECK (from_case_id <> to_case_id)
);
INSERT INTO "case_connections" VALUES(1,1,2,'clue','The opening archive post points to a repeated phrase.');
INSERT INTO "case_connections" VALUES(2,2,3,'lead','Post timestamps produce a list of relevant contacts.');
INSERT INTO "case_connections" VALUES(3,3,4,'dead_end','The call cluster is routine; return to the document index.');
INSERT INTO "case_connections" VALUES(4,4,5,'branch','The abbreviation is not the group name; financial records are a separate lead.');
INSERT INTO "case_connections" VALUES(5,5,6,'lead','Invoice metadata helps distinguish entities before alias comparison.');
INSERT INTO "case_connections" VALUES(6,6,7,'lead','The C.V. alias points to an archive custody record.');
INSERT INTO "case_connections" VALUES(7,7,8,'branch','Read-only access is not proof of wrongdoing; check witness chronology.');
INSERT INTO "case_connections" VALUES(8,8,9,'lead','Corrected dates reveal a useful corporate timeline.');
INSERT INTO "case_connections" VALUES(9,9,10,'lead','Independent company and archive records justify checking the name reference.');
INSERT INTO "case_connections" VALUES(10,10,11,'lead','The group name is established; the founder remains to be confirmed.');
INSERT INTO "case_connections" VALUES(11,11,12,'final','The early originator records support the final attribution.');
INSERT INTO "case_connections" VALUES(12,3,8,'cross-check','The disputed consultant appears in both the call and witness branches.');
INSERT INTO "case_connections" VALUES(13,5,9,'cross-check','A vendor relation recurs but is explicitly not proof of membership.');
INSERT INTO "case_connections" VALUES(14,2,10,'cross-check','Public reposts are compared against verified archived documents.');
INSERT INTO "case_connections" VALUES(15,6,11,'cross-check','Alias mapping feeds into the founding-era chronology.');
CREATE TABLE companies (
  company_id INTEGER PRIMARY KEY,
  company_name TEXT NOT NULL UNIQUE,
  industry TEXT NOT NULL,
  country_code TEXT,
  founded_on DATE,
  status TEXT NOT NULL,
  notes TEXT
);
INSERT INTO "companies" VALUES(1,'Holloway Data Cooperative','data services','US','2016-04-12','active','Victim organization in the opening case.');
INSERT INTO "companies" VALUES(2,'Meridian Archive Services','records management','GB','2018-07-03','active','Archive contractor.');
INSERT INTO "companies" VALUES(3,'Northbridge Data Group','analytics','CA','2019-02-11','active','Former employer of several witnesses.');
INSERT INTO "companies" VALUES(4,'Ternion Research','research services','IE','2020-06-20','active','Early professional connection in the founder timeline.');
INSERT INTO "companies" VALUES(5,'Blue Quay Analytics','consulting','US','2021-03-15','active','Consultancy appearing in financial records.');
INSERT INTO "companies" VALUES(6,'Lantern Public Relations','communications','GB','2017-09-30','active','Source of a misleading public narrative.');
INSERT INTO "companies" VALUES(7,'Oriole Finance Cooperative','financial services','NL','2015-01-08','active','Fictional payment processor.');
INSERT INTO "companies" VALUES(8,'Redstone Logistics','logistics','CA','2014-08-17','active','Vendor in unrelated records.');
INSERT INTO "companies" VALUES(9,'Civic Signal Media','media','US','2022-02-01','active','Publishes several public statements.');
INSERT INTO "companies" VALUES(10,'Atlas Records Bureau','records services','IE','2013-05-22','active','Archive custodian.');
INSERT INTO "companies" VALUES(11,'Pinecrest Telecom','telecommunications','GB','2012-10-10','active','Supplies fictional call metadata.');
INSERT INTO "companies" VALUES(12,'Eastbank Consulting','consulting','US','2019-12-02','active','Independent consulting firm.');
INSERT INTO "companies" VALUES(13,'Clearfield Labs','research','SG','2021-11-09','active','Former contractor.');
INSERT INTO "companies" VALUES(14,'Greyline Services','business services','CA','2018-01-19','closed','Company involved in a false financial lead.');
INSERT INTO "companies" VALUES(15,'West Quay Media','publishing','GB','2020-03-04','active','Unrelated company with a confusing similar name.');
INSERT INTO "companies" VALUES(16,'Alder Works','education','US','2017-10-06','active','Unrelated local business.');
INSERT INTO "companies" VALUES(17,'Alder Partners','data services','CA','2014-05-30','active','Unrelated local business.');
INSERT INTO "companies" VALUES(18,'Alder Systems','data services','GB','2015-09-13','active','Unrelated local business.');
INSERT INTO "companies" VALUES(19,'Beacon Works','logistics','US','2019-04-09','active','Unrelated local business.');
INSERT INTO "companies" VALUES(20,'Beacon Partners','education','US','2015-06-03','active','Unrelated local business.');
INSERT INTO "companies" VALUES(21,'Beacon Systems','data services','CA','2015-03-26','active','Unrelated local business.');
INSERT INTO "companies" VALUES(22,'Cobalt Works','logistics','CA','2018-12-18','active','Unrelated local business.');
INSERT INTO "companies" VALUES(23,'Cobalt Partners','finance','US','2017-09-29','active','Unrelated local business.');
INSERT INTO "companies" VALUES(24,'Cobalt Systems','data services','US','2017-12-17','active','Unrelated local business.');
INSERT INTO "companies" VALUES(25,'Drift Works','finance','GB','2016-04-07','active','Unrelated local business.');
INSERT INTO "companies" VALUES(26,'Drift Partners','education','CA','2015-02-05','active','Unrelated local business.');
INSERT INTO "companies" VALUES(27,'Drift Systems','education','CA','2014-07-08','active','Unrelated local business.');
INSERT INTO "companies" VALUES(28,'Ember Works','education','US','2015-11-24','active','Unrelated local business.');
INSERT INTO "companies" VALUES(29,'Ember Partners','finance','CA','2017-12-11','active','Unrelated local business.');
INSERT INTO "companies" VALUES(30,'Ember Systems','logistics','CA','2015-11-10','active','Unrelated local business.');
INSERT INTO "companies" VALUES(31,'Fjord Works','education','GB','2019-05-22','active','Unrelated local business.');
INSERT INTO "companies" VALUES(32,'Fjord Partners','logistics','US','2019-02-25','active','Unrelated local business.');
INSERT INTO "companies" VALUES(33,'Fjord Systems','data services','US','2014-06-22','active','Unrelated local business.');
CREATE TABLE company_relations (
  relation_id INTEGER PRIMARY KEY,
  company_id_a INTEGER NOT NULL REFERENCES companies(company_id),
  company_id_b INTEGER NOT NULL REFERENCES companies(company_id),
  relation_type TEXT NOT NULL,
  start_date DATE,
  end_date DATE,
  notes TEXT,
  CHECK (company_id_a <> company_id_b)
);
INSERT INTO "company_relations" VALUES(1,1,2,'archive services agreement','2023-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(2,2,10,'records transfer','2024-01-01',NULL,'Shared archive vendor.');
INSERT INTO "company_relations" VALUES(3,3,4,'research subcontract','2023-09-01','2024-03-01','Early professional link.');
INSERT INTO "company_relations" VALUES(4,5,7,'payment services','2024-01-01',NULL,'Normal vendor arrangement.');
INSERT INTO "company_relations" VALUES(5,6,9,'media consultancy','2024-05-01',NULL,'Public relations arrangement.');
INSERT INTO "company_relations" VALUES(6,8,14,'former logistics contract','2024-10-01','2025-02-01','Unrelated to the main investigation.');
INSERT INTO "company_relations" VALUES(7,12,13,'research collaboration','2024-06-01',NULL,'Independent collaboration.');
INSERT INTO "company_relations" VALUES(8,4,5,'historical shared client','2023-05-01','2023-12-31','Historical overlap only.');
INSERT INTO "company_relations" VALUES(9,3,12,'data review contract','2024-04-01',NULL,'Routine professional services.');
INSERT INTO "company_relations" VALUES(10,15,9,'publishing arrangement','2024-03-01',NULL,'Unrelated name similarity.');
INSERT INTO "company_relations" VALUES(11,16,17,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(12,17,18,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(13,18,19,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(14,19,20,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(15,20,21,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(16,21,22,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(17,22,23,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(18,23,24,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(19,24,25,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(20,25,26,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(21,26,27,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(22,27,28,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(23,28,29,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(24,29,30,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(25,30,31,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(26,31,32,'service agreement','2025-01-01',NULL,'Routine business link.');
INSERT INTO "company_relations" VALUES(27,32,33,'service agreement','2025-01-01',NULL,'Routine business link.');
CREATE TABLE digital_artifacts (
  artifact_id INTEGER PRIMARY KEY,
  artifact_type TEXT NOT NULL,
  artifact_ref TEXT NOT NULL UNIQUE,
  collected_at DATETIME NOT NULL,
  associated_person_id INTEGER REFERENCES persons(person_id),
  associated_company_id INTEGER REFERENCES companies(company_id),
  summary TEXT NOT NULL,
  integrity_status TEXT NOT NULL
);
INSERT INTO "digital_artifacts" VALUES(1,'archive index','ART-001','2025-02-16 09:00:00',14,10,'Preserved index page for the Holloway archive.','verified');
INSERT INTO "digital_artifacts" VALUES(2,'post capture','ART-002','2025-03-03 11:00:00',6,9,'Timestamped capture of repeated public wording.','verified');
INSERT INTO "digital_artifacts" VALUES(3,'call metadata export','ART-003','2025-03-11 11:00:00',7,11,'Metadata-only call export.','verified');
INSERT INTO "digital_artifacts" VALUES(4,'invoice scan','ART-004','2025-04-04 15:00:00',7,5,'Scanned invoice set with duplicate-looking references.','verified');
INSERT INTO "digital_artifacts" VALUES(5,'profile archive','ART-005','2025-04-24 10:00:00',10,12,'Archived profile metadata for alias comparison.','verified');
INSERT INTO "digital_artifacts" VALUES(6,'custody record','ART-006','2025-05-13 09:00:00',14,10,'Archive visitor custody and read-only access confirmation.','verified');
INSERT INTO "digital_artifacts" VALUES(7,'calendar extract','ART-007','2025-05-31 09:00:00',17,9,'Calendar metadata that conflicts with an early witness summary.','verified');
INSERT INTO "digital_artifacts" VALUES(8,'registry extract','ART-008','2025-06-17 10:00:00',21,3,'Company and employment relationship extract.','verified');
INSERT INTO "digital_artifacts" VALUES(9,'document scan','ART-009','2025-07-03 13:00:00',21,10,'Scan of the archive index that contains NullCourier.','verified');
INSERT INTO "digital_artifacts" VALUES(10,'repost metadata','ART-010','2025-07-04 13:00:00',NULL,9,'Metadata for a reposting account; authorship unknown.','verified');
INSERT INTO "digital_artifacts" VALUES(11,'early registry copy','ART-011','2023-06-13 10:00:00',1,4,'Early registry record carrying the initials C.V.','verified');
INSERT INTO "digital_artifacts" VALUES(12,'originator record','ART-012','2023-06-14 10:00:00',1,4,'Early project record naming Corin Adair Voss.','verified');
INSERT INTO "digital_artifacts" VALUES(13,'custody confirmation','ART-013','2023-06-21 09:00:00',14,10,'Independent custody confirmation for the early originator record.','verified');
INSERT INTO "digital_artifacts" VALUES(14,'finance audit note','ART-014','2025-08-04 17:00:00',16,13,'Independent review of historic records deposits.','verified');
INSERT INTO "digital_artifacts" VALUES(15,'final digest','ART-015','2025-09-10 13:00:00',30,10,'Final cross-reference of group and founder evidence.','verified');
INSERT INTO "digital_artifacts" VALUES(16,'system log','ART-200','2025-02-14 13:18:00',77,28,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(17,'system log','ART-201','2025-03-25 14:33:00',39,22,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(18,'system log','ART-202','2025-05-12 15:15:00',46,22,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(19,'system log','ART-203','2025-07-18 09:39:00',89,19,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(20,'system log','ART-204','2025-03-15 12:43:00',93,23,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(21,'system log','ART-205','2025-05-17 16:16:00',52,17,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(22,'system log','ART-206','2025-09-20 14:37:00',105,16,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(23,'system log','ART-207','2025-03-16 16:46:00',57,21,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(24,'system log','ART-208','2025-03-24 08:56:00',31,16,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(25,'system log','ART-209','2025-06-27 16:00:00',31,30,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(26,'system log','ART-210','2025-09-29 10:09:00',61,26,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(27,'system log','ART-211','2025-03-10 08:54:00',44,20,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(28,'system log','ART-212','2025-09-09 09:22:00',111,20,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(29,'system log','ART-213','2025-02-22 10:07:00',99,18,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(30,'system log','ART-214','2025-03-02 13:33:00',93,26,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(31,'system log','ART-215','2025-09-13 09:10:00',88,26,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(32,'system log','ART-216','2025-04-01 11:58:00',80,25,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(33,'system log','ART-217','2025-07-06 18:59:00',106,23,'Log export from quarterly audit.','verified');
INSERT INTO "digital_artifacts" VALUES(34,'system log','ART-218','2025-07-27 09:46:00',72,19,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(35,'system log','ART-219','2025-07-23 16:46:00',38,28,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(36,'system log','ART-220','2025-03-19 09:42:00',76,30,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(37,'system log','ART-221','2025-10-05 16:50:00',69,26,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(38,'system log','ART-222','2025-04-27 13:29:00',56,32,'Log export from quarterly audit.','verified');
INSERT INTO "digital_artifacts" VALUES(39,'system log','ART-223','2025-07-30 18:23:00',68,29,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(40,'system log','ART-224','2025-08-28 16:56:00',98,29,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(41,'system log','ART-225','2025-07-06 10:06:00',37,16,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(42,'system log','ART-226','2025-09-20 14:28:00',35,16,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(43,'system log','ART-227','2025-08-03 10:59:00',80,20,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(44,'system log','ART-228','2025-08-27 10:09:00',119,33,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(45,'system log','ART-229','2025-07-25 11:51:00',51,28,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(46,'system log','ART-230','2025-08-05 12:37:00',31,29,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(47,'system log','ART-231','2025-05-19 09:23:00',89,27,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(48,'system log','ART-232','2025-08-30 10:24:00',41,16,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(49,'system log','ART-233','2025-02-23 08:57:00',35,30,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(50,'system log','ART-234','2025-02-17 18:57:00',37,31,'Log export from index cleanup.','verified');
INSERT INTO "digital_artifacts" VALUES(51,'system log','ART-235','2025-08-12 10:17:00',55,18,'Log export from quarterly audit.','verified');
INSERT INTO "digital_artifacts" VALUES(52,'system log','ART-236','2025-04-14 11:06:00',50,25,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(53,'system log','ART-237','2025-05-27 17:46:00',51,16,'Log export from quarterly audit.','verified');
INSERT INTO "digital_artifacts" VALUES(54,'system log','ART-238','2025-04-21 13:02:00',53,22,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(55,'system log','ART-239','2025-05-16 10:10:00',104,32,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(56,'system log','ART-240','2025-04-15 11:55:00',102,22,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(57,'system log','ART-241','2025-07-31 14:42:00',104,16,'Log export from quarterly audit.','verified');
INSERT INTO "digital_artifacts" VALUES(58,'system log','ART-242','2025-05-14 16:00:00',44,26,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(59,'system log','ART-243','2025-02-20 17:14:00',67,21,'Log export from backup rotation.','verified');
INSERT INTO "digital_artifacts" VALUES(60,'system log','ART-244','2025-04-02 08:10:00',101,25,'Log export from staff training.','verified');
INSERT INTO "digital_artifacts" VALUES(61,'system log','ART-245','2025-07-15 09:00:00',75,32,'Log export from catalog migration.','verified');
INSERT INTO "digital_artifacts" VALUES(62,'system log','ART-246','2025-06-30 10:27:00',105,20,'Log export from vendor renewal.','verified');
INSERT INTO "digital_artifacts" VALUES(63,'system log','ART-247','2025-07-08 18:04:00',60,23,'Log export from backup rotation.','verified');
CREATE TABLE document_mentions (
  mention_id INTEGER PRIMARY KEY,
  document_id INTEGER NOT NULL REFERENCES documents(document_id),
  entity_type TEXT NOT NULL,
  entity_id INTEGER,
  mention_text TEXT NOT NULL,
  context_note TEXT NOT NULL,
  mention_date DATE
);
INSERT INTO "document_mentions" VALUES(1,1,'company',1,'Holloway Data Cooperative','Victim organization named in the opening incident.','2025-02-14');
INSERT INTO "document_mentions" VALUES(2,2,'person',2,'Mara Venn','Profile author linked to two preserved posts.','2025-03-03');
INSERT INTO "document_mentions" VALUES(3,3,'person',7,'Victor Hale','Named as finance reviewer in routine call summary.','2025-03-11');
INSERT INTO "document_mentions" VALUES(4,4,'term',NULL,'IB','In this memo, IB expands to internal bulletin.','2025-03-18');
INSERT INTO "document_mentions" VALUES(5,5,'company',14,'Greyline Services','Appears in an unrelated invoice and creates a false financial lead.','2025-04-04');
INSERT INTO "document_mentions" VALUES(6,6,'alias',1,'C.V.','Alias candidate; requires independent mapping.','2025-04-23');
INSERT INTO "document_mentions" VALUES(7,6,'person',1,'Corin Adair Voss','Name appears in an identity comparison appendix.','2025-04-23');
INSERT INTO "document_mentions" VALUES(8,7,'person',1,'Corin Adair Voss','Visitor listed for a scheduled read-only review.','2025-05-12');
INSERT INTO "document_mentions" VALUES(9,8,'person',3,'Elias Crow','Witness initially associates him with the meeting.','2025-05-28');
INSERT INTO "document_mentions" VALUES(10,9,'person',3,'Elias Crow','Second statement changes the meeting date.','2025-05-30');
INSERT INTO "document_mentions" VALUES(11,10,'company',4,'Ternion Research','Former employer of Corin Adair Voss.','2025-06-16');
INSERT INTO "document_mentions" VALUES(12,10,'person',1,'Corin Adair Voss','Employment record ends before the later incidents.','2025-06-16');
INSERT INTO "document_mentions" VALUES(13,11,'group',NULL,'NullCourier','String appears in a verified archive index; not yet independently attributed.','2025-07-03');
INSERT INTO "document_mentions" VALUES(14,12,'group',NULL,'NullCourier','A public repost repeats the name, but authorship is unknown.','2025-07-04');
INSERT INTO "document_mentions" VALUES(15,13,'alias',1,'C.V.','Initials occur in the earliest preserved registry copy.','2023-06-13');
INSERT INTO "document_mentions" VALUES(16,14,'person',1,'Corin Adair Voss','Named as the originator in a verified early project record.','2023-06-14');
INSERT INTO "document_mentions" VALUES(17,15,'person',1,'Corin Adair Voss','Listed as project initiator in separate meeting notes.','2023-06-20');
INSERT INTO "document_mentions" VALUES(18,16,'person',4,'Nora Vale','Communications adviser; not an organizer.','2024-08-20');
INSERT INTO "document_mentions" VALUES(19,17,'person',3,'Elias Crow','Self-claimed leadership is not supported by early records.','2025-03-07');
INSERT INTO "document_mentions" VALUES(20,18,'group',NULL,'NullCourier','Historical forum index independently repeats the group name.','2025-07-10');
INSERT INTO "document_mentions" VALUES(21,19,'person',1,'Corin Adair Voss','Early records are consistent with the documented originator.','2025-08-04');
INSERT INTO "document_mentions" VALUES(22,20,'group',NULL,'NullCourier','Final digest links the name across independent archived sources.','2025-09-10');
INSERT INTO "document_mentions" VALUES(23,20,'person',1,'Corin Adair Voss','Final digest identifies the originator using separate records.','2025-09-10');
INSERT INTO "document_mentions" VALUES(24,21,'person',1,'Corin Adair Voss','Founding memorandum identifies the sole originator in the fictional game narrative.','2023-06-13');
INSERT INTO "document_mentions" VALUES(25,21,'alias',1,'C.V.','The founding memorandum uses the initials associated with its originator.','2023-06-13');
INSERT INTO "document_mentions" VALUES(26,22,'person',1,'Corin Adair Voss','Independent custody copy confirms the originator mapping.','2023-06-21');
INSERT INTO "document_mentions" VALUES(27,22,'alias',1,'C.V.','Confirms C.V. is the alias attached to the originator record.','2023-06-21');
INSERT INTO "document_mentions" VALUES(28,17,'person',4,'Nora Vale','Elias Crow and Nora Vale shared a public event, not a founding role.','2025-03-07');
INSERT INTO "document_mentions" VALUES(29,5,'company',8,'Redstone Logistics','Separate vendor relationship; not tied to group identity.','2025-04-04');
INSERT INTO "document_mentions" VALUES(30,4,'company',6,'Lantern Public Relations','Prepared the memo containing the ambiguous abbreviation.','2025-03-18');
INSERT INTO "document_mentions" VALUES(31,2,'group',NULL,'unidentified group','Early public speculation; insufficient to identify a group.','2025-03-02');
INSERT INTO "document_mentions" VALUES(32,13,'company',4,'Ternion Research','Archive of the earliest project record.','2023-06-13');
INSERT INTO "document_mentions" VALUES(33,14,'alias',1,'northstar_17','Alias linked to the same early account by a preserved profile record.','2023-06-14');
INSERT INTO "document_mentions" VALUES(34,23,'group',NULL,'NullCourier','Third independent preserved catalogue reference to the group name.','2025-07-14');
INSERT INTO "document_mentions" VALUES(35,21,'alias',1,'Kestrel','Alias appears on the same early profile family; medium confidence.','2023-07-01');
INSERT INTO "document_mentions" VALUES(36,22,'person',14,'Juno Park','Custodian who independently confirms document provenance.','2023-06-21');
INSERT INTO "document_mentions" VALUES(37,24,'company',28,'Ember Works','Requesting company.','2025-02-14');
INSERT INTO "document_mentions" VALUES(38,25,'company',22,'Cobalt Works','Requesting company.','2025-03-25');
INSERT INTO "document_mentions" VALUES(39,26,'company',22,'Cobalt Works','Requesting company.','2025-05-12');
INSERT INTO "document_mentions" VALUES(40,27,'company',19,'Beacon Works','Requesting company.','2025-07-18');
INSERT INTO "document_mentions" VALUES(41,28,'company',23,'Cobalt Partners','Requesting company.','2025-03-15');
INSERT INTO "document_mentions" VALUES(42,29,'company',17,'Alder Partners','Requesting company.','2025-05-17');
INSERT INTO "document_mentions" VALUES(43,30,'company',16,'Alder Works','Requesting company.','2025-09-20');
INSERT INTO "document_mentions" VALUES(44,31,'company',21,'Beacon Systems','Requesting company.','2025-03-16');
INSERT INTO "document_mentions" VALUES(45,32,'company',16,'Alder Works','Requesting company.','2025-03-24');
INSERT INTO "document_mentions" VALUES(46,33,'company',30,'Ember Systems','Requesting company.','2025-06-27');
INSERT INTO "document_mentions" VALUES(47,34,'company',26,'Drift Partners','Requesting company.','2025-09-29');
INSERT INTO "document_mentions" VALUES(48,35,'company',20,'Beacon Partners','Requesting company.','2025-03-10');
INSERT INTO "document_mentions" VALUES(49,36,'company',20,'Beacon Partners','Requesting company.','2025-09-09');
INSERT INTO "document_mentions" VALUES(50,37,'company',18,'Alder Systems','Requesting company.','2025-02-22');
INSERT INTO "document_mentions" VALUES(51,38,'company',26,'Drift Partners','Requesting company.','2025-03-02');
INSERT INTO "document_mentions" VALUES(52,39,'company',26,'Drift Partners','Requesting company.','2025-09-13');
INSERT INTO "document_mentions" VALUES(53,40,'company',25,'Drift Works','Requesting company.','2025-04-01');
INSERT INTO "document_mentions" VALUES(54,41,'company',23,'Cobalt Partners','Requesting company.','2025-07-06');
INSERT INTO "document_mentions" VALUES(55,42,'company',19,'Beacon Works','Requesting company.','2025-07-27');
INSERT INTO "document_mentions" VALUES(56,43,'company',28,'Ember Works','Requesting company.','2025-07-23');
INSERT INTO "document_mentions" VALUES(57,44,'company',30,'Ember Systems','Requesting company.','2025-03-19');
INSERT INTO "document_mentions" VALUES(58,45,'company',26,'Drift Partners','Requesting company.','2025-10-05');
INSERT INTO "document_mentions" VALUES(59,46,'company',32,'Fjord Partners','Requesting company.','2025-04-27');
INSERT INTO "document_mentions" VALUES(60,47,'company',29,'Ember Partners','Requesting company.','2025-07-30');
INSERT INTO "document_mentions" VALUES(61,48,'company',29,'Ember Partners','Requesting company.','2025-08-28');
INSERT INTO "document_mentions" VALUES(62,49,'company',16,'Alder Works','Requesting company.','2025-07-06');
INSERT INTO "document_mentions" VALUES(63,50,'company',16,'Alder Works','Requesting company.','2025-09-20');
INSERT INTO "document_mentions" VALUES(64,51,'company',20,'Beacon Partners','Requesting company.','2025-08-03');
INSERT INTO "document_mentions" VALUES(65,52,'company',33,'Fjord Systems','Requesting company.','2025-08-27');
INSERT INTO "document_mentions" VALUES(66,53,'company',28,'Ember Works','Requesting company.','2025-07-25');
INSERT INTO "document_mentions" VALUES(67,54,'company',29,'Ember Partners','Requesting company.','2025-08-05');
INSERT INTO "document_mentions" VALUES(68,55,'company',27,'Drift Systems','Requesting company.','2025-05-19');
INSERT INTO "document_mentions" VALUES(69,56,'company',16,'Alder Works','Requesting company.','2025-08-30');
INSERT INTO "document_mentions" VALUES(70,57,'company',30,'Ember Systems','Requesting company.','2025-02-23');
INSERT INTO "document_mentions" VALUES(71,58,'company',31,'Fjord Works','Requesting company.','2025-02-17');
INSERT INTO "document_mentions" VALUES(72,59,'company',18,'Alder Systems','Requesting company.','2025-08-12');
INSERT INTO "document_mentions" VALUES(73,60,'company',25,'Drift Works','Requesting company.','2025-04-14');
INSERT INTO "document_mentions" VALUES(74,61,'company',16,'Alder Works','Requesting company.','2025-05-27');
INSERT INTO "document_mentions" VALUES(75,62,'company',22,'Cobalt Works','Requesting company.','2025-04-21');
INSERT INTO "document_mentions" VALUES(76,63,'company',32,'Fjord Partners','Requesting company.','2025-05-16');
INSERT INTO "document_mentions" VALUES(77,64,'company',22,'Cobalt Works','Requesting company.','2025-04-15');
INSERT INTO "document_mentions" VALUES(78,65,'company',16,'Alder Works','Requesting company.','2025-07-31');
INSERT INTO "document_mentions" VALUES(79,66,'company',26,'Drift Partners','Requesting company.','2025-05-14');
INSERT INTO "document_mentions" VALUES(80,67,'company',21,'Beacon Systems','Requesting company.','2025-02-20');
INSERT INTO "document_mentions" VALUES(81,68,'company',25,'Drift Works','Requesting company.','2025-04-02');
INSERT INTO "document_mentions" VALUES(82,69,'company',32,'Fjord Partners','Requesting company.','2025-07-15');
INSERT INTO "document_mentions" VALUES(83,70,'company',20,'Beacon Partners','Requesting company.','2025-06-30');
INSERT INTO "document_mentions" VALUES(84,71,'company',23,'Cobalt Partners','Requesting company.','2025-07-08');
CREATE TABLE documents (
  document_id INTEGER PRIMARY KEY,
  doc_ref TEXT NOT NULL UNIQUE,
  document_type TEXT NOT NULL,
  title TEXT NOT NULL,
  created_at DATETIME NOT NULL,
  source_company_id INTEGER REFERENCES companies(company_id),
  summary TEXT NOT NULL,
  authenticity_status TEXT NOT NULL CHECK (authenticity_status IN ('verified','probable','unverified','disputed'))
);
INSERT INTO "documents" VALUES(1,'DOC-001','incident report','Holloway archive incident report','2025-02-14 15:00:00',1,'Initial report of archive interruption; cause unconfirmed.','verified');
INSERT INTO "documents" VALUES(2,'DOC-002','social media capture','Public post comparison sheet','2025-03-03 10:00:00',9,'Captures matching phrases and post timestamps.','verified');
INSERT INTO "documents" VALUES(3,'DOC-003','call summary','Call metadata review','2025-03-11 09:00:00',11,'Shows that key calls concerned routine billing and scheduling.','verified');
INSERT INTO "documents" VALUES(4,'DOC-004','internal memo','Paper Lantern memo','2025-03-18 10:00:00',6,'Uses IB as shorthand for internal bulletin in one context.','verified');
INSERT INTO "documents" VALUES(5,'DOC-005','invoice bundle','Mirror invoice bundle','2025-04-04 14:00:00',5,'Contains invoice references that initially appear linked.','verified');
INSERT INTO "documents" VALUES(6,'DOC-006','identity report','Alias comparison notes','2025-04-23 14:00:00',12,'Maps several public identities to people with differing confidence.','verified');
INSERT INTO "documents" VALUES(7,'DOC-007','archive log','Archive custody sheet','2025-05-12 17:00:00',10,'Records a scheduled read-only archive review.','verified');
INSERT INTO "documents" VALUES(8,'DOC-008','witness statement','Witness statement A','2025-05-28 17:00:00',9,'Places a meeting on May 17; later contradicted.','probable');
INSERT INTO "documents" VALUES(9,'DOC-009','witness statement','Witness statement B','2025-05-30 11:00:00',9,'Places the meeting on May 19; created after the event.','probable');
INSERT INTO "documents" VALUES(10,'DOC-010','company registry','Company relationship extract','2025-06-16 16:00:00',3,'Lists vendor and former employment relationships.','verified');
INSERT INTO "documents" VALUES(11,'DOC-011','archive index','Handwritten archive index','2025-07-03 12:00:00',10,'A verified archive copy includes the string NullCourier.','verified');
INSERT INTO "documents" VALUES(12,'DOC-012','repost capture','Public repost capture','2025-07-04 12:00:00',9,'An unaffiliated account repeats a group name; not proof of authorship.','verified');
INSERT INTO "documents" VALUES(13,'DOC-013','registry note','Early registry copy','2023-06-13 09:00:00',4,'Original registry metadata includes initials C.V. and a custody date.','verified');
INSERT INTO "documents" VALUES(14,'DOC-014','originator record','Project originator record','2023-06-14 09:00:00',4,'Names Corin Adair Voss as originator of the initial research circle.','verified');
INSERT INTO "documents" VALUES(15,'DOC-015','meeting record','Ternion project meeting notes','2023-06-20 10:00:00',4,'Lists Corin Adair Voss as project initiator; separate custody chain.','verified');
INSERT INTO "documents" VALUES(16,'DOC-016','public relations contract','Lantern communications contract','2024-08-20 10:00:00',6,'Shows Nora Vale was a communications adviser, not an organizer.','verified');
INSERT INTO "documents" VALUES(17,'DOC-017','consultancy statement','Elias Crow public statement','2025-03-07 12:00:00',12,'Contains an unsupported claim of leadership.','verified');
INSERT INTO "documents" VALUES(18,'DOC-018','archived forum capture','Archived forum index','2025-07-10 10:00:00',10,'A verified historical index references the group name NullCourier.','verified');
INSERT INTO "documents" VALUES(19,'DOC-019','finance reconciliation','Independent finance reconciliation','2025-08-04 16:00:00',13,'Confirms early payments were for routine records administration.','verified');
INSERT INTO "documents" VALUES(20,'DOC-020','final evidence digest','Final evidence digest','2025-09-10 12:00:00',10,'Cross-references the group-name and originator evidence.','verified');
INSERT INTO "documents" VALUES(21,'DOC-021','founding memorandum','Founding memorandum extract','2023-06-13 08:00:00',4,'In the fictional game narrative, names Corin Adair Voss as the sole originator of an early research circle.','verified');
INSERT INTO "documents" VALUES(22,'DOC-022','archive custody confirmation','Independent custody confirmation','2023-06-21 08:00:00',10,'Independently confirms the originator record and the C.V. alias mapping.','verified');
INSERT INTO "documents" VALUES(23,'DOC-023','archived catalogue entry','Cross-case archive catalogue','2025-07-14 10:00:00',10,'A separately preserved catalogue entry contains a group label, without naming an individual.','verified');
INSERT INTO "documents" VALUES(24,'DOC-200','work order','Work order: vendor renewal','2025-02-14 10:08:00',28,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(25,'DOC-201','work order','Work order: vendor renewal','2025-03-25 17:44:00',22,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(26,'DOC-202','work order','Work order: index cleanup','2025-05-12 14:19:00',22,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(27,'DOC-203','work order','Work order: vendor renewal','2025-07-18 18:08:00',19,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(28,'DOC-204','work order','Work order: index cleanup','2025-03-15 15:13:00',23,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(29,'DOC-205','work order','Work order: staff training','2025-05-17 14:23:00',17,'Approval for staff training.','unverified');
INSERT INTO "documents" VALUES(30,'DOC-206','work order','Work order: index cleanup','2025-09-20 15:14:00',16,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(31,'DOC-207','work order','Work order: vendor renewal','2025-03-16 18:50:00',21,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(32,'DOC-208','work order','Work order: staff training','2025-03-24 14:12:00',16,'Approval for staff training.','unverified');
INSERT INTO "documents" VALUES(33,'DOC-209','work order','Work order: index cleanup','2025-06-27 12:45:00',30,'Approval for index cleanup.','verified');
INSERT INTO "documents" VALUES(34,'DOC-210','work order','Work order: index cleanup','2025-09-29 16:44:00',26,'Approval for index cleanup.','verified');
INSERT INTO "documents" VALUES(35,'DOC-211','work order','Work order: backup rotation','2025-03-10 17:48:00',20,'Approval for backup rotation.','verified');
INSERT INTO "documents" VALUES(36,'DOC-212','work order','Work order: catalog migration','2025-09-09 13:58:00',20,'Approval for catalog migration.','verified');
INSERT INTO "documents" VALUES(37,'DOC-213','work order','Work order: index cleanup','2025-02-22 09:31:00',18,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(38,'DOC-214','work order','Work order: catalog migration','2025-03-02 12:16:00',26,'Approval for catalog migration.','verified');
INSERT INTO "documents" VALUES(39,'DOC-215','work order','Work order: index cleanup','2025-09-13 11:17:00',26,'Approval for index cleanup.','verified');
INSERT INTO "documents" VALUES(40,'DOC-216','work order','Work order: backup rotation','2025-04-01 14:54:00',25,'Approval for backup rotation.','verified');
INSERT INTO "documents" VALUES(41,'DOC-217','work order','Work order: quarterly audit','2025-07-06 14:45:00',23,'Approval for quarterly audit.','unverified');
INSERT INTO "documents" VALUES(42,'DOC-218','work order','Work order: vendor renewal','2025-07-27 16:13:00',19,'Approval for vendor renewal.','unverified');
INSERT INTO "documents" VALUES(43,'DOC-219','work order','Work order: vendor renewal','2025-07-23 12:47:00',28,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(44,'DOC-220','work order','Work order: vendor renewal','2025-03-19 18:11:00',30,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(45,'DOC-221','work order','Work order: catalog migration','2025-10-05 09:37:00',26,'Approval for catalog migration.','verified');
INSERT INTO "documents" VALUES(46,'DOC-222','work order','Work order: quarterly audit','2025-04-27 16:03:00',32,'Approval for quarterly audit.','verified');
INSERT INTO "documents" VALUES(47,'DOC-223','work order','Work order: vendor renewal','2025-07-30 13:51:00',29,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(48,'DOC-224','work order','Work order: backup rotation','2025-08-28 12:55:00',29,'Approval for backup rotation.','unverified');
INSERT INTO "documents" VALUES(49,'DOC-225','work order','Work order: catalog migration','2025-07-06 17:09:00',16,'Approval for catalog migration.','unverified');
INSERT INTO "documents" VALUES(50,'DOC-226','work order','Work order: index cleanup','2025-09-20 13:01:00',16,'Approval for index cleanup.','verified');
INSERT INTO "documents" VALUES(51,'DOC-227','work order','Work order: index cleanup','2025-08-03 08:00:00',20,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(52,'DOC-228','work order','Work order: backup rotation','2025-08-27 17:05:00',33,'Approval for backup rotation.','verified');
INSERT INTO "documents" VALUES(53,'DOC-229','work order','Work order: vendor renewal','2025-07-25 17:46:00',28,'Approval for vendor renewal.','verified');
INSERT INTO "documents" VALUES(54,'DOC-230','work order','Work order: backup rotation','2025-08-05 16:05:00',29,'Approval for backup rotation.','unverified');
INSERT INTO "documents" VALUES(55,'DOC-231','work order','Work order: staff training','2025-05-19 11:05:00',27,'Approval for staff training.','verified');
INSERT INTO "documents" VALUES(56,'DOC-232','work order','Work order: staff training','2025-08-30 11:16:00',16,'Approval for staff training.','verified');
INSERT INTO "documents" VALUES(57,'DOC-233','work order','Work order: index cleanup','2025-02-23 09:58:00',30,'Approval for index cleanup.','unverified');
INSERT INTO "documents" VALUES(58,'DOC-234','work order','Work order: index cleanup','2025-02-17 18:06:00',31,'Approval for index cleanup.','verified');
INSERT INTO "documents" VALUES(59,'DOC-235','work order','Work order: quarterly audit','2025-08-12 11:30:00',18,'Approval for quarterly audit.','verified');
INSERT INTO "documents" VALUES(60,'DOC-236','work order','Work order: staff training','2025-04-14 08:40:00',25,'Approval for staff training.','unverified');
INSERT INTO "documents" VALUES(61,'DOC-237','work order','Work order: quarterly audit','2025-05-27 14:13:00',16,'Approval for quarterly audit.','verified');
INSERT INTO "documents" VALUES(62,'DOC-238','work order','Work order: staff training','2025-04-21 13:21:00',22,'Approval for staff training.','verified');
INSERT INTO "documents" VALUES(63,'DOC-239','work order','Work order: backup rotation','2025-05-16 08:18:00',32,'Approval for backup rotation.','verified');
INSERT INTO "documents" VALUES(64,'DOC-240','work order','Work order: catalog migration','2025-04-15 12:07:00',22,'Approval for catalog migration.','verified');
INSERT INTO "documents" VALUES(65,'DOC-241','work order','Work order: quarterly audit','2025-07-31 14:53:00',16,'Approval for quarterly audit.','unverified');
INSERT INTO "documents" VALUES(66,'DOC-242','work order','Work order: catalog migration','2025-05-14 08:02:00',26,'Approval for catalog migration.','unverified');
INSERT INTO "documents" VALUES(67,'DOC-243','work order','Work order: backup rotation','2025-02-20 10:56:00',21,'Approval for backup rotation.','verified');
INSERT INTO "documents" VALUES(68,'DOC-244','work order','Work order: staff training','2025-04-02 17:25:00',25,'Approval for staff training.','verified');
INSERT INTO "documents" VALUES(69,'DOC-245','work order','Work order: catalog migration','2025-07-15 13:08:00',32,'Approval for catalog migration.','unverified');
INSERT INTO "documents" VALUES(70,'DOC-246','work order','Work order: vendor renewal','2025-06-30 14:33:00',20,'Approval for vendor renewal.','unverified');
INSERT INTO "documents" VALUES(71,'DOC-247','work order','Work order: backup rotation','2025-07-08 12:34:00',23,'Approval for backup rotation.','unverified');
CREATE TABLE emails (
  email_id INTEGER PRIMARY KEY,
  sender_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  recipient_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  sent_at DATETIME NOT NULL,
  subject TEXT NOT NULL,
  summary TEXT NOT NULL,
  attachment_doc_id INTEGER REFERENCES documents(document_id)
);
INSERT INTO "emails" VALUES(1,6,2,'2025-03-03 11:00:00','Post timestamps','Please retain the original timestamp and platform for each capture.',2);
INSERT INTO "emails" VALUES(2,7,16,'2025-04-06 08:00:00','Invoice reconciliation','The matching invoice suffixes do not indicate the same payment.',5);
INSERT INTO "emails" VALUES(3,14,5,'2025-05-12 18:00:00','Archive appointment','Your access is scheduled as read-only for the review window.',7);
INSERT INTO "emails" VALUES(4,17,22,'2025-05-29 08:00:00','Meeting date correction','Please compare the calendar entry with the signed statement.',8);
INSERT INTO "emails" VALUES(5,21,6,'2025-07-03 13:00:00','Archive index verification','The index copy is held in the original records collection.',11);
INSERT INTO "emails" VALUES(6,14,16,'2025-08-03 08:00:00','Historical custody','The registry copy predates the later public claims.',13);
INSERT INTO "emails" VALUES(7,16,30,'2025-08-04 17:00:00','Independent financial check','The historic entry was a records deposit, not proof of payment for an operation.',19);
INSERT INTO "emails" VALUES(8,14,30,'2025-09-10 08:00:00','Final archive check','The two founding records have separate custody histories.',22);
INSERT INTO "emails" VALUES(9,77,113,'2025-02-14 17:39:00','Vendor Renewal','Schedule and checklist for vendor renewal.',24);
INSERT INTO "emails" VALUES(10,39,44,'2025-03-25 18:44:00','Vendor Renewal','Schedule and checklist for vendor renewal.',25);
INSERT INTO "emails" VALUES(11,46,50,'2025-05-12 16:28:00','Index Cleanup','Schedule and checklist for index cleanup.',26);
INSERT INTO "emails" VALUES(12,89,53,'2025-07-18 19:08:00','Vendor Renewal','Schedule and checklist for vendor renewal.',27);
INSERT INTO "emails" VALUES(13,93,67,'2025-03-15 16:13:00','Index Cleanup','Schedule and checklist for index cleanup.',28);
INSERT INTO "emails" VALUES(14,52,64,'2025-05-17 15:23:00','Staff Training','Schedule and checklist for staff training.',29);
INSERT INTO "emails" VALUES(15,105,115,'2025-09-20 16:14:00','Index Cleanup','Schedule and checklist for index cleanup.',30);
INSERT INTO "emails" VALUES(16,57,77,'2025-03-16 19:50:00','Vendor Renewal','Schedule and checklist for vendor renewal.',31);
INSERT INTO "emails" VALUES(17,31,36,'2025-03-24 17:11:00','Staff Training','Schedule and checklist for staff training.',32);
INSERT INTO "emails" VALUES(18,31,79,'2025-06-27 16:16:00','Index Cleanup','Schedule and checklist for index cleanup.',33);
INSERT INTO "emails" VALUES(19,61,56,'2025-09-29 17:44:00','Index Cleanup','Schedule and checklist for index cleanup.',34);
INSERT INTO "emails" VALUES(20,44,110,'2025-03-10 18:48:00','Backup Rotation','Schedule and checklist for backup rotation.',35);
INSERT INTO "emails" VALUES(21,111,67,'2025-09-09 14:58:00','Catalog Migration','Schedule and checklist for catalog migration.',36);
INSERT INTO "emails" VALUES(22,99,103,'2025-02-22 17:10:00','Index Cleanup','Schedule and checklist for index cleanup.',37);
INSERT INTO "emails" VALUES(23,93,120,'2025-03-02 15:08:00','Catalog Migration','Schedule and checklist for catalog migration.',38);
INSERT INTO "emails" VALUES(24,88,115,'2025-09-13 16:22:00','Index Cleanup','Schedule and checklist for index cleanup.',39);
INSERT INTO "emails" VALUES(25,80,50,'2025-04-01 15:54:00','Backup Rotation','Schedule and checklist for backup rotation.',40);
INSERT INTO "emails" VALUES(26,106,113,'2025-07-06 15:01:00','Quarterly Audit','Schedule and checklist for quarterly audit.',41);
INSERT INTO "emails" VALUES(27,72,32,'2025-07-27 17:13:00','Vendor Renewal','Schedule and checklist for vendor renewal.',42);
INSERT INTO "emails" VALUES(28,38,63,'2025-07-23 13:47:00','Vendor Renewal','Schedule and checklist for vendor renewal.',43);
INSERT INTO "emails" VALUES(29,76,116,'2025-03-19 19:11:00','Vendor Renewal','Schedule and checklist for vendor renewal.',44);
INSERT INTO "emails" VALUES(30,69,80,'2025-10-05 14:50:00','Catalog Migration','Schedule and checklist for catalog migration.',45);
INSERT INTO "emails" VALUES(31,56,94,'2025-04-27 17:03:00','Quarterly Audit','Schedule and checklist for quarterly audit.',46);
INSERT INTO "emails" VALUES(32,68,90,'2025-07-30 14:51:00','Vendor Renewal','Schedule and checklist for vendor renewal.',47);
INSERT INTO "emails" VALUES(33,98,101,'2025-08-28 13:55:00','Backup Rotation','Schedule and checklist for backup rotation.',48);
INSERT INTO "emails" VALUES(34,37,82,'2025-07-06 18:09:00','Catalog Migration','Schedule and checklist for catalog migration.',49);
INSERT INTO "emails" VALUES(35,35,84,'2025-09-20 17:33:00','Index Cleanup','Schedule and checklist for index cleanup.',50);
INSERT INTO "emails" VALUES(36,80,107,'2025-08-03 15:01:00','Index Cleanup','Schedule and checklist for index cleanup.',51);
INSERT INTO "emails" VALUES(37,119,49,'2025-08-27 18:05:00','Backup Rotation','Schedule and checklist for backup rotation.',52);
INSERT INTO "emails" VALUES(38,51,111,'2025-07-25 18:46:00','Vendor Renewal','Schedule and checklist for vendor renewal.',53);
INSERT INTO "emails" VALUES(39,31,72,'2025-08-05 17:03:00','Backup Rotation','Schedule and checklist for backup rotation.',54);
INSERT INTO "emails" VALUES(40,89,100,'2025-05-19 16:54:00','Staff Training','Schedule and checklist for staff training.',55);
INSERT INTO "emails" VALUES(41,41,50,'2025-08-30 17:08:00','Staff Training','Schedule and checklist for staff training.',56);
INSERT INTO "emails" VALUES(42,35,102,'2025-02-23 11:46:00','Index Cleanup','Schedule and checklist for index cleanup.',57);
INSERT INTO "emails" VALUES(43,37,64,'2025-02-17 19:06:00','Index Cleanup','Schedule and checklist for index cleanup.',58);
INSERT INTO "emails" VALUES(44,55,35,'2025-08-12 12:30:00','Quarterly Audit','Schedule and checklist for quarterly audit.',59);
INSERT INTO "emails" VALUES(45,50,34,'2025-04-14 12:48:00','Staff Training','Schedule and checklist for staff training.',60);
INSERT INTO "emails" VALUES(46,51,38,'2025-05-27 15:13:00','Quarterly Audit','Schedule and checklist for quarterly audit.',61);
INSERT INTO "emails" VALUES(47,53,57,'2025-04-21 15:08:00','Staff Training','Schedule and checklist for staff training.',62);
INSERT INTO "emails" VALUES(48,104,107,'2025-05-16 16:08:00','Backup Rotation','Schedule and checklist for backup rotation.',63);
INSERT INTO "emails" VALUES(49,102,34,'2025-04-15 13:07:00','Catalog Migration','Schedule and checklist for catalog migration.',64);
INSERT INTO "emails" VALUES(50,104,90,'2025-07-31 15:53:00','Quarterly Audit','Schedule and checklist for quarterly audit.',65);
INSERT INTO "emails" VALUES(51,44,98,'2025-05-14 16:51:00','Catalog Migration','Schedule and checklist for catalog migration.',66);
INSERT INTO "emails" VALUES(52,67,45,'2025-02-20 11:56:00','Backup Rotation','Schedule and checklist for backup rotation.',67);
INSERT INTO "emails" VALUES(53,101,77,'2025-04-02 18:25:00','Staff Training','Schedule and checklist for staff training.',68);
INSERT INTO "emails" VALUES(54,75,87,'2025-07-15 16:06:00','Catalog Migration','Schedule and checklist for catalog migration.',69);
INSERT INTO "emails" VALUES(55,105,46,'2025-06-30 15:24:00','Vendor Renewal','Schedule and checklist for vendor renewal.',70);
INSERT INTO "emails" VALUES(56,60,42,'2025-07-08 14:29:00','Backup Rotation','Schedule and checklist for backup rotation.',71);
CREATE TABLE employees (
  employee_id INTEGER PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES companies(company_id),
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  role_title TEXT NOT NULL,
  start_date DATE,
  end_date DATE,
  employment_status TEXT NOT NULL
);
INSERT INTO "employees" VALUES(1,4,1,'Records Consultant','2023-05-01','2023-12-15','former');
INSERT INTO "employees" VALUES(2,2,5,'Archive Contractor','2024-01-03','2024-12-01','former');
INSERT INTO "employees" VALUES(3,3,9,'Project Coordinator','2024-07-01','2025-05-01','former');
INSERT INTO "employees" VALUES(4,6,4,'Communications Adviser','2024-08-19','2025-06-01','former');
INSERT INTO "employees" VALUES(5,5,7,'Finance Administrator','2024-05-14',NULL,'active');
INSERT INTO "employees" VALUES(6,1,8,'Customer Liaison','2024-06-20',NULL,'active');
INSERT INTO "employees" VALUES(7,10,14,'Archive Custodian','2024-05-09',NULL,'active');
INSERT INTO "employees" VALUES(8,9,6,'Reporter','2024-03-10',NULL,'active');
INSERT INTO "employees" VALUES(9,12,10,'Independent Analyst','2024-09-01',NULL,'active');
INSERT INTO "employees" VALUES(10,13,16,'Audit Reviewer','2024-07-22',NULL,'active');
INSERT INTO "employees" VALUES(11,8,20,'Vendor Liaison','2024-10-17','2025-02-01','former');
INSERT INTO "employees" VALUES(12,11,21,'Records Officer','2024-11-02',NULL,'active');
INSERT INTO "employees" VALUES(13,14,3,'External Consultant','2024-11-10','2025-02-10','former');
INSERT INTO "employees" VALUES(14,15,19,'Public Relations Contractor','2024-10-01',NULL,'active');
INSERT INTO "employees" VALUES(15,3,11,'Data Clerk','2024-01-10','2025-01-01','former');
INSERT INTO "employees" VALUES(16,16,31,'Archivist','2025-01-18',NULL,'active');
INSERT INTO "employees" VALUES(17,17,32,'Coordinator','2025-02-14',NULL,'active');
INSERT INTO "employees" VALUES(18,18,33,'Analyst','2025-01-18',NULL,'active');
INSERT INTO "employees" VALUES(19,19,34,'Archivist','2025-01-05',NULL,'active');
INSERT INTO "employees" VALUES(20,20,35,'Engineer','2025-02-09',NULL,'active');
INSERT INTO "employees" VALUES(21,21,36,'Analyst','2025-01-12',NULL,'active');
INSERT INTO "employees" VALUES(22,22,37,'Coordinator','2025-02-02',NULL,'active');
INSERT INTO "employees" VALUES(23,23,38,'Analyst','2025-01-02',NULL,'active');
INSERT INTO "employees" VALUES(24,24,39,'Coordinator','2025-02-12',NULL,'active');
INSERT INTO "employees" VALUES(25,25,40,'Archivist','2025-01-22',NULL,'active');
INSERT INTO "employees" VALUES(26,26,41,'Archivist','2025-01-01',NULL,'active');
INSERT INTO "employees" VALUES(27,27,42,'Coordinator','2025-02-25',NULL,'active');
INSERT INTO "employees" VALUES(28,28,43,'Archivist','2025-01-11',NULL,'active');
INSERT INTO "employees" VALUES(29,29,44,'Engineer','2025-01-16',NULL,'active');
INSERT INTO "employees" VALUES(30,30,45,'Coordinator','2025-01-06',NULL,'active');
INSERT INTO "employees" VALUES(31,31,46,'Engineer','2025-02-22',NULL,'active');
INSERT INTO "employees" VALUES(32,32,47,'Engineer','2025-01-20',NULL,'active');
INSERT INTO "employees" VALUES(33,33,48,'Engineer','2025-02-16',NULL,'active');
INSERT INTO "employees" VALUES(34,16,49,'Analyst','2025-02-22',NULL,'active');
INSERT INTO "employees" VALUES(35,17,50,'Analyst','2025-02-22',NULL,'active');
INSERT INTO "employees" VALUES(36,18,51,'Analyst','2025-01-25',NULL,'active');
INSERT INTO "employees" VALUES(37,19,52,'Archivist','2025-02-01',NULL,'active');
INSERT INTO "employees" VALUES(38,20,53,'Analyst','2025-02-12',NULL,'active');
INSERT INTO "employees" VALUES(39,21,54,'Archivist','2025-01-15',NULL,'active');
INSERT INTO "employees" VALUES(40,22,55,'Analyst','2025-02-09',NULL,'active');
INSERT INTO "employees" VALUES(41,23,56,'Engineer','2025-02-09',NULL,'active');
INSERT INTO "employees" VALUES(42,24,57,'Analyst','2025-02-14',NULL,'active');
INSERT INTO "employees" VALUES(43,25,58,'Coordinator','2025-01-30',NULL,'active');
INSERT INTO "employees" VALUES(44,26,59,'Analyst','2025-03-01',NULL,'active');
INSERT INTO "employees" VALUES(45,27,60,'Engineer','2025-01-25',NULL,'active');
INSERT INTO "employees" VALUES(46,28,61,'Engineer','2025-03-02',NULL,'active');
INSERT INTO "employees" VALUES(47,29,62,'Archivist','2025-02-01',NULL,'active');
INSERT INTO "employees" VALUES(48,30,63,'Coordinator','2025-01-26',NULL,'active');
INSERT INTO "employees" VALUES(49,31,64,'Analyst','2025-02-23',NULL,'active');
INSERT INTO "employees" VALUES(50,32,65,'Archivist','2025-02-15',NULL,'active');
INSERT INTO "employees" VALUES(51,33,66,'Coordinator','2025-02-25',NULL,'active');
INSERT INTO "employees" VALUES(52,16,67,'Analyst','2025-01-04',NULL,'active');
INSERT INTO "employees" VALUES(53,17,68,'Engineer','2025-01-13',NULL,'active');
INSERT INTO "employees" VALUES(54,18,69,'Archivist','2025-02-16',NULL,'active');
INSERT INTO "employees" VALUES(55,19,70,'Engineer','2025-02-01',NULL,'active');
INSERT INTO "employees" VALUES(56,20,71,'Engineer','2025-01-20',NULL,'active');
INSERT INTO "employees" VALUES(57,21,72,'Coordinator','2025-02-05',NULL,'active');
INSERT INTO "employees" VALUES(58,22,73,'Coordinator','2025-02-05',NULL,'active');
INSERT INTO "employees" VALUES(59,23,74,'Archivist','2025-01-16',NULL,'active');
INSERT INTO "employees" VALUES(60,24,75,'Engineer','2025-01-17',NULL,'active');
INSERT INTO "employees" VALUES(61,25,76,'Archivist','2025-01-25',NULL,'active');
INSERT INTO "employees" VALUES(62,26,77,'Archivist','2025-02-13',NULL,'active');
INSERT INTO "employees" VALUES(63,27,78,'Coordinator','2025-01-28',NULL,'active');
INSERT INTO "employees" VALUES(64,28,79,'Coordinator','2025-02-07',NULL,'active');
INSERT INTO "employees" VALUES(65,29,80,'Archivist','2025-02-20',NULL,'active');
INSERT INTO "employees" VALUES(66,30,81,'Coordinator','2025-01-06',NULL,'active');
INSERT INTO "employees" VALUES(67,31,82,'Engineer','2025-01-09',NULL,'active');
INSERT INTO "employees" VALUES(68,32,83,'Analyst','2025-01-20',NULL,'active');
INSERT INTO "employees" VALUES(69,33,84,'Engineer','2025-01-30',NULL,'active');
INSERT INTO "employees" VALUES(70,16,85,'Archivist','2025-01-02',NULL,'active');
INSERT INTO "employees" VALUES(71,17,86,'Coordinator','2025-01-06',NULL,'active');
INSERT INTO "employees" VALUES(72,18,87,'Analyst','2025-02-14',NULL,'active');
INSERT INTO "employees" VALUES(73,19,88,'Analyst','2025-02-21',NULL,'active');
INSERT INTO "employees" VALUES(74,20,89,'Archivist','2025-01-15',NULL,'active');
INSERT INTO "employees" VALUES(75,21,90,'Coordinator','2025-02-09',NULL,'active');
INSERT INTO "employees" VALUES(76,22,91,'Archivist','2025-03-01',NULL,'active');
INSERT INTO "employees" VALUES(77,23,92,'Analyst','2025-02-15',NULL,'active');
INSERT INTO "employees" VALUES(78,24,93,'Analyst','2025-01-06',NULL,'active');
INSERT INTO "employees" VALUES(79,25,94,'Coordinator','2025-01-03',NULL,'active');
INSERT INTO "employees" VALUES(80,26,95,'Archivist','2025-01-07',NULL,'active');
INSERT INTO "employees" VALUES(81,27,96,'Analyst','2025-02-05',NULL,'active');
INSERT INTO "employees" VALUES(82,28,97,'Analyst','2025-02-15',NULL,'active');
INSERT INTO "employees" VALUES(83,29,98,'Engineer','2025-02-17',NULL,'active');
INSERT INTO "employees" VALUES(84,30,99,'Coordinator','2025-01-03',NULL,'active');
INSERT INTO "employees" VALUES(85,31,100,'Engineer','2025-01-24',NULL,'active');
INSERT INTO "employees" VALUES(86,32,101,'Engineer','2025-03-01',NULL,'active');
INSERT INTO "employees" VALUES(87,33,102,'Analyst','2025-01-02',NULL,'active');
INSERT INTO "employees" VALUES(88,16,103,'Engineer','2025-02-28',NULL,'active');
INSERT INTO "employees" VALUES(89,17,104,'Engineer','2025-02-22',NULL,'active');
INSERT INTO "employees" VALUES(90,18,105,'Analyst','2025-02-02',NULL,'active');
INSERT INTO "employees" VALUES(91,19,106,'Analyst','2025-01-31',NULL,'active');
INSERT INTO "employees" VALUES(92,20,107,'Analyst','2025-01-14',NULL,'active');
INSERT INTO "employees" VALUES(93,21,108,'Archivist','2025-01-27',NULL,'active');
INSERT INTO "employees" VALUES(94,22,109,'Analyst','2025-02-19',NULL,'active');
INSERT INTO "employees" VALUES(95,23,110,'Engineer','2025-01-13',NULL,'active');
INSERT INTO "employees" VALUES(96,24,111,'Archivist','2025-01-21',NULL,'active');
INSERT INTO "employees" VALUES(97,25,112,'Analyst','2025-02-11',NULL,'active');
INSERT INTO "employees" VALUES(98,26,113,'Coordinator','2025-02-28',NULL,'active');
INSERT INTO "employees" VALUES(99,27,114,'Archivist','2025-03-01',NULL,'active');
INSERT INTO "employees" VALUES(100,28,115,'Analyst','2025-01-07',NULL,'active');
INSERT INTO "employees" VALUES(101,29,116,'Archivist','2025-01-17',NULL,'active');
INSERT INTO "employees" VALUES(102,30,117,'Engineer','2025-01-12',NULL,'active');
INSERT INTO "employees" VALUES(103,31,118,'Analyst','2025-01-27',NULL,'active');
INSERT INTO "employees" VALUES(104,32,119,'Archivist','2025-01-26',NULL,'active');
INSERT INTO "employees" VALUES(105,33,120,'Engineer','2025-02-17',NULL,'active');
CREATE TABLE event_participants (
  event_id INTEGER NOT NULL REFERENCES events(event_id),
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  role_at_event TEXT NOT NULL,
  PRIMARY KEY(event_id, person_id, role_at_event)
);
INSERT INTO "event_participants" VALUES(1,8,'reporting contact');
INSERT INTO "event_participants" VALUES(1,14,'archive custodian');
INSERT INTO "event_participants" VALUES(2,6,'journalist');
INSERT INTO "event_participants" VALUES(3,2,'contact');
INSERT INTO "event_participants" VALUES(3,7,'finance reviewer');
INSERT INTO "event_participants" VALUES(4,19,'document author');
INSERT INTO "event_participants" VALUES(5,7,'finance administrator');
INSERT INTO "event_participants" VALUES(5,16,'auditor');
INSERT INTO "event_participants" VALUES(6,10,'analyst');
INSERT INTO "event_participants" VALUES(6,2,'interviewee');
INSERT INTO "event_participants" VALUES(7,1,'scheduled visitor');
INSERT INTO "event_participants" VALUES(7,14,'custodian');
INSERT INTO "event_participants" VALUES(8,17,'witness');
INSERT INTO "event_participants" VALUES(8,22,'witness');
INSERT INTO "event_participants" VALUES(9,9,'former coordinator');
INSERT INTO "event_participants" VALUES(9,3,'consultant');
INSERT INTO "event_participants" VALUES(10,21,'records officer');
INSERT INTO "event_participants" VALUES(10,6,'journalist');
INSERT INTO "event_participants" VALUES(11,1,'historical originator');
INSERT INTO "event_participants" VALUES(11,14,'archive custodian');
INSERT INTO "event_participants" VALUES(11,16,'financial reviewer');
INSERT INTO "event_participants" VALUES(12,30,'case analyst');
INSERT INTO "event_participants" VALUES(12,1,'candidate');
INSERT INTO "event_participants" VALUES(12,2,'intermediary');
INSERT INTO "event_participants" VALUES(25,77,'attendee');
INSERT INTO "event_participants" VALUES(26,39,'attendee');
INSERT INTO "event_participants" VALUES(27,46,'attendee');
INSERT INTO "event_participants" VALUES(28,89,'attendee');
INSERT INTO "event_participants" VALUES(29,93,'attendee');
INSERT INTO "event_participants" VALUES(30,52,'attendee');
INSERT INTO "event_participants" VALUES(31,105,'attendee');
INSERT INTO "event_participants" VALUES(32,57,'attendee');
INSERT INTO "event_participants" VALUES(33,31,'attendee');
INSERT INTO "event_participants" VALUES(34,31,'attendee');
INSERT INTO "event_participants" VALUES(35,61,'attendee');
INSERT INTO "event_participants" VALUES(36,44,'attendee');
INSERT INTO "event_participants" VALUES(37,111,'attendee');
INSERT INTO "event_participants" VALUES(38,99,'attendee');
INSERT INTO "event_participants" VALUES(39,93,'attendee');
INSERT INTO "event_participants" VALUES(40,88,'attendee');
INSERT INTO "event_participants" VALUES(41,80,'attendee');
INSERT INTO "event_participants" VALUES(42,106,'attendee');
INSERT INTO "event_participants" VALUES(43,72,'attendee');
INSERT INTO "event_participants" VALUES(44,38,'attendee');
INSERT INTO "event_participants" VALUES(45,76,'attendee');
INSERT INTO "event_participants" VALUES(46,69,'attendee');
INSERT INTO "event_participants" VALUES(47,56,'attendee');
INSERT INTO "event_participants" VALUES(48,68,'attendee');
INSERT INTO "event_participants" VALUES(49,98,'attendee');
INSERT INTO "event_participants" VALUES(50,37,'attendee');
INSERT INTO "event_participants" VALUES(51,35,'attendee');
INSERT INTO "event_participants" VALUES(52,80,'attendee');
INSERT INTO "event_participants" VALUES(53,119,'attendee');
INSERT INTO "event_participants" VALUES(54,51,'attendee');
INSERT INTO "event_participants" VALUES(55,31,'attendee');
INSERT INTO "event_participants" VALUES(56,89,'attendee');
INSERT INTO "event_participants" VALUES(57,41,'attendee');
INSERT INTO "event_participants" VALUES(58,35,'attendee');
INSERT INTO "event_participants" VALUES(59,37,'attendee');
INSERT INTO "event_participants" VALUES(60,55,'attendee');
INSERT INTO "event_participants" VALUES(61,50,'attendee');
INSERT INTO "event_participants" VALUES(62,51,'attendee');
INSERT INTO "event_participants" VALUES(63,53,'attendee');
INSERT INTO "event_participants" VALUES(64,104,'attendee');
INSERT INTO "event_participants" VALUES(65,102,'attendee');
INSERT INTO "event_participants" VALUES(66,104,'attendee');
INSERT INTO "event_participants" VALUES(67,44,'attendee');
INSERT INTO "event_participants" VALUES(68,67,'attendee');
INSERT INTO "event_participants" VALUES(69,101,'attendee');
INSERT INTO "event_participants" VALUES(70,75,'attendee');
INSERT INTO "event_participants" VALUES(71,105,'attendee');
INSERT INTO "event_participants" VALUES(72,60,'attendee');
CREATE TABLE events (
  event_id INTEGER PRIMARY KEY,
  incident_id INTEGER REFERENCES incidents(incident_id),
  event_type TEXT NOT NULL,
  event_at DATETIME NOT NULL,
  location_id INTEGER REFERENCES locations(location_id),
  description TEXT NOT NULL
);
INSERT INTO "events" VALUES(1,1,'public post','2025-02-14 10:15:00',1,'Fictional timeline event 01 associated with CASE-001.');
INSERT INTO "events" VALUES(2,2,'call logged','2025-03-02 11:15:00',2,'Fictional timeline event 02 associated with CASE-002.');
INSERT INTO "events" VALUES(3,3,'document indexed','2025-03-09 12:15:00',3,'Fictional timeline event 03 associated with CASE-003.');
INSERT INTO "events" VALUES(4,4,'report filed','2025-03-18 13:15:00',4,'Fictional timeline event 04 associated with CASE-004.');
INSERT INTO "events" VALUES(5,5,'public post','2025-04-04 14:15:00',5,'Fictional timeline event 05 associated with CASE-005.');
INSERT INTO "events" VALUES(6,6,'call logged','2025-04-22 15:15:00',6,'Fictional timeline event 06 associated with CASE-006.');
INSERT INTO "events" VALUES(7,7,'document indexed','2025-05-12 16:15:00',7,'Fictional timeline event 07 associated with CASE-007.');
INSERT INTO "events" VALUES(8,8,'report filed','2025-05-28 09:15:00',8,'Fictional timeline event 08 associated with CASE-008.');
INSERT INTO "events" VALUES(9,9,'public post','2025-06-16 10:15:00',9,'Fictional timeline event 09 associated with CASE-009.');
INSERT INTO "events" VALUES(10,10,'call logged','2025-07-03 11:15:00',10,'Fictional timeline event 10 associated with CASE-010.');
INSERT INTO "events" VALUES(11,11,'document indexed','2025-08-01 12:15:00',11,'Fictional timeline event 11 associated with CASE-011.');
INSERT INTO "events" VALUES(12,12,'report filed','2025-09-10 13:15:00',12,'Fictional timeline event 12 associated with CASE-012.');
INSERT INTO "events" VALUES(13,1,'public post','2025-02-14 14:15:00',1,'Fictional timeline event 13 associated with CASE-001.');
INSERT INTO "events" VALUES(14,2,'call logged','2025-03-02 15:15:00',2,'Fictional timeline event 14 associated with CASE-002.');
INSERT INTO "events" VALUES(15,3,'document indexed','2025-03-09 16:15:00',3,'Fictional timeline event 15 associated with CASE-003.');
INSERT INTO "events" VALUES(16,4,'report filed','2025-03-18 09:15:00',4,'Fictional timeline event 16 associated with CASE-004.');
INSERT INTO "events" VALUES(17,5,'public post','2025-04-04 10:15:00',5,'Fictional timeline event 17 associated with CASE-005.');
INSERT INTO "events" VALUES(18,6,'call logged','2025-04-22 11:15:00',6,'Fictional timeline event 18 associated with CASE-006.');
INSERT INTO "events" VALUES(19,7,'document indexed','2025-05-12 12:15:00',7,'Fictional timeline event 19 associated with CASE-007.');
INSERT INTO "events" VALUES(20,8,'report filed','2025-05-28 13:15:00',8,'Fictional timeline event 20 associated with CASE-008.');
INSERT INTO "events" VALUES(21,9,'public post','2025-06-16 14:15:00',9,'Fictional timeline event 21 associated with CASE-009.');
INSERT INTO "events" VALUES(22,10,'call logged','2025-07-03 15:15:00',10,'Fictional timeline event 22 associated with CASE-010.');
INSERT INTO "events" VALUES(23,11,'document indexed','2025-08-01 16:15:00',11,'Fictional timeline event 23 associated with CASE-011.');
INSERT INTO "events" VALUES(24,12,'report filed','2025-09-10 09:15:00',12,'Fictional timeline event 24 associated with CASE-012.');
INSERT INTO "events" VALUES(25,13,'maintenance','2025-02-14 15:49:00',13,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(26,14,'maintenance','2025-03-25 09:57:00',15,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(27,15,'maintenance','2025-05-12 12:41:00',13,'Planned index cleanup window.');
INSERT INTO "events" VALUES(28,16,'maintenance','2025-07-18 08:02:00',15,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(29,17,'maintenance','2025-03-15 12:32:00',18,'Planned index cleanup window.');
INSERT INTO "events" VALUES(30,18,'maintenance','2025-05-17 13:16:00',20,'Planned staff training window.');
INSERT INTO "events" VALUES(31,19,'maintenance','2025-09-20 08:08:00',16,'Planned index cleanup window.');
INSERT INTO "events" VALUES(32,20,'maintenance','2025-03-16 10:55:00',13,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(33,21,'maintenance','2025-03-24 11:09:00',15,'Planned staff training window.');
INSERT INTO "events" VALUES(34,22,'maintenance','2025-06-27 13:57:00',20,'Planned index cleanup window.');
INSERT INTO "events" VALUES(35,23,'maintenance','2025-09-29 15:53:00',19,'Planned index cleanup window.');
INSERT INTO "events" VALUES(36,24,'maintenance','2025-03-10 08:04:00',13,'Planned backup rotation window.');
INSERT INTO "events" VALUES(37,25,'maintenance','2025-09-09 12:03:00',16,'Planned catalog migration window.');
INSERT INTO "events" VALUES(38,26,'maintenance','2025-02-22 13:31:00',15,'Planned index cleanup window.');
INSERT INTO "events" VALUES(39,27,'maintenance','2025-03-02 13:13:00',14,'Planned catalog migration window.');
INSERT INTO "events" VALUES(40,28,'maintenance','2025-09-13 11:32:00',20,'Planned index cleanup window.');
INSERT INTO "events" VALUES(41,29,'maintenance','2025-04-01 08:00:00',17,'Planned backup rotation window.');
INSERT INTO "events" VALUES(42,30,'maintenance','2025-07-06 11:50:00',14,'Planned quarterly audit window.');
INSERT INTO "events" VALUES(43,31,'maintenance','2025-07-27 17:29:00',17,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(44,32,'maintenance','2025-07-23 09:14:00',13,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(45,33,'maintenance','2025-03-19 12:27:00',15,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(46,34,'maintenance','2025-10-05 12:38:00',18,'Planned catalog migration window.');
INSERT INTO "events" VALUES(47,35,'maintenance','2025-04-27 15:31:00',20,'Planned quarterly audit window.');
INSERT INTO "events" VALUES(48,36,'maintenance','2025-07-30 18:47:00',15,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(49,37,'maintenance','2025-08-28 13:32:00',19,'Planned backup rotation window.');
INSERT INTO "events" VALUES(50,38,'maintenance','2025-07-06 17:24:00',16,'Planned catalog migration window.');
INSERT INTO "events" VALUES(51,39,'maintenance','2025-09-20 14:02:00',15,'Planned index cleanup window.');
INSERT INTO "events" VALUES(52,40,'maintenance','2025-08-03 08:27:00',19,'Planned index cleanup window.');
INSERT INTO "events" VALUES(53,41,'maintenance','2025-08-27 18:43:00',20,'Planned backup rotation window.');
INSERT INTO "events" VALUES(54,42,'maintenance','2025-07-25 17:21:00',17,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(55,43,'maintenance','2025-08-05 15:22:00',13,'Planned backup rotation window.');
INSERT INTO "events" VALUES(56,44,'maintenance','2025-05-19 11:13:00',16,'Planned staff training window.');
INSERT INTO "events" VALUES(57,45,'maintenance','2025-08-30 17:36:00',17,'Planned staff training window.');
INSERT INTO "events" VALUES(58,46,'maintenance','2025-02-23 11:41:00',14,'Planned index cleanup window.');
INSERT INTO "events" VALUES(59,47,'maintenance','2025-02-17 17:28:00',14,'Planned index cleanup window.');
INSERT INTO "events" VALUES(60,48,'maintenance','2025-08-12 13:20:00',15,'Planned quarterly audit window.');
INSERT INTO "events" VALUES(61,49,'maintenance','2025-04-14 10:32:00',15,'Planned staff training window.');
INSERT INTO "events" VALUES(62,50,'maintenance','2025-05-27 14:02:00',18,'Planned quarterly audit window.');
INSERT INTO "events" VALUES(63,51,'maintenance','2025-04-21 16:51:00',16,'Planned staff training window.');
INSERT INTO "events" VALUES(64,52,'maintenance','2025-05-16 17:48:00',14,'Planned backup rotation window.');
INSERT INTO "events" VALUES(65,53,'maintenance','2025-04-15 10:02:00',13,'Planned catalog migration window.');
INSERT INTO "events" VALUES(66,54,'maintenance','2025-07-31 13:45:00',19,'Planned quarterly audit window.');
INSERT INTO "events" VALUES(67,55,'maintenance','2025-05-14 08:51:00',16,'Planned catalog migration window.');
INSERT INTO "events" VALUES(68,56,'maintenance','2025-02-20 09:32:00',13,'Planned backup rotation window.');
INSERT INTO "events" VALUES(69,57,'maintenance','2025-04-02 16:24:00',20,'Planned staff training window.');
INSERT INTO "events" VALUES(70,58,'maintenance','2025-07-15 13:42:00',20,'Planned catalog migration window.');
INSERT INTO "events" VALUES(71,59,'maintenance','2025-06-30 12:22:00',17,'Planned vendor renewal window.');
INSERT INTO "events" VALUES(72,60,'maintenance','2025-07-08 16:49:00',16,'Planned backup rotation window.');
CREATE TABLE evidence (
  evidence_id INTEGER PRIMARY KEY,
  case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  evidence_code TEXT NOT NULL UNIQUE,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  evidence_type TEXT NOT NULL,
  reliability TEXT NOT NULL CHECK (reliability IN ('low','medium','high')),
  classification TEXT NOT NULL CHECK (classification IN ('fact','hypothesis','false_lead'))
);
INSERT INTO "evidence" VALUES(1,1,'EV-001-A','Initial incident report','Confirms the archive interruption, not its cause.','document','high','fact');
INSERT INTO "evidence" VALUES(2,1,'EV-001-B','Unattributed public allegation','A post alleges a group connection without supporting source material.','social','low','hypothesis');
INSERT INTO "evidence" VALUES(3,2,'EV-002-A','Repeated wording','Two independent public captures share a phrase within a short interval.','social','medium','fact');
INSERT INTO "evidence" VALUES(4,2,'EV-002-B','BlueLark account theory','A communications adviser appears linked but the contract shows a public-relations role only.','profile','low','hypothesis');
INSERT INTO "evidence" VALUES(5,3,'EV-003-A','Routine call cluster','Call metadata and an invoice review explain the apparent contact cluster.','call_metadata','high','fact');
INSERT INTO "evidence" VALUES(6,3,'EV-003-B','Elias Crow founder claim','The claim conflicts with the earliest preserved records.','statement','low','hypothesis');
INSERT INTO "evidence" VALUES(7,4,'EV-004-A','Ambiguous IB abbreviation','In this memo IB means internal bulletin.','document','high','fact');
INSERT INTO "evidence" VALUES(8,5,'EV-005-A','Invoice reference overlap','Similar invoice references do not map to a single operation.','financial_record','high','fact');
INSERT INTO "evidence" VALUES(9,5,'EV-005-B','Greyline connection','A closed vendor contract creates a false association.','financial_record','low','hypothesis');
INSERT INTO "evidence" VALUES(10,6,'EV-006-A','C.V. alias mapping','Independent profile and archive records connect C.V. to one individual.','identity_record','high','fact');
INSERT INTO "evidence" VALUES(11,6,'EV-006-B','Three identities theory','One apparent identity cluster is caused by reposting and shared public references.','profile','medium','hypothesis');
INSERT INTO "evidence" VALUES(12,7,'EV-007-A','Read-only archive access','The access record documents a scheduled administrative visit only.','audit_log','high','fact');
INSERT INTO "evidence" VALUES(13,8,'EV-008-A','Contradictory witness dates','Two statements conflict; later calendar metadata supports the May 19 date.','witness_record','high','fact');
INSERT INTO "evidence" VALUES(14,8,'EV-008-B','Elias Crow attendance theory','The dated attendance evidence does not place him at the meeting.','witness_record','low','hypothesis');
INSERT INTO "evidence" VALUES(15,9,'EV-009-A','Recurring intermediary','Mara Venn appears across several independent case records.','cross_case','medium','hypothesis');
INSERT INTO "evidence" VALUES(16,9,'EV-009-B','Shared supplier equals shared group','Shared vendor data alone does not establish group membership.','company_record','low','hypothesis');
INSERT INTO "evidence" VALUES(17,10,'EV-010-A','the group name in archive index','A verified archive index contains the exact group name.','document','high','fact');
INSERT INTO "evidence" VALUES(18,10,'EV-010-B','Independent second name reference','A separately preserved historical index contains the same group name.','document','high','fact');
INSERT INTO "evidence" VALUES(19,11,'EV-011-A','Founding memorandum','The earliest verified memorandum names one individual as originator in the fictional case narrative.','document','high','fact');
INSERT INTO "evidence" VALUES(20,11,'EV-011-B','Independent originator record','A separate custody record confirms the same person and maps C.V. to him.','document','high','fact');
INSERT INTO "evidence" VALUES(21,11,'EV-011-C','Elias Crow alternative','His claim appears later and is contradicted by earlier records.','statement','low','hypothesis');
INSERT INTO "evidence" VALUES(22,12,'EV-012-A','Group name conclusion','Three preserved records independently support the group name as the group name in the game narrative.','cross_case','high','fact');
INSERT INTO "evidence" VALUES(23,12,'EV-012-B','Founder conclusion','Two separate founding-era records identify one individual as originator in the game narrative.','cross_case','high','fact');
CREATE TABLE evidence_sources (
  source_id INTEGER PRIMARY KEY,
  evidence_id INTEGER NOT NULL REFERENCES evidence(evidence_id),
  source_table TEXT NOT NULL,
  source_record_id INTEGER NOT NULL,
  source_note TEXT NOT NULL
);
INSERT INTO "evidence_sources" VALUES(1,1,'documents',1,'Verified incident report.');
INSERT INTO "evidence_sources" VALUES(2,2,'social_posts',1,'Public allegation only.');
INSERT INTO "evidence_sources" VALUES(3,3,'social_posts',3,'First timestamped phrase.');
INSERT INTO "evidence_sources" VALUES(4,3,'social_posts',4,'Second related post.');
INSERT INTO "evidence_sources" VALUES(5,4,'documents',16,'Contract clarifies Nora Vale role.');
INSERT INTO "evidence_sources" VALUES(6,5,'phone_calls',1,'Routine finance call.');
INSERT INTO "evidence_sources" VALUES(7,5,'documents',3,'Call summary.');
INSERT INTO "evidence_sources" VALUES(8,6,'documents',17,'Unsupported public claim.');
INSERT INTO "evidence_sources" VALUES(9,6,'documents',13,'Earlier registry conflicts with claim.');
INSERT INTO "evidence_sources" VALUES(10,7,'documents',4,'Memo context defines IB as internal bulletin.');
INSERT INTO "evidence_sources" VALUES(11,8,'payments',1,'Invoice/payment mapping.');
INSERT INTO "evidence_sources" VALUES(12,8,'transactions',1,'Settled service payment.');
INSERT INTO "evidence_sources" VALUES(13,9,'payments',3,'Unrelated logistics vendor payment.');
INSERT INTO "evidence_sources" VALUES(14,10,'aliases',1,'C.V. alias entry.');
INSERT INTO "evidence_sources" VALUES(15,10,'document_mentions',7,'Person name and alias cross-reference.');
INSERT INTO "evidence_sources" VALUES(16,11,'social_profiles',7,'Public-relations profile.');
INSERT INTO "evidence_sources" VALUES(17,12,'access_logs',6,'Scheduled read-only access.');
INSERT INTO "evidence_sources" VALUES(18,13,'documents',8,'First witness statement.');
INSERT INTO "evidence_sources" VALUES(19,13,'documents',9,'Second statement.');
INSERT INTO "evidence_sources" VALUES(20,13,'digital_artifacts',7,'Calendar metadata.');
INSERT INTO "evidence_sources" VALUES(21,14,'witnesses',6,'Low-reliability unsupported association.');
INSERT INTO "evidence_sources" VALUES(22,15,'phone_calls',14,'Recurring historical contact metadata.');
INSERT INTO "evidence_sources" VALUES(23,15,'messages',13,'Related scheduling summary.');
INSERT INTO "evidence_sources" VALUES(24,16,'company_relations',6,'Unrelated vendor relation.');
INSERT INTO "evidence_sources" VALUES(25,17,'document_mentions',13,'First verified group-name mention.');
INSERT INTO "evidence_sources" VALUES(26,17,'documents',11,'Source archive index.');
INSERT INTO "evidence_sources" VALUES(27,18,'document_mentions',20,'Separate archive index mention.');
INSERT INTO "evidence_sources" VALUES(28,18,'documents',18,'Second verified index.');
INSERT INTO "evidence_sources" VALUES(29,19,'documents',21,'Founding memorandum.');
INSERT INTO "evidence_sources" VALUES(30,19,'document_mentions',24,'Explicit originator mention.');
INSERT INTO "evidence_sources" VALUES(31,20,'documents',22,'Independent custody confirmation.');
INSERT INTO "evidence_sources" VALUES(32,20,'document_mentions',26,'Name confirmation.');
INSERT INTO "evidence_sources" VALUES(33,21,'documents',17,'Later self-claim.');
INSERT INTO "evidence_sources" VALUES(34,21,'reports',11,'Timeline report rejects the claim.');
INSERT INTO "evidence_sources" VALUES(35,22,'documents',11,'Group name source one.');
INSERT INTO "evidence_sources" VALUES(36,22,'documents',18,'Group name source two.');
INSERT INTO "evidence_sources" VALUES(37,22,'documents',23,'Third independent catalogue source for the group name.');
INSERT INTO "evidence_sources" VALUES(38,23,'documents',21,'Founder source one.');
INSERT INTO "evidence_sources" VALUES(39,23,'documents',22,'Founder source two.');
INSERT INTO "evidence_sources" VALUES(40,23,'aliases',1,'Alias cross-check.');
CREATE TABLE incidents (
  incident_id INTEGER PRIMARY KEY,
  project_id INTEGER REFERENCES projects(project_id),
  case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  location_id INTEGER REFERENCES locations(location_id),
  occurred_at DATETIME NOT NULL,
  incident_type TEXT NOT NULL,
  severity TEXT NOT NULL,
  summary TEXT NOT NULL
);
INSERT INTO "incidents" VALUES(1,1,1,1,'2025-02-14 10:15:00','archive access interruption','medium','Holloway Data reports a short-lived archive access interruption. The cause is not established.');
INSERT INTO "incidents" VALUES(2,2,2,2,'2025-03-02 10:15:00','coordinated public discussion','low','Several public posts repeat similar wording; common authorship is not established.');
INSERT INTO "incidents" VALUES(3,3,3,3,'2025-03-09 10:15:00','communications anomaly','low','A call-log export contains a cluster of contacts that requires context.');
INSERT INTO "incidents" VALUES(4,4,4,4,'2025-03-18 10:15:00','document ambiguity','low','A scanned note includes the letters IB without a clear expansion.');
INSERT INTO "incidents" VALUES(5,5,5,5,'2025-04-04 10:15:00','invoice discrepancy','medium','Two invoices share a reference pattern but do not necessarily share a beneficiary.');
INSERT INTO "incidents" VALUES(6,6,6,6,'2025-04-22 10:15:00','identity overlap','medium','Three account names may map to fewer than three people.');
INSERT INTO "incidents" VALUES(7,7,7,7,'2025-05-12 10:15:00','archive audit event','low','An administrative audit records a legitimate read-only review.');
INSERT INTO "incidents" VALUES(8,8,8,8,'2025-05-28 10:15:00','witness inconsistency','low','Two witness statements differ on the date and attendance list.');
INSERT INTO "incidents" VALUES(9,9,9,9,'2025-06-16 10:15:00','corporate relationship anomaly','medium','Several companies share vendors and former staff.');
INSERT INTO "incidents" VALUES(10,10,10,10,'2025-07-03 10:15:00','group-name reference','medium','A verified archive note includes the string NullCourier.');
INSERT INTO "incidents" VALUES(11,11,11,11,'2025-08-01 10:15:00','historical authorship question','high','A set of early records may identify the originator of a group.');
INSERT INTO "incidents" VALUES(12,12,12,12,'2025-09-10 10:15:00','final evidence review','high','The case team must evaluate the full evidence chain.');
INSERT INTO "incidents" VALUES(13,13,2,13,'2025-02-14 09:25:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(14,14,6,15,'2025-03-25 08:38:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(15,15,7,13,'2025-05-12 17:29:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(16,16,2,15,'2025-07-18 15:32:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(17,17,6,18,'2025-03-15 17:17:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(18,18,9,20,'2025-05-17 18:54:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(19,19,11,16,'2025-09-20 14:26:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(20,20,3,13,'2025-03-16 15:06:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(21,21,2,15,'2025-03-24 08:39:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(22,22,5,20,'2025-06-27 11:41:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(23,23,11,19,'2025-09-29 18:53:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(24,24,11,13,'2025-03-10 18:02:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(25,25,7,16,'2025-09-09 12:01:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(26,26,4,15,'2025-02-22 12:48:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(27,27,2,14,'2025-03-02 14:56:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(28,28,4,20,'2025-09-13 10:21:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(29,29,2,17,'2025-04-01 12:13:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(30,30,5,14,'2025-07-06 18:44:00','quarterly audit disruption','low','Brief disruption during quarterly audit; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(31,31,12,17,'2025-07-27 11:33:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(32,32,11,13,'2025-07-23 18:22:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(33,33,4,15,'2025-03-19 12:45:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(34,34,1,18,'2025-10-05 11:04:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(35,35,2,20,'2025-04-27 12:26:00','quarterly audit disruption','low','Brief disruption during quarterly audit; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(36,36,11,15,'2025-07-30 08:01:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(37,37,5,19,'2025-08-28 13:52:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(38,38,11,16,'2025-07-06 08:50:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(39,39,12,15,'2025-09-20 12:55:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(40,40,11,19,'2025-08-03 15:13:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(41,41,12,20,'2025-08-27 08:00:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(42,42,5,17,'2025-07-25 08:39:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(43,43,3,13,'2025-08-05 12:54:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(44,44,6,16,'2025-05-19 15:32:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(45,45,1,17,'2025-08-30 11:55:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(46,46,12,14,'2025-02-23 09:16:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(47,47,4,14,'2025-02-17 18:47:00','index cleanup disruption','low','Brief disruption during index cleanup; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(48,48,7,15,'2025-08-12 08:40:00','quarterly audit disruption','low','Brief disruption during quarterly audit; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(49,49,6,15,'2025-04-14 15:57:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(50,50,1,18,'2025-05-27 16:18:00','quarterly audit disruption','low','Brief disruption during quarterly audit; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(51,51,12,16,'2025-04-21 16:26:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(52,52,4,14,'2025-05-16 13:49:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(53,53,4,13,'2025-04-15 15:06:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(54,54,1,19,'2025-07-31 13:21:00','quarterly audit disruption','low','Brief disruption during quarterly audit; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(55,55,3,16,'2025-05-14 14:25:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(56,56,8,13,'2025-02-20 17:34:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(57,57,4,20,'2025-04-02 13:14:00','staff training disruption','low','Brief disruption during staff training; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(58,58,4,20,'2025-07-15 18:47:00','catalog migration disruption','low','Brief disruption during catalog migration; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(59,59,8,17,'2025-06-30 15:18:00','vendor renewal disruption','low','Brief disruption during vendor renewal; traced to ordinary maintenance.');
INSERT INTO "incidents" VALUES(60,60,1,16,'2025-07-08 12:36:00','backup rotation disruption','low','Brief disruption during backup rotation; traced to ordinary maintenance.');
CREATE TABLE investigation_cases (
  case_id INTEGER PRIMARY KEY,
  case_code TEXT NOT NULL UNIQUE,
  title TEXT NOT NULL,
  opened_on DATE NOT NULL,
  difficulty TEXT NOT NULL CHECK (difficulty IN ('Standard','Advanced','Expert')),
  briefing TEXT NOT NULL,
  objective TEXT NOT NULL,
  status TEXT NOT NULL
);
INSERT INTO "investigation_cases" VALUES(1,'CASE-001','The Blue Ledger','2025-02-14','Standard','A records cooperative reports an unexpected loss of access to an archive and receives conflicting explanations.','Identify the first recurring identifiers and establish which records are reliable.','available');
INSERT INTO "investigation_cases" VALUES(2,'CASE-002','Echoes in the Feed','2025-03-02','Standard','Similar public posts appear across several fictional social platforms after the opening incident.','Determine which profiles are connected and which are merely repeating public claims.','locked');
INSERT INTO "investigation_cases" VALUES(3,'CASE-003','The Calls That Do Not Fit','2025-03-09','Advanced','Call metadata suggests a link to a well-known consultant, but the chronology may tell another story.','Distinguish routine contacts from meaningful connections.','locked');
INSERT INTO "investigation_cases" VALUES(4,'CASE-004','Paper Lantern','2025-03-18','Standard','A document contains an ambiguous abbreviation that appears to identify a group.','Test competing interpretations of the abbreviation.','locked');
INSERT INTO "investigation_cases" VALUES(5,'CASE-005','Mirror Invoice','2025-04-04','Advanced','Several payments and invoices appear to connect unrelated companies.','Separate genuine financial links from coincidental vendor activity.','locked');
INSERT INTO "investigation_cases" VALUES(6,'CASE-006','Three Names','2025-04-22','Advanced','Three online identities appear to belong to one influential participant.','Resolve aliases using independent records and chronology.','locked');
INSERT INTO "investigation_cases" VALUES(7,'CASE-007','The Archive Window','2025-05-12','Advanced','An archive audit contains a short sequence of access events and an unfamiliar identifier.','Identify who had a documented administrative role and what that does—and does not—prove.','locked');
INSERT INTO "investigation_cases" VALUES(8,'CASE-008','The Witness With Two Stories','2025-05-28','Standard','A witness gives two different accounts of the same meeting.','Compare statements with dated records and assess reliability.','locked');
INSERT INTO "investigation_cases" VALUES(9,'CASE-009','The Quiet Partner','2025-06-16','Advanced','Corporate relationship records reveal overlapping suppliers, contractors and former employees.','Find the meaningful recurring connection without treating every overlap as proof.','locked');
INSERT INTO "investigation_cases" VALUES(10,'CASE-010','A Name in the Margin','2025-07-03','Expert','A verified document contains a group name, but an isolated mention could still be a copycat or a false attribution.','Corroborate the group identity through independent sources.','locked');
INSERT INTO "investigation_cases" VALUES(11,'CASE-011','Who Was There First?','2025-08-01','Expert','Early records, aliases and dated documents suggest a founding period and several possible leaders.','Establish which person is supported as the original founder by multiple sources.','locked');
INSERT INTO "investigation_cases" VALUES(12,'CASE-012','Final Attribution','2025-09-10','Expert','The case archive is ready for a final evidence-based conclusion.','Submit the group name and founder identity, supported by the strongest evidence.','locked');
CREATE TABLE locations (
  location_id INTEGER PRIMARY KEY,
  location_name TEXT NOT NULL,
  city_name TEXT NOT NULL,
  country_code TEXT NOT NULL,
  fictional_flag INTEGER NOT NULL DEFAULT 1 CHECK (fictional_flag IN (0,1))
);
INSERT INTO "locations" VALUES(1,'Holloway Archive','Port Mason','US',1);
INSERT INTO "locations" VALUES(2,'Meridian Annex','Northbridge','GB',1);
INSERT INTO "locations" VALUES(3,'Civic Signal Office','Lakehurst','US',1);
INSERT INTO "locations" VALUES(4,'Ternion Records Room','Westhaven','IE',1);
INSERT INTO "locations" VALUES(5,'Blue Quay Office','Port Mason','US',1);
INSERT INTO "locations" VALUES(6,'Atlas Repository','Dunford','IE',1);
INSERT INTO "locations" VALUES(7,'Pinecrest Exchange','Northbridge','GB',1);
INSERT INTO "locations" VALUES(8,'Greyline Depot','Redfern','CA',1);
INSERT INTO "locations" VALUES(9,'Eastbank Meeting Room','Lakehurst','US',1);
INSERT INTO "locations" VALUES(10,'Clearfield Campus','Sable City','SG',1);
INSERT INTO "locations" VALUES(11,'Old Registry Hall','Westhaven','IE',1);
INSERT INTO "locations" VALUES(12,'Public Media Forum','Port Mason','US',1);
INSERT INTO "locations" VALUES(13,'Port Ellis Library','Port Ellis','GB',1);
INSERT INTO "locations" VALUES(14,'Port Ellis Depot','Port Ellis','CA',1);
INSERT INTO "locations" VALUES(15,'Larkfield Library','Larkfield','DE',1);
INSERT INTO "locations" VALUES(16,'Larkfield Depot','Larkfield','US',1);
INSERT INTO "locations" VALUES(17,'Northgate Library','Northgate','US',1);
INSERT INTO "locations" VALUES(18,'Northgate Depot','Northgate','US',1);
INSERT INTO "locations" VALUES(19,'Calder Library','Calder','GB',1);
INSERT INTO "locations" VALUES(20,'Calder Depot','Calder','US',1);
CREATE TABLE messages (
  message_id INTEGER PRIMARY KEY,
  sender_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  receiver_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  sent_at DATETIME NOT NULL,
  channel TEXT NOT NULL,
  summary TEXT NOT NULL,
  redacted INTEGER NOT NULL DEFAULT 1 CHECK (redacted IN (0,1))
);
INSERT INTO "messages" VALUES(1,8,14,'2025-02-14 12:30:00','internal chat','Confirm the archive restoration time; no cause is stated.',1);
INSERT INTO "messages" VALUES(2,6,2,'2025-03-03 08:30:00','email relay','Please send the post URLs and original timestamps.',1);
INSERT INTO "messages" VALUES(3,3,7,'2025-03-09 10:00:00','phone follow-up','Discussed a routine invoice review.',1);
INSERT INTO "messages" VALUES(4,2,19,'2025-03-18 11:00:00','internal chat','Clarified that the abbreviation in one note meant internal bulletin.',1);
INSERT INTO "messages" VALUES(5,7,16,'2025-04-06 14:00:00','email relay','Reconciled payment references with the ledger.',1);
INSERT INTO "messages" VALUES(6,10,2,'2025-04-24 09:00:00','internal chat','Compared public account timestamps.',1);
INSERT INTO "messages" VALUES(7,14,5,'2025-05-13 10:00:00','internal chat','Confirmed the archive appointment was scheduled.',1);
INSERT INTO "messages" VALUES(8,17,22,'2025-05-29 10:00:00','email relay','Asked to correct the date in a witness summary.',1);
INSERT INTO "messages" VALUES(9,9,3,'2025-06-17 15:00:00','internal chat','Discussed a former supplier relationship.',1);
INSERT INTO "messages" VALUES(10,21,6,'2025-07-04 09:00:00','email relay','Confirmed the document custody chain.',1);
INSERT INTO "messages" VALUES(11,14,1,'2023-06-13 09:30:00','archive notice','A registry copy was deposited under the initials C.V.',1);
INSERT INTO "messages" VALUES(12,16,1,'2023-06-14 10:00:00','records note','The early project record names Corin Adair Voss as originator.',1);
INSERT INTO "messages" VALUES(13,2,1,'2024-02-12 08:30:00','internal chat','A scheduling note; no operational detail is included.',1);
INSERT INTO "messages" VALUES(14,6,1,'2025-05-12 16:00:00','interview record','An interview request about a historic records project.',1);
INSERT INTO "messages" VALUES(15,77,113,'2025-02-14 14:05:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(16,39,44,'2025-03-25 14:39:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(17,46,50,'2025-05-12 13:28:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(18,89,53,'2025-07-18 08:48:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(19,93,67,'2025-03-15 13:23:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(20,52,64,'2025-05-17 09:28:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(21,105,115,'2025-09-20 08:36:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(22,57,77,'2025-03-16 08:41:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(23,31,36,'2025-03-24 18:26:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(24,31,79,'2025-06-27 14:43:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(25,61,56,'2025-09-29 12:50:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(26,44,110,'2025-03-10 18:04:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(27,111,67,'2025-09-09 12:39:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(28,99,103,'2025-02-22 16:16:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(29,93,120,'2025-03-02 18:14:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(30,88,115,'2025-09-13 13:38:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(31,80,50,'2025-04-01 15:01:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(32,106,113,'2025-07-06 14:30:00','internal chat','Reminder about the quarterly audit.',0);
INSERT INTO "messages" VALUES(33,72,32,'2025-07-27 13:33:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(34,38,63,'2025-07-23 11:10:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(35,76,116,'2025-03-19 11:41:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(36,69,80,'2025-10-05 10:13:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(37,56,94,'2025-04-27 15:15:00','internal chat','Reminder about the quarterly audit.',0);
INSERT INTO "messages" VALUES(38,68,90,'2025-07-30 10:02:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(39,98,101,'2025-08-28 09:21:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(40,37,82,'2025-07-06 18:05:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(41,35,84,'2025-09-20 08:31:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(42,80,107,'2025-08-03 09:08:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(43,119,49,'2025-08-27 15:38:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(44,51,111,'2025-07-25 14:56:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(45,31,72,'2025-08-05 11:19:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(46,89,100,'2025-05-19 13:25:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(47,41,50,'2025-08-30 17:52:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(48,35,102,'2025-02-23 10:23:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(49,37,64,'2025-02-17 09:23:00','internal chat','Reminder about the index cleanup.',0);
INSERT INTO "messages" VALUES(50,55,35,'2025-08-12 11:47:00','internal chat','Reminder about the quarterly audit.',0);
INSERT INTO "messages" VALUES(51,50,34,'2025-04-14 12:07:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(52,51,38,'2025-05-27 10:33:00','internal chat','Reminder about the quarterly audit.',0);
INSERT INTO "messages" VALUES(53,53,57,'2025-04-21 08:26:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(54,104,107,'2025-05-16 16:51:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(55,102,34,'2025-04-15 12:07:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(56,104,90,'2025-07-31 16:03:00','internal chat','Reminder about the quarterly audit.',0);
INSERT INTO "messages" VALUES(57,44,98,'2025-05-14 12:40:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(58,67,45,'2025-02-20 11:47:00','internal chat','Reminder about the backup rotation.',0);
INSERT INTO "messages" VALUES(59,101,77,'2025-04-02 16:20:00','internal chat','Reminder about the staff training.',0);
INSERT INTO "messages" VALUES(60,75,87,'2025-07-15 12:52:00','internal chat','Reminder about the catalog migration.',0);
INSERT INTO "messages" VALUES(61,105,46,'2025-06-30 08:50:00','internal chat','Reminder about the vendor renewal.',0);
INSERT INTO "messages" VALUES(62,60,42,'2025-07-08 18:27:00','internal chat','Reminder about the backup rotation.',0);
CREATE TABLE payments (
  payment_id INTEGER PRIMARY KEY,
  transaction_id INTEGER NOT NULL REFERENCES transactions(transaction_id),
  invoice_ref TEXT NOT NULL UNIQUE,
  payer_company_id INTEGER NOT NULL REFERENCES companies(company_id),
  payee_company_id INTEGER NOT NULL REFERENCES companies(company_id),
  purpose TEXT NOT NULL,
  payment_status TEXT NOT NULL
);
INSERT INTO "payments" VALUES(1,1,'INV-2025-0401',5,7,'Quarterly records review','paid');
INSERT INTO "payments" VALUES(2,2,'INV-2025-0402',7,2,'Archive service settlement','paid');
INSERT INTO "payments" VALUES(3,3,'INV-2025-0403',8,14,'Logistics support','paid');
INSERT INTO "payments" VALUES(4,4,'INV-2025-0404',14,8,'Logistics support reversal','reversed');
INSERT INTO "payments" VALUES(5,5,'INV-2025-0405',1,5,'Data review service','paid');
INSERT INTO "payments" VALUES(6,6,'INV-2025-0406',6,9,'Media services','paid');
INSERT INTO "payments" VALUES(7,7,'INV-2025-0407',2,7,'Archive storage','paid');
INSERT INTO "payments" VALUES(8,8,'INV-2025-0408',4,10,'Research records','paid');
INSERT INTO "payments" VALUES(9,11,'INV-2025-0601',7,5,'Audit service','paid');
INSERT INTO "payments" VALUES(10,12,'INV-2025-0602',5,7,'Audit service credit','paid');
INSERT INTO "payments" VALUES(11,16,'INV-B-0000',28,22,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(12,17,'INV-B-0001',22,25,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(13,18,'INV-B-0002',22,17,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(14,19,'INV-B-0003',19,18,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(15,20,'INV-B-0004',23,18,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(16,21,'INV-B-0005',17,27,'Staff Training','paid');
INSERT INTO "payments" VALUES(17,22,'INV-B-0006',16,17,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(18,23,'INV-B-0007',21,20,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(19,24,'INV-B-0008',16,28,'Staff Training','paid');
INSERT INTO "payments" VALUES(20,25,'INV-B-0009',30,18,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(21,26,'INV-B-0010',26,22,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(22,27,'INV-B-0011',20,16,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(23,28,'INV-B-0012',20,19,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(24,29,'INV-B-0013',18,25,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(25,30,'INV-B-0014',26,27,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(26,31,'INV-B-0015',26,21,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(27,32,'INV-B-0016',25,29,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(28,33,'INV-B-0017',23,21,'Quarterly Audit','paid');
INSERT INTO "payments" VALUES(29,34,'INV-B-0018',19,17,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(30,35,'INV-B-0019',28,17,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(31,36,'INV-B-0020',30,25,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(32,37,'INV-B-0021',26,20,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(33,38,'INV-B-0022',32,18,'Quarterly Audit','paid');
INSERT INTO "payments" VALUES(34,39,'INV-B-0023',29,18,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(35,40,'INV-B-0024',29,26,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(36,41,'INV-B-0025',16,17,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(37,42,'INV-B-0026',16,27,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(38,43,'INV-B-0027',20,31,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(39,44,'INV-B-0028',33,31,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(40,45,'INV-B-0029',28,30,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(41,46,'INV-B-0030',29,21,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(42,47,'INV-B-0031',27,18,'Staff Training','paid');
INSERT INTO "payments" VALUES(43,48,'INV-B-0032',16,27,'Staff Training','paid');
INSERT INTO "payments" VALUES(44,49,'INV-B-0033',30,31,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(45,50,'INV-B-0034',31,17,'Index Cleanup','paid');
INSERT INTO "payments" VALUES(46,51,'INV-B-0035',18,27,'Quarterly Audit','paid');
INSERT INTO "payments" VALUES(47,52,'INV-B-0036',25,26,'Staff Training','paid');
INSERT INTO "payments" VALUES(48,53,'INV-B-0037',16,30,'Quarterly Audit','paid');
INSERT INTO "payments" VALUES(49,54,'INV-B-0038',22,25,'Staff Training','paid');
INSERT INTO "payments" VALUES(50,55,'INV-B-0039',32,30,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(51,56,'INV-B-0040',22,24,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(52,57,'INV-B-0041',16,28,'Quarterly Audit','paid');
INSERT INTO "payments" VALUES(53,58,'INV-B-0042',26,29,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(54,59,'INV-B-0043',21,19,'Backup Rotation','paid');
INSERT INTO "payments" VALUES(55,60,'INV-B-0044',25,31,'Staff Training','paid');
INSERT INTO "payments" VALUES(56,61,'INV-B-0045',32,28,'Catalog Migration','paid');
INSERT INTO "payments" VALUES(57,62,'INV-B-0046',20,29,'Vendor Renewal','paid');
INSERT INTO "payments" VALUES(58,63,'INV-B-0047',23,26,'Backup Rotation','paid');
CREATE TABLE person_contacts (
  contact_id INTEGER PRIMARY KEY,
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  contact_type TEXT NOT NULL,
  contact_value TEXT NOT NULL,
  valid_from DATE,
  valid_to DATE,
  verified INTEGER NOT NULL DEFAULT 0 CHECK (verified IN (0,1))
);
INSERT INTO "person_contacts" VALUES(1,1,'email','person1@example.invalid','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(2,2,'phone','+000-555-0102','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(3,3,'email','person3@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(4,4,'phone','+000-555-0104','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(5,5,'email','person5@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(6,6,'phone','+000-555-0106','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(7,7,'email','person7@example.invalid','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(8,8,'phone','+000-555-0108','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(9,9,'email','person9@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(10,10,'phone','+000-555-0110','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(11,11,'email','person11@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(12,12,'phone','+000-555-0112','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(13,13,'email','person13@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(14,14,'phone','+000-555-0114','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(15,15,'email','person15@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(16,16,'phone','+000-555-0116','2024-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(17,17,'email','person17@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(18,18,'phone','+000-555-0118','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(19,19,'email','person19@example.invalid','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(20,20,'phone','+000-555-0120','2024-01-01',NULL,0);
INSERT INTO "person_contacts" VALUES(21,1,'archive_email','kwest@records.example.invalid','2023-06-13','2024-12-31',1);
INSERT INTO "person_contacts" VALUES(22,2,'email','mara.venn@example.invalid','2024-02-12',NULL,1);
INSERT INTO "person_contacts" VALUES(23,31,'email','dario.costa31@example.invalid','2025-02-27',NULL,1);
INSERT INTO "person_contacts" VALUES(24,32,'email','dario.hale32@example.invalid','2025-02-28',NULL,1);
INSERT INTO "person_contacts" VALUES(25,33,'email','dario.ibarra33@example.invalid','2025-01-28',NULL,1);
INSERT INTO "person_contacts" VALUES(26,34,'email','dario.lund34@example.invalid','2025-02-08',NULL,1);
INSERT INTO "person_contacts" VALUES(27,35,'email','dario.novak35@example.invalid','2025-01-27',NULL,1);
INSERT INTO "person_contacts" VALUES(28,36,'email','dario.quinn36@example.invalid','2025-01-17',NULL,1);
INSERT INTO "person_contacts" VALUES(29,37,'email','emil.berg37@example.invalid','2025-01-19',NULL,1);
INSERT INTO "person_contacts" VALUES(30,38,'email','emil.haines38@example.invalid','2025-01-03',NULL,1);
INSERT INTO "person_contacts" VALUES(31,39,'email','emil.kovac39@example.invalid','2025-02-12',NULL,1);
INSERT INTO "person_contacts" VALUES(32,40,'email','emil.moreau40@example.invalid','2025-01-14',NULL,1);
INSERT INTO "person_contacts" VALUES(33,41,'email','emil.novak41@example.invalid','2025-02-23',NULL,1);
INSERT INTO "person_contacts" VALUES(34,42,'email','emil.petrov42@example.invalid','2025-01-06',NULL,1);
INSERT INTO "person_contacts" VALUES(35,43,'email','emil.sato43@example.invalid','2025-01-30',NULL,1);
INSERT INTO "person_contacts" VALUES(36,44,'email','felix.berg44@example.invalid','2025-02-05',NULL,1);
INSERT INTO "person_contacts" VALUES(37,45,'email','felix.costa45@example.invalid','2025-01-22',NULL,1);
INSERT INTO "person_contacts" VALUES(38,46,'email','felix.hale46@example.invalid','2025-01-06',NULL,1);
INSERT INTO "person_contacts" VALUES(39,47,'email','felix.novak47@example.invalid','2025-01-02',NULL,1);
INSERT INTO "person_contacts" VALUES(40,48,'email','felix.quinn48@example.invalid','2025-01-25',NULL,1);
INSERT INTO "person_contacts" VALUES(41,49,'email','felix.sato49@example.invalid','2025-01-10',NULL,1);
INSERT INTO "person_contacts" VALUES(42,50,'email','hana.berg50@example.invalid','2025-02-06',NULL,1);
INSERT INTO "person_contacts" VALUES(43,51,'email','hana.hale51@example.invalid','2025-01-24',NULL,1);
INSERT INTO "person_contacts" VALUES(44,52,'email','hana.moreau52@example.invalid','2025-02-04',NULL,1);
INSERT INTO "person_contacts" VALUES(45,53,'email','hana.novak53@example.invalid','2025-03-01',NULL,1);
INSERT INTO "person_contacts" VALUES(46,54,'email','hana.petrov54@example.invalid','2025-01-16',NULL,1);
INSERT INTO "person_contacts" VALUES(47,55,'email','hana.ruiz55@example.invalid','2025-01-19',NULL,1);
INSERT INTO "person_contacts" VALUES(48,56,'email','ines.berg56@example.invalid','2025-02-17',NULL,1);
INSERT INTO "person_contacts" VALUES(49,57,'email','ines.costa57@example.invalid','2025-02-13',NULL,1);
INSERT INTO "person_contacts" VALUES(50,58,'email','ines.haines58@example.invalid','2025-01-19',NULL,1);
INSERT INTO "person_contacts" VALUES(51,59,'email','ines.ibarra59@example.invalid','2025-01-20',NULL,1);
INSERT INTO "person_contacts" VALUES(52,60,'email','ines.moreau60@example.invalid','2025-01-29',NULL,1);
INSERT INTO "person_contacts" VALUES(53,61,'email','ines.petrov61@example.invalid','2025-02-17',NULL,1);
INSERT INTO "person_contacts" VALUES(54,62,'email','jonas.berg62@example.invalid','2025-01-24',NULL,1);
INSERT INTO "person_contacts" VALUES(55,63,'email','jonas.costa63@example.invalid','2025-02-13',NULL,1);
INSERT INTO "person_contacts" VALUES(56,64,'email','jonas.lund64@example.invalid','2025-01-21',NULL,1);
INSERT INTO "person_contacts" VALUES(57,65,'email','jonas.moreau65@example.invalid','2025-01-08',NULL,1);
INSERT INTO "person_contacts" VALUES(58,66,'email','jonas.novak66@example.invalid','2025-01-26',NULL,1);
INSERT INTO "person_contacts" VALUES(59,67,'email','lena.berg67@example.invalid','2025-01-18',NULL,1);
INSERT INTO "person_contacts" VALUES(60,68,'email','lena.haines68@example.invalid','2025-02-02',NULL,1);
INSERT INTO "person_contacts" VALUES(61,69,'email','lena.hale69@example.invalid','2025-01-26',NULL,1);
INSERT INTO "person_contacts" VALUES(62,70,'email','lena.novak70@example.invalid','2025-02-11',NULL,1);
INSERT INTO "person_contacts" VALUES(63,71,'email','lena.okafor71@example.invalid','2025-01-22',NULL,1);
INSERT INTO "person_contacts" VALUES(64,72,'email','lena.ruiz72@example.invalid','2025-01-20',NULL,1);
INSERT INTO "person_contacts" VALUES(65,73,'email','lena.sato73@example.invalid','2025-01-14',NULL,1);
INSERT INTO "person_contacts" VALUES(66,74,'email','marek.hale74@example.invalid','2025-01-09',NULL,1);
INSERT INTO "person_contacts" VALUES(67,75,'email','marek.ibarra75@example.invalid','2025-01-16',NULL,1);
INSERT INTO "person_contacts" VALUES(68,76,'email','marek.kovac76@example.invalid','2025-02-03',NULL,1);
INSERT INTO "person_contacts" VALUES(69,77,'email','marek.novak77@example.invalid','2025-01-24',NULL,1);
INSERT INTO "person_contacts" VALUES(70,78,'email','marek.petrov78@example.invalid','2025-01-26',NULL,1);
INSERT INTO "person_contacts" VALUES(71,79,'email','marek.ruiz79@example.invalid','2025-02-18',NULL,1);
INSERT INTO "person_contacts" VALUES(72,80,'email','mira.berg80@example.invalid','2025-01-29',NULL,1);
INSERT INTO "person_contacts" VALUES(73,81,'email','mira.lund81@example.invalid','2025-01-07',NULL,1);
INSERT INTO "person_contacts" VALUES(74,82,'email','mira.novak82@example.invalid','2025-02-11',NULL,1);
INSERT INTO "person_contacts" VALUES(75,83,'email','mira.ruiz83@example.invalid','2025-01-07',NULL,1);
INSERT INTO "person_contacts" VALUES(76,84,'email','noor.haines84@example.invalid','2025-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(77,85,'email','noor.ibarra85@example.invalid','2025-02-05',NULL,1);
INSERT INTO "person_contacts" VALUES(78,86,'email','noor.moreau86@example.invalid','2025-02-01',NULL,1);
INSERT INTO "person_contacts" VALUES(79,87,'email','noor.petrov87@example.invalid','2025-02-01',NULL,1);
INSERT INTO "person_contacts" VALUES(80,88,'email','noor.quinn88@example.invalid','2025-01-13',NULL,1);
INSERT INTO "person_contacts" VALUES(81,89,'email','oskar.berg89@example.invalid','2025-01-20',NULL,1);
INSERT INTO "person_contacts" VALUES(82,90,'email','oskar.haines90@example.invalid','2025-03-02',NULL,1);
INSERT INTO "person_contacts" VALUES(83,91,'email','oskar.ibarra91@example.invalid','2025-03-02',NULL,1);
INSERT INTO "person_contacts" VALUES(84,92,'email','oskar.moreau92@example.invalid','2025-01-27',NULL,1);
INSERT INTO "person_contacts" VALUES(85,93,'email','oskar.novak93@example.invalid','2025-02-16',NULL,1);
INSERT INTO "person_contacts" VALUES(86,94,'email','oskar.okafor94@example.invalid','2025-02-17',NULL,1);
INSERT INTO "person_contacts" VALUES(87,95,'email','oskar.quinn95@example.invalid','2025-01-29',NULL,1);
INSERT INTO "person_contacts" VALUES(88,96,'email','priya.novak96@example.invalid','2025-02-26',NULL,1);
INSERT INTO "person_contacts" VALUES(89,97,'email','priya.okafor97@example.invalid','2025-01-06',NULL,1);
INSERT INTO "person_contacts" VALUES(90,98,'email','priya.quinn98@example.invalid','2025-01-21',NULL,1);
INSERT INTO "person_contacts" VALUES(91,99,'email','priya.sato99@example.invalid','2025-01-03',NULL,1);
INSERT INTO "person_contacts" VALUES(92,100,'email','ruben.berg100@example.invalid','2025-01-05',NULL,1);
INSERT INTO "person_contacts" VALUES(93,101,'email','ruben.hale101@example.invalid','2025-02-14',NULL,1);
INSERT INTO "person_contacts" VALUES(94,102,'email','ruben.ibarra102@example.invalid','2025-02-28',NULL,1);
INSERT INTO "person_contacts" VALUES(95,103,'email','ruben.moreau103@example.invalid','2025-02-20',NULL,1);
INSERT INTO "person_contacts" VALUES(96,104,'email','ruben.ruiz104@example.invalid','2025-01-01',NULL,1);
INSERT INTO "person_contacts" VALUES(97,105,'email','sofia.costa105@example.invalid','2025-01-24',NULL,1);
INSERT INTO "person_contacts" VALUES(98,106,'email','sofia.hale106@example.invalid','2025-02-11',NULL,1);
INSERT INTO "person_contacts" VALUES(99,107,'email','sofia.ibarra107@example.invalid','2025-01-17',NULL,1);
INSERT INTO "person_contacts" VALUES(100,108,'email','sofia.kovac108@example.invalid','2025-01-15',NULL,1);
INSERT INTO "person_contacts" VALUES(101,109,'email','sofia.lund109@example.invalid','2025-02-18',NULL,1);
INSERT INTO "person_contacts" VALUES(102,110,'email','sofia.quinn110@example.invalid','2025-01-17',NULL,1);
INSERT INTO "person_contacts" VALUES(103,111,'email','sofia.sato111@example.invalid','2025-01-19',NULL,1);
INSERT INTO "person_contacts" VALUES(104,112,'email','talia.novak112@example.invalid','2025-01-15',NULL,1);
INSERT INTO "person_contacts" VALUES(105,113,'email','talia.okafor113@example.invalid','2025-02-23',NULL,1);
INSERT INTO "person_contacts" VALUES(106,114,'email','talia.petrov114@example.invalid','2025-01-13',NULL,1);
INSERT INTO "person_contacts" VALUES(107,115,'email','tomas.berg115@example.invalid','2025-02-19',NULL,1);
INSERT INTO "person_contacts" VALUES(108,116,'email','tomas.lund116@example.invalid','2025-01-03',NULL,1);
INSERT INTO "person_contacts" VALUES(109,117,'email','tomas.moreau117@example.invalid','2025-01-27',NULL,1);
INSERT INTO "person_contacts" VALUES(110,118,'email','tomas.novak118@example.invalid','2025-01-31',NULL,1);
INSERT INTO "person_contacts" VALUES(111,119,'email','tomas.petrov119@example.invalid','2025-02-11',NULL,1);
INSERT INTO "person_contacts" VALUES(112,120,'email','tomas.quinn120@example.invalid','2025-01-04',NULL,1);
CREATE TABLE person_relations (
  relation_id INTEGER PRIMARY KEY,
  person_id_a INTEGER NOT NULL REFERENCES persons(person_id),
  person_id_b INTEGER NOT NULL REFERENCES persons(person_id),
  relation_type TEXT NOT NULL,
  start_date DATE,
  end_date DATE,
  confidence TEXT NOT NULL,
  notes TEXT,
  CHECK (person_id_a <> person_id_b)
);
INSERT INTO "person_relations" VALUES(1,1,2,'repeated professional contact','2024-02-12',NULL,'high','Repeated in independent records; relationship purpose initially unknown.');
INSERT INTO "person_relations" VALUES(2,2,5,'former project contact','2024-04-10','2024-12-01','medium','Archive work connection.');
INSERT INTO "person_relations" VALUES(3,3,4,'public professional contact','2024-08-20',NULL,'medium','Creates a misleading apparent link.');
INSERT INTO "person_relations" VALUES(4,3,7,'former vendor contact','2024-11-10','2025-02-10','high','Legitimate finance project.');
INSERT INTO "person_relations" VALUES(5,1,14,'archive review contact','2024-10-02','2024-10-05','medium','A short administrative interaction.');
INSERT INTO "person_relations" VALUES(6,1,6,'documented interview contact','2025-05-12','2025-05-12','high','Interview about an earlier project.');
INSERT INTO "person_relations" VALUES(7,2,19,'communications contact','2024-10-01',NULL,'high','Public communications work.');
INSERT INTO "person_relations" VALUES(8,7,16,'audit contact','2024-09-01',NULL,'high','Routine audit relationship.');
INSERT INTO "person_relations" VALUES(9,8,24,'victim support contact','2025-02-15',NULL,'high','Public support correspondence.');
INSERT INTO "person_relations" VALUES(10,5,9,'former colleagues','2024-07-01','2025-01-15','high','Employment connection.');
INSERT INTO "person_relations" VALUES(11,1,3,'one-time conference contact','2024-06-11','2024-06-11','low','The contact is not evidence of leadership.');
INSERT INTO "person_relations" VALUES(12,1,4,'no verified relationship','2024-08-21','2024-08-21','low','False association from a shared public event.');
INSERT INTO "person_relations" VALUES(13,31,32,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(14,32,33,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(15,33,34,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(16,34,35,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(17,35,36,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(18,36,37,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(19,37,38,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(20,38,39,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(21,39,40,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(22,40,41,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(23,41,42,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(24,42,43,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(25,43,44,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(26,44,45,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(27,45,46,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(28,46,47,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(29,47,48,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(30,48,49,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(31,49,50,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(32,50,51,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(33,51,52,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(34,52,53,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(35,53,54,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(36,54,55,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(37,55,56,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(38,56,57,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(39,57,58,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(40,58,59,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(41,59,60,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(42,60,61,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(43,61,62,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(44,62,63,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(45,63,64,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(46,64,65,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(47,65,66,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(48,66,67,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(49,67,68,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(50,68,69,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(51,69,70,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(52,70,71,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(53,71,72,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(54,72,73,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(55,73,74,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(56,74,75,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(57,75,76,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(58,76,77,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(59,77,78,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(60,78,79,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(61,79,80,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(62,80,81,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(63,81,82,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(64,82,83,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(65,83,84,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(66,84,85,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(67,85,86,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(68,86,87,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(69,87,88,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(70,88,89,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(71,89,90,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(72,90,91,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(73,91,92,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(74,92,93,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(75,93,94,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(76,94,95,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(77,95,96,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(78,96,97,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(79,97,98,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(80,98,99,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(81,99,100,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(82,100,101,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(83,101,102,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(84,102,103,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(85,103,104,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(86,104,105,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(87,105,106,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(88,106,107,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(89,107,108,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(90,108,109,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(91,109,110,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(92,110,111,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(93,111,112,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(94,112,113,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(95,113,114,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(96,114,115,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(97,115,116,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(98,116,117,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(99,117,118,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(100,118,119,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
INSERT INTO "person_relations" VALUES(101,119,120,'coworker','2025-01-10',NULL,'medium','Routine working relationship.');
CREATE TABLE persons (
  person_id INTEGER PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  display_name TEXT NOT NULL,
  country_code TEXT,
  first_seen DATE,
  notes TEXT
);
INSERT INTO "persons" VALUES(1,'Corin','Adair Voss','Corin Adair Voss','CA','2023-05-01','Former records consultant listed in early Ternion project records.');
INSERT INTO "persons" VALUES(2,'Mara','Venn','Mara Venn','GB','2024-02-12','Recurring intermediary in several case records.');
INSERT INTO "persons" VALUES(3,'Elias','Crow','Elias Crow','US','2024-06-01','Appears in several case records.');
INSERT INTO "persons" VALUES(4,'Nora','Vale','Nora Vale','IE','2024-08-19','Appears in several case records.');
INSERT INTO "persons" VALUES(5,'Owen','Hart','Owen Hart','US','2024-01-03','Former records contractor.');
INSERT INTO "persons" VALUES(6,'Lena','Shore','Lena Shore','GB','2024-03-10','Journalist and witness.');
INSERT INTO "persons" VALUES(7,'Victor','Hale','Victor Hale','DE','2024-05-14','Finance administrator.');
INSERT INTO "persons" VALUES(8,'Ava','Lin','Ava Lin','US','2024-06-20','Victim representative.');
INSERT INTO "persons" VALUES(9,'Noah','Price','Noah Price','CA','2024-07-01','Former project coordinator.');
INSERT INTO "persons" VALUES(10,'Iris','Cole','Iris Cole','AU','2024-09-01','Independent analyst.');
INSERT INTO "persons" VALUES(11,'Daniel','Reed','Daniel Reed','US','2024-01-10','Company employee.');
INSERT INTO "persons" VALUES(12,'Alex','Morgan','Alex Morgan','GB','2024-02-18','Witness.');
INSERT INTO "persons" VALUES(13,'Sophie','Quinn','Sophie Quinn','IE','2024-04-22','Customer-support manager.');
INSERT INTO "persons" VALUES(14,'Juno','Park','Juno Park','US','2024-05-09','Digital archive custodian.');
INSERT INTO "persons" VALUES(15,'Liam','Brooks','Liam Brooks','CA','2024-06-04','Former contractor.');
INSERT INTO "persons" VALUES(16,'Maya','Chen','Maya Chen','SG','2024-07-22','Financial reviewer.');
INSERT INTO "persons" VALUES(17,'Theo','Grant','Theo Grant','GB','2024-08-15','Witness.');
INSERT INTO "persons" VALUES(18,'Sam','Rivera','Sam Rivera','US','2024-09-09','Social-media account operator.');
INSERT INTO "persons" VALUES(19,'Mira','Sol','Mira Sol','ES','2024-10-01','Communications consultant.');
INSERT INTO "persons" VALUES(20,'Adrian','Frost','Adrian Frost','NL','2024-10-17','Former vendor.');
INSERT INTO "persons" VALUES(21,'Clara','Webb','Clara Webb','US','2024-11-02','Records officer.');
INSERT INTO "persons" VALUES(22,'Evan','Pike','Evan Pike','GB','2024-11-15','Witness.');
INSERT INTO "persons" VALUES(23,'Robin','Hart','Robin Hart','CA','2024-12-01','Independent researcher.');
INSERT INTO "persons" VALUES(24,'Jordan','Ellis','Jordan Ellis','US','2024-12-14','Victim representative.');
INSERT INTO "persons" VALUES(25,'Taylor','Moss','Taylor Moss','IE','2025-01-05','Former supplier.');
INSERT INTO "persons" VALUES(26,'Casey','Bell','Casey Bell','US','2025-01-10','Company administrator.');
INSERT INTO "persons" VALUES(27,'Blake','Rowan','Blake Rowan','GB','2025-01-20','Witness.');
INSERT INTO "persons" VALUES(28,'Morgan','Yu','Morgan Yu','SG','2025-02-02','Auditor.');
INSERT INTO "persons" VALUES(29,'Quinn','Avery','Quinn Avery','US','2025-02-11','Former employee.');
INSERT INTO "persons" VALUES(30,'Riley','Stone','Riley Stone','CA','2025-02-20','Investigation analyst.');
INSERT INTO "persons" VALUES(31,'Dario','Costa','Dario Costa','CA','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(32,'Dario','Hale','Dario Hale','DE','2025-01-24','Background contact from routine business records.');
INSERT INTO "persons" VALUES(33,'Dario','Ibarra','Dario Ibarra','CA','2025-01-07','Background contact from routine business records.');
INSERT INTO "persons" VALUES(34,'Dario','Lund','Dario Lund','PL','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(35,'Dario','Novak','Dario Novak','GB','2025-01-24','Background contact from routine business records.');
INSERT INTO "persons" VALUES(36,'Dario','Quinn','Dario Quinn','US','2025-01-01','Background contact from routine business records.');
INSERT INTO "persons" VALUES(37,'Emil','Berg','Emil Berg','GB','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(38,'Emil','Haines','Emil Haines','GB','2025-01-07','Background contact from routine business records.');
INSERT INTO "persons" VALUES(39,'Emil','Kovac','Emil Kovac','PL','2025-01-31','Background contact from routine business records.');
INSERT INTO "persons" VALUES(40,'Emil','Moreau','Emil Moreau','GB','2025-01-15','Background contact from routine business records.');
INSERT INTO "persons" VALUES(41,'Emil','Novak','Emil Novak','GB','2025-01-31','Background contact from routine business records.');
INSERT INTO "persons" VALUES(42,'Emil','Petrov','Emil Petrov','GB','2025-01-03','Background contact from routine business records.');
INSERT INTO "persons" VALUES(43,'Emil','Sato','Emil Sato','CA','2025-01-04','Background contact from routine business records.');
INSERT INTO "persons" VALUES(44,'Felix','Berg','Felix Berg','CA','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(45,'Felix','Costa','Felix Costa','CA','2025-01-11','Background contact from routine business records.');
INSERT INTO "persons" VALUES(46,'Felix','Hale','Felix Hale','CA','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(47,'Felix','Novak','Felix Novak','PL','2025-01-29','Background contact from routine business records.');
INSERT INTO "persons" VALUES(48,'Felix','Quinn','Felix Quinn','PL','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(49,'Felix','Sato','Felix Sato','US','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(50,'Hana','Berg','Hana Berg','GB','2025-01-26','Background contact from routine business records.');
INSERT INTO "persons" VALUES(51,'Hana','Hale','Hana Hale','US','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(52,'Hana','Moreau','Hana Moreau','US','2025-01-30','Background contact from routine business records.');
INSERT INTO "persons" VALUES(53,'Hana','Novak','Hana Novak','DE','2025-01-26','Background contact from routine business records.');
INSERT INTO "persons" VALUES(54,'Hana','Petrov','Hana Petrov','CA','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(55,'Hana','Ruiz','Hana Ruiz','CA','2025-01-14','Background contact from routine business records.');
INSERT INTO "persons" VALUES(56,'Ines','Berg','Ines Berg','GB','2025-01-03','Background contact from routine business records.');
INSERT INTO "persons" VALUES(57,'Ines','Costa','Ines Costa','DE','2025-01-15','Background contact from routine business records.');
INSERT INTO "persons" VALUES(58,'Ines','Haines','Ines Haines','DE','2025-01-24','Background contact from routine business records.');
INSERT INTO "persons" VALUES(59,'Ines','Ibarra','Ines Ibarra','US','2025-01-24','Background contact from routine business records.');
INSERT INTO "persons" VALUES(60,'Ines','Moreau','Ines Moreau','CA','2025-01-06','Background contact from routine business records.');
INSERT INTO "persons" VALUES(61,'Ines','Petrov','Ines Petrov','CA','2025-01-01','Background contact from routine business records.');
INSERT INTO "persons" VALUES(62,'Jonas','Berg','Jonas Berg','CA','2025-01-19','Background contact from routine business records.');
INSERT INTO "persons" VALUES(63,'Jonas','Costa','Jonas Costa','DE','2025-01-26','Background contact from routine business records.');
INSERT INTO "persons" VALUES(64,'Jonas','Lund','Jonas Lund','CA','2025-01-20','Background contact from routine business records.');
INSERT INTO "persons" VALUES(65,'Jonas','Moreau','Jonas Moreau','PL','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(66,'Jonas','Novak','Jonas Novak','GB','2025-01-05','Background contact from routine business records.');
INSERT INTO "persons" VALUES(67,'Lena','Berg','Lena Berg','PL','2025-01-18','Background contact from routine business records.');
INSERT INTO "persons" VALUES(68,'Lena','Haines','Lena Haines','CA','2025-01-01','Background contact from routine business records.');
INSERT INTO "persons" VALUES(69,'Lena','Hale','Lena Hale','US','2025-01-26','Background contact from routine business records.');
INSERT INTO "persons" VALUES(70,'Lena','Novak','Lena Novak','US','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(71,'Lena','Okafor','Lena Okafor','CA','2025-01-14','Background contact from routine business records.');
INSERT INTO "persons" VALUES(72,'Lena','Ruiz','Lena Ruiz','CA','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(73,'Lena','Sato','Lena Sato','CA','2025-01-01','Background contact from routine business records.');
INSERT INTO "persons" VALUES(74,'Marek','Hale','Marek Hale','GB','2025-01-07','Background contact from routine business records.');
INSERT INTO "persons" VALUES(75,'Marek','Ibarra','Marek Ibarra','GB','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(76,'Marek','Kovac','Marek Kovac','CA','2025-01-25','Background contact from routine business records.');
INSERT INTO "persons" VALUES(77,'Marek','Novak','Marek Novak','PL','2025-01-11','Background contact from routine business records.');
INSERT INTO "persons" VALUES(78,'Marek','Petrov','Marek Petrov','GB','2025-01-18','Background contact from routine business records.');
INSERT INTO "persons" VALUES(79,'Marek','Ruiz','Marek Ruiz','DE','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(80,'Mira','Berg','Mira Berg','CA','2025-01-02','Background contact from routine business records.');
INSERT INTO "persons" VALUES(81,'Mira','Lund','Mira Lund','GB','2025-01-29','Background contact from routine business records.');
INSERT INTO "persons" VALUES(82,'Mira','Novak','Mira Novak','DE','2025-01-22','Background contact from routine business records.');
INSERT INTO "persons" VALUES(83,'Mira','Ruiz','Mira Ruiz','PL','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(84,'Noor','Haines','Noor Haines','PL','2025-01-14','Background contact from routine business records.');
INSERT INTO "persons" VALUES(85,'Noor','Ibarra','Noor Ibarra','PL','2025-01-05','Background contact from routine business records.');
INSERT INTO "persons" VALUES(86,'Noor','Moreau','Noor Moreau','PL','2025-01-05','Background contact from routine business records.');
INSERT INTO "persons" VALUES(87,'Noor','Petrov','Noor Petrov','PL','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(88,'Noor','Quinn','Noor Quinn','US','2025-01-28','Background contact from routine business records.');
INSERT INTO "persons" VALUES(89,'Oskar','Berg','Oskar Berg','DE','2025-01-25','Background contact from routine business records.');
INSERT INTO "persons" VALUES(90,'Oskar','Haines','Oskar Haines','CA','2025-01-20','Background contact from routine business records.');
INSERT INTO "persons" VALUES(91,'Oskar','Ibarra','Oskar Ibarra','US','2025-01-25','Background contact from routine business records.');
INSERT INTO "persons" VALUES(92,'Oskar','Moreau','Oskar Moreau','CA','2025-01-06','Background contact from routine business records.');
INSERT INTO "persons" VALUES(93,'Oskar','Novak','Oskar Novak','CA','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(94,'Oskar','Okafor','Oskar Okafor','PL','2025-01-24','Background contact from routine business records.');
INSERT INTO "persons" VALUES(95,'Oskar','Quinn','Oskar Quinn','US','2025-01-18','Background contact from routine business records.');
INSERT INTO "persons" VALUES(96,'Priya','Novak','Priya Novak','US','2025-01-11','Background contact from routine business records.');
INSERT INTO "persons" VALUES(97,'Priya','Okafor','Priya Okafor','PL','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(98,'Priya','Quinn','Priya Quinn','PL','2025-01-16','Background contact from routine business records.');
INSERT INTO "persons" VALUES(99,'Priya','Sato','Priya Sato','US','2025-01-29','Background contact from routine business records.');
INSERT INTO "persons" VALUES(100,'Ruben','Berg','Ruben Berg','PL','2025-01-02','Background contact from routine business records.');
INSERT INTO "persons" VALUES(101,'Ruben','Hale','Ruben Hale','CA','2025-01-07','Background contact from routine business records.');
INSERT INTO "persons" VALUES(102,'Ruben','Ibarra','Ruben Ibarra','GB','2025-01-02','Background contact from routine business records.');
INSERT INTO "persons" VALUES(103,'Ruben','Moreau','Ruben Moreau','US','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(104,'Ruben','Ruiz','Ruben Ruiz','DE','2025-01-18','Background contact from routine business records.');
INSERT INTO "persons" VALUES(105,'Sofia','Costa','Sofia Costa','US','2025-01-25','Background contact from routine business records.');
INSERT INTO "persons" VALUES(106,'Sofia','Hale','Sofia Hale','US','2025-01-15','Background contact from routine business records.');
INSERT INTO "persons" VALUES(107,'Sofia','Ibarra','Sofia Ibarra','GB','2025-01-20','Background contact from routine business records.');
INSERT INTO "persons" VALUES(108,'Sofia','Kovac','Sofia Kovac','PL','2025-01-20','Background contact from routine business records.');
INSERT INTO "persons" VALUES(109,'Sofia','Lund','Sofia Lund','PL','2025-01-07','Background contact from routine business records.');
INSERT INTO "persons" VALUES(110,'Sofia','Quinn','Sofia Quinn','GB','2025-01-15','Background contact from routine business records.');
INSERT INTO "persons" VALUES(111,'Sofia','Sato','Sofia Sato','PL','2025-01-18','Background contact from routine business records.');
INSERT INTO "persons" VALUES(112,'Talia','Novak','Talia Novak','DE','2025-01-17','Background contact from routine business records.');
INSERT INTO "persons" VALUES(113,'Talia','Okafor','Talia Okafor','CA','2025-01-23','Background contact from routine business records.');
INSERT INTO "persons" VALUES(114,'Talia','Petrov','Talia Petrov','PL','2025-01-29','Background contact from routine business records.');
INSERT INTO "persons" VALUES(115,'Tomas','Berg','Tomas Berg','GB','2025-01-30','Background contact from routine business records.');
INSERT INTO "persons" VALUES(116,'Tomas','Lund','Tomas Lund','PL','2025-01-29','Background contact from routine business records.');
INSERT INTO "persons" VALUES(117,'Tomas','Moreau','Tomas Moreau','CA','2025-01-27','Background contact from routine business records.');
INSERT INTO "persons" VALUES(118,'Tomas','Novak','Tomas Novak','DE','2025-01-05','Background contact from routine business records.');
INSERT INTO "persons" VALUES(119,'Tomas','Petrov','Tomas Petrov','DE','2025-01-04','Background contact from routine business records.');
INSERT INTO "persons" VALUES(120,'Tomas','Quinn','Tomas Quinn','DE','2025-01-15','Background contact from routine business records.');
CREATE TABLE phone_calls (
  call_id INTEGER PRIMARY KEY,
  caller_number_id INTEGER NOT NULL REFERENCES phone_numbers(number_id),
  receiver_number_id INTEGER NOT NULL REFERENCES phone_numbers(number_id),
  call_at DATETIME NOT NULL,
  duration_seconds INTEGER NOT NULL CHECK (duration_seconds >= 0),
  call_status TEXT NOT NULL,
  case_note TEXT
);
INSERT INTO "phone_calls" VALUES(1,2,7,'2025-03-09 09:10:00',180,'completed','Routine finance review; not evidence of group leadership.');
INSERT INTO "phone_calls" VALUES(2,7,16,'2025-03-09 10:05:00',240,'completed','Audit follow-up.');
INSERT INTO "phone_calls" VALUES(3,2,6,'2025-03-10 12:10:00',95,'completed','Interview scheduling.');
INSERT INTO "phone_calls" VALUES(4,3,7,'2025-03-11 13:00:00',60,'missed','No conversation recorded.');
INSERT INTO "phone_calls" VALUES(5,1,14,'2024-10-02 14:00:00',120,'completed','Archive appointment confirmation.');
INSERT INTO "phone_calls" VALUES(6,14,1,'2024-10-05 15:00:00',90,'completed','Archive custody follow-up.');
INSERT INTO "phone_calls" VALUES(7,2,19,'2025-03-18 10:00:00',210,'completed','Communications review.');
INSERT INTO "phone_calls" VALUES(8,7,20,'2025-04-04 11:00:00',150,'completed','Vendor invoice question.');
INSERT INTO "phone_calls" VALUES(9,10,2,'2025-04-22 12:00:00',80,'completed','Alias comparison interview.');
INSERT INTO "phone_calls" VALUES(10,14,5,'2025-05-12 09:00:00',130,'completed','Read-only archive visit.');
INSERT INTO "phone_calls" VALUES(11,17,22,'2025-05-28 16:00:00',75,'completed','Witness date clarification.');
INSERT INTO "phone_calls" VALUES(12,9,3,'2025-06-16 15:30:00',190,'completed','Subcontract history.');
INSERT INTO "phone_calls" VALUES(13,21,6,'2025-07-03 17:00:00',140,'completed','Document verification.');
INSERT INTO "phone_calls" VALUES(14,1,2,'2025-08-01 08:00:00',45,'completed','Historical record appointment.');
INSERT INTO "phone_calls" VALUES(15,2,1,'2025-08-02 08:30:00',50,'completed','Records follow-up.');
INSERT INTO "phone_calls" VALUES(16,3,4,'2025-02-20 12:00:00',60,'completed','Public event logistics.');
INSERT INTO "phone_calls" VALUES(17,4,19,'2025-03-20 14:00:00',110,'completed','Public relations contract discussion.');
INSERT INTO "phone_calls" VALUES(18,5,9,'2025-01-10 09:00:00',200,'completed','Former colleagues discussing work records.');
INSERT INTO "phone_calls" VALUES(19,8,24,'2025-02-15 10:00:00',175,'completed','Victim support call.');
INSERT INTO "phone_calls" VALUES(20,16,7,'2025-08-04 14:00:00',180,'completed','Independent financial record check.');
INSERT INTO "phone_calls" VALUES(21,71,107,'2025-02-14 13:47:00',536,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(22,33,38,'2025-03-25 15:11:00',598,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(23,40,44,'2025-05-12 10:01:00',23,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(24,83,47,'2025-07-18 14:41:00',159,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(25,87,61,'2025-03-15 10:25:00',185,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(26,46,58,'2025-05-17 17:47:00',69,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(27,99,109,'2025-09-20 09:33:00',385,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(28,51,71,'2025-03-16 13:38:00',474,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(29,25,30,'2025-03-24 16:19:00',85,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(30,25,73,'2025-06-27 12:41:00',242,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(31,55,50,'2025-09-29 17:37:00',99,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(32,38,104,'2025-03-10 11:13:00',228,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(33,105,61,'2025-09-09 14:01:00',466,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(34,93,97,'2025-02-22 12:52:00',239,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(35,87,114,'2025-03-02 16:38:00',54,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(36,82,109,'2025-09-13 10:15:00',355,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(37,74,44,'2025-04-01 17:47:00',434,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(38,100,107,'2025-07-06 17:54:00',439,'completed','Call about quarterly audit.');
INSERT INTO "phone_calls" VALUES(39,66,26,'2025-07-27 15:13:00',208,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(40,32,57,'2025-07-23 09:51:00',217,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(41,70,110,'2025-03-19 15:31:00',458,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(42,63,74,'2025-10-05 16:10:00',112,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(43,50,88,'2025-04-27 16:38:00',26,'completed','Call about quarterly audit.');
INSERT INTO "phone_calls" VALUES(44,62,84,'2025-07-30 14:40:00',149,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(45,92,95,'2025-08-28 12:08:00',109,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(46,31,76,'2025-07-06 18:40:00',488,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(47,29,78,'2025-09-20 08:52:00',141,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(48,74,101,'2025-08-03 12:46:00',268,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(49,113,43,'2025-08-27 13:36:00',469,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(50,45,105,'2025-07-25 14:43:00',405,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(51,25,66,'2025-08-05 18:25:00',496,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(52,83,94,'2025-05-19 10:15:00',65,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(53,35,44,'2025-08-30 12:53:00',58,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(54,29,96,'2025-02-23 11:11:00',59,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(55,31,58,'2025-02-17 10:28:00',264,'completed','Call about index cleanup.');
INSERT INTO "phone_calls" VALUES(56,49,29,'2025-08-12 15:35:00',168,'completed','Call about quarterly audit.');
INSERT INTO "phone_calls" VALUES(57,44,28,'2025-04-14 11:23:00',462,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(58,45,32,'2025-05-27 10:12:00',101,'completed','Call about quarterly audit.');
INSERT INTO "phone_calls" VALUES(59,47,51,'2025-04-21 18:17:00',274,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(60,98,101,'2025-05-16 08:15:00',110,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(61,96,28,'2025-04-15 14:56:00',160,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(62,98,84,'2025-07-31 10:43:00',381,'completed','Call about quarterly audit.');
INSERT INTO "phone_calls" VALUES(63,38,92,'2025-05-14 08:39:00',122,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(64,61,39,'2025-02-20 16:18:00',485,'completed','Call about backup rotation.');
INSERT INTO "phone_calls" VALUES(65,95,71,'2025-04-02 12:56:00',241,'completed','Call about staff training.');
INSERT INTO "phone_calls" VALUES(66,69,81,'2025-07-15 15:17:00',150,'completed','Call about catalog migration.');
INSERT INTO "phone_calls" VALUES(67,99,40,'2025-06-30 15:19:00',208,'completed','Call about vendor renewal.');
INSERT INTO "phone_calls" VALUES(68,54,36,'2025-07-08 13:02:00',379,'completed','Call about backup rotation.');
CREATE TABLE phone_numbers (
  number_id INTEGER PRIMARY KEY,
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  number_label TEXT NOT NULL,
  number_value TEXT NOT NULL UNIQUE,
  active_from DATE,
  active_to DATE
);
INSERT INTO "phone_numbers" VALUES(1,1,'line-01','+000-555-0001','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(2,2,'line-02','+000-555-0002','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(3,3,'line-03','+000-555-0003','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(4,4,'line-04','+000-555-0004','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(5,5,'line-05','+000-555-0005','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(6,6,'line-06','+000-555-0006','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(7,7,'line-07','+000-555-0007','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(8,8,'line-08','+000-555-0008','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(9,9,'line-09','+000-555-0009','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(10,10,'line-10','+000-555-0010','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(11,11,'line-11','+000-555-0011','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(12,12,'line-12','+000-555-0012','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(14,14,'line-14','+000-555-0014','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(16,16,'line-16','+000-555-0016','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(17,17,'line-17','+000-555-0017','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(18,18,'line-18','+000-555-0018','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(19,19,'line-19','+000-555-0019','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(20,20,'line-20','+000-555-0020','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(21,21,'line-21','+000-555-0021','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(22,22,'line-22','+000-555-0022','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(23,23,'line-23','+000-555-0023','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(24,24,'line-24','+000-555-0024','2024-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(25,31,'work','+000-556-0031','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(26,32,'work','+000-556-0032','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(27,33,'work','+000-556-0033','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(28,34,'work','+000-556-0034','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(29,35,'work','+000-556-0035','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(30,36,'work','+000-556-0036','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(31,37,'work','+000-556-0037','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(32,38,'work','+000-556-0038','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(33,39,'work','+000-556-0039','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(34,40,'work','+000-556-0040','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(35,41,'work','+000-556-0041','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(36,42,'work','+000-556-0042','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(37,43,'work','+000-556-0043','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(38,44,'work','+000-556-0044','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(39,45,'work','+000-556-0045','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(40,46,'work','+000-556-0046','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(41,47,'work','+000-556-0047','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(42,48,'work','+000-556-0048','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(43,49,'work','+000-556-0049','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(44,50,'work','+000-556-0050','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(45,51,'work','+000-556-0051','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(46,52,'work','+000-556-0052','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(47,53,'work','+000-556-0053','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(48,54,'work','+000-556-0054','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(49,55,'work','+000-556-0055','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(50,56,'work','+000-556-0056','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(51,57,'work','+000-556-0057','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(52,58,'work','+000-556-0058','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(53,59,'work','+000-556-0059','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(54,60,'work','+000-556-0060','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(55,61,'work','+000-556-0061','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(56,62,'work','+000-556-0062','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(57,63,'work','+000-556-0063','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(58,64,'work','+000-556-0064','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(59,65,'work','+000-556-0065','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(60,66,'work','+000-556-0066','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(61,67,'work','+000-556-0067','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(62,68,'work','+000-556-0068','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(63,69,'work','+000-556-0069','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(64,70,'work','+000-556-0070','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(65,71,'work','+000-556-0071','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(66,72,'work','+000-556-0072','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(67,73,'work','+000-556-0073','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(68,74,'work','+000-556-0074','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(69,75,'work','+000-556-0075','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(70,76,'work','+000-556-0076','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(71,77,'work','+000-556-0077','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(72,78,'work','+000-556-0078','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(73,79,'work','+000-556-0079','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(74,80,'work','+000-556-0080','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(75,81,'work','+000-556-0081','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(76,82,'work','+000-556-0082','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(77,83,'work','+000-556-0083','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(78,84,'work','+000-556-0084','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(79,85,'work','+000-556-0085','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(80,86,'work','+000-556-0086','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(81,87,'work','+000-556-0087','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(82,88,'work','+000-556-0088','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(83,89,'work','+000-556-0089','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(84,90,'work','+000-556-0090','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(85,91,'work','+000-556-0091','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(86,92,'work','+000-556-0092','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(87,93,'work','+000-556-0093','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(88,94,'work','+000-556-0094','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(89,95,'work','+000-556-0095','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(90,96,'work','+000-556-0096','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(91,97,'work','+000-556-0097','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(92,98,'work','+000-556-0098','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(93,99,'work','+000-556-0099','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(94,100,'work','+000-556-0100','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(95,101,'work','+000-556-0101','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(96,102,'work','+000-556-0102','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(97,103,'work','+000-556-0103','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(98,104,'work','+000-556-0104','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(99,105,'work','+000-556-0105','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(100,106,'work','+000-556-0106','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(101,107,'work','+000-556-0107','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(102,108,'work','+000-556-0108','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(103,109,'work','+000-556-0109','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(104,110,'work','+000-556-0110','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(105,111,'work','+000-556-0111','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(106,112,'work','+000-556-0112','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(107,113,'work','+000-556-0113','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(108,114,'work','+000-556-0114','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(109,115,'work','+000-556-0115','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(110,116,'work','+000-556-0116','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(111,117,'work','+000-556-0117','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(112,118,'work','+000-556-0118','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(113,119,'work','+000-556-0119','2025-01-01',NULL);
INSERT INTO "phone_numbers" VALUES(114,120,'work','+000-556-0120','2025-01-01',NULL);
CREATE TABLE post_comments (
  comment_id INTEGER PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES social_posts(post_id),
  profile_id INTEGER NOT NULL REFERENCES social_profiles(profile_id),
  commented_at DATETIME NOT NULL,
  comment_text TEXT NOT NULL
);
INSERT INTO "post_comments" VALUES(1,1,3,'2025-02-14 12:00:00','Please keep the original notice and its timestamp.');
INSERT INTO "post_comments" VALUES(2,3,5,'2025-03-02 09:30:00','I saw the same phrase on another platform.');
INSERT INTO "post_comments" VALUES(3,3,6,'2025-03-02 10:00:00','The wording is similar, but the authorship is not established.');
INSERT INTO "post_comments" VALUES(4,6,15,'2025-03-04 14:10:00','That conference was a year earlier.');
INSERT INTO "post_comments" VALUES(5,9,17,'2025-04-05 09:30:00','The invoice references are not the payment IDs.');
INSERT INTO "post_comments" VALUES(6,10,11,'2025-04-23 13:00:00','One profile has a verified employment link.');
INSERT INTO "post_comments" VALUES(7,11,12,'2025-05-12 16:30:00','The custody sheet confirms read-only access.');
INSERT INTO "post_comments" VALUES(8,12,18,'2025-05-29 08:20:00','I have a calendar note with a different date.');
INSERT INTO "post_comments" VALUES(9,13,19,'2025-05-30 09:20:00','The calendar copy was created after the meeting.');
INSERT INTO "post_comments" VALUES(10,14,20,'2025-06-17 11:00:00','Exactly. Check the contract dates.');
INSERT INTO "post_comments" VALUES(11,15,16,'2025-07-03 15:00:00','The archive page number matches the registry index.');
INSERT INTO "post_comments" VALUES(12,16,3,'2025-07-04 11:30:00','That account repeated a screenshot; it did not create the original.');
INSERT INTO "post_comments" VALUES(13,17,10,'2025-08-02 10:30:00','The early timestamp is independently preserved.');
INSERT INTO "post_comments" VALUES(14,18,21,'2025-08-05 13:00:00','The initials need a second source before attribution.');
INSERT INTO "post_comments" VALUES(15,21,7,'2025-03-07 17:30:00','The records show you were an adviser, not a founder.');
INSERT INTO "post_comments" VALUES(16,22,6,'2025-03-08 18:30:00','That statement is consistent with the contract.');
INSERT INTO "post_comments" VALUES(17,23,13,'2025-06-18 14:30:00','The project register does not list you as its originator.');
INSERT INTO "post_comments" VALUES(18,24,10,'2025-04-10 10:00:00','The audit confirms a separate work order.');
INSERT INTO "post_comments" VALUES(19,25,105,'2025-02-15 10:41:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(20,26,36,'2025-03-26 11:39:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(21,27,42,'2025-05-13 14:42:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(22,28,45,'2025-07-19 16:05:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(23,29,59,'2025-03-16 16:15:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(24,30,56,'2025-05-18 13:48:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(25,31,107,'2025-09-21 08:03:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(26,32,69,'2025-03-17 12:00:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(27,33,28,'2025-03-25 16:41:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(28,34,71,'2025-06-28 16:43:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(29,35,48,'2025-09-30 11:36:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(30,36,102,'2025-03-11 16:57:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(31,37,59,'2025-09-10 15:54:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(32,38,95,'2025-02-23 17:22:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(33,39,112,'2025-03-03 10:24:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(34,40,107,'2025-09-14 10:15:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(35,41,42,'2025-04-02 18:18:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(36,42,105,'2025-07-07 12:54:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(37,43,24,'2025-07-28 08:40:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(38,44,55,'2025-07-24 14:29:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(39,45,108,'2025-03-20 12:22:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(40,46,72,'2025-10-06 15:22:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(41,47,86,'2025-04-28 10:44:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(42,48,82,'2025-07-31 15:48:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(43,49,93,'2025-08-29 18:31:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(44,50,74,'2025-07-07 17:56:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(45,51,76,'2025-09-21 17:59:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(46,52,99,'2025-08-04 09:13:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(47,53,41,'2025-08-28 17:10:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(48,54,103,'2025-07-26 12:37:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(49,55,64,'2025-08-06 14:12:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(50,56,92,'2025-05-20 17:36:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(51,57,42,'2025-08-31 15:49:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(52,58,94,'2025-02-24 10:28:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(53,59,56,'2025-02-18 12:24:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(54,60,27,'2025-08-13 10:21:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(55,61,26,'2025-04-15 15:53:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(56,62,30,'2025-05-28 10:53:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(57,63,49,'2025-04-22 15:05:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(58,64,99,'2025-05-17 16:01:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(59,65,26,'2025-04-16 16:48:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(60,66,82,'2025-08-01 14:54:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(61,67,90,'2025-05-15 18:39:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(62,68,37,'2025-02-21 12:17:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(63,69,69,'2025-04-03 11:20:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(64,70,79,'2025-07-16 17:54:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(65,71,38,'2025-07-01 18:20:00','Hope it went smoothly.');
INSERT INTO "post_comments" VALUES(66,72,34,'2025-07-09 16:46:00','Hope it went smoothly.');
CREATE TABLE projects (
  project_id INTEGER PRIMARY KEY,
  project_code TEXT NOT NULL UNIQUE,
  project_name TEXT NOT NULL,
  category TEXT NOT NULL,
  opened_on DATE NOT NULL,
  closed_on DATE,
  status TEXT NOT NULL,
  summary TEXT NOT NULL
);
INSERT INTO "projects" VALUES(1,'PRJ-101','Blue Ledger','records incident','2025-02-14','2025-02-20','closed','Opening incident involving a fictional archive service.');
INSERT INTO "projects" VALUES(2,'PRJ-102','Echo Feed','public narrative','2025-03-02','2025-03-12','closed','Overlapping posts and commentary.');
INSERT INTO "projects" VALUES(3,'PRJ-103','Quiet Bell','communications review','2025-03-09','2025-03-19','closed','A review of call metadata and witness chronology.');
INSERT INTO "projects" VALUES(4,'PRJ-104','Paper Lantern','document review','2025-03-18','2025-03-25','closed','An ambiguous abbreviation in a document set.');
INSERT INTO "projects" VALUES(5,'PRJ-105','Mirror Invoice','financial records review','2025-04-04','2025-04-18','closed','A comparison of fictional invoices and payments.');
INSERT INTO "projects" VALUES(6,'PRJ-106','Glass Orchard','identity comparison','2025-04-22','2025-05-03','closed','A set of aliases and online profiles.');
INSERT INTO "projects" VALUES(7,'PRJ-107','Archive Window','archive audit','2025-05-12','2025-05-19','closed','Administrative access logs and custody notes.');
INSERT INTO "projects" VALUES(8,'PRJ-108','Last Witness','witness review','2025-05-28','2025-06-05','closed','Contradictory statements and dated events.');
INSERT INTO "projects" VALUES(9,'PRJ-109','Quiet Partner','company mapping','2025-06-16','2025-06-29','closed','Corporate relationships and employment history.');
INSERT INTO "projects" VALUES(10,'PRJ-110','Name in Margin','document attribution','2025-07-03','2025-07-18','closed','A verified group-name reference requiring corroboration.');
INSERT INTO "projects" VALUES(11,'PRJ-111','First Footprint','historical reconstruction','2025-08-01','2025-08-25','closed','Early records and competing founder candidates.');
INSERT INTO "projects" VALUES(12,'PRJ-112','Final Attribution','final review','2025-09-10',NULL,'open','Final evidence synthesis.');
INSERT INTO "projects" VALUES(13,'PRJ-500','Amber Index 1','routine operations','2025-02-14','2025-03-06','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(14,'PRJ-501','Quiet Index 2','routine operations','2025-03-25','2025-04-14','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(15,'PRJ-502','Slate Harbor 3','routine operations','2025-05-12','2025-06-01','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(16,'PRJ-503','Green Index 4','routine operations','2025-07-18','2025-08-07','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(17,'PRJ-504','Slate Harbor 5','routine operations','2025-03-15','2025-04-04','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(18,'PRJ-505','Quiet Index 6','routine operations','2025-05-17','2025-06-06','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(19,'PRJ-506','Slate Lantern 7','routine operations','2025-09-20','2025-10-10','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(20,'PRJ-507','Amber Lantern 8','routine operations','2025-03-16','2025-04-05','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(21,'PRJ-508','Amber Harbor 9','routine operations','2025-03-24','2025-04-13','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(22,'PRJ-509','Amber Harbor 10','routine operations','2025-06-27','2025-07-17','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(23,'PRJ-510','Amber Index 11','routine operations','2025-09-29','2025-10-19','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(24,'PRJ-511','Amber Lantern 12','routine operations','2025-03-10','2025-03-30','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(25,'PRJ-512','Slate Index 13','routine operations','2025-09-09','2025-09-29','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(26,'PRJ-513','Quiet Lantern 14','routine operations','2025-02-22','2025-03-14','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(27,'PRJ-514','Green Lantern 15','routine operations','2025-03-02','2025-03-22','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(28,'PRJ-515','Slate Lantern 16','routine operations','2025-09-13','2025-10-03','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(29,'PRJ-516','Quiet Lantern 17','routine operations','2025-04-01','2025-04-21','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(30,'PRJ-517','Green Index 18','routine operations','2025-07-06','2025-07-26','closed','Scheduled quarterly audit.');
INSERT INTO "projects" VALUES(31,'PRJ-518','Amber Harbor 19','routine operations','2025-07-27','2025-08-16','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(32,'PRJ-519','Green Index 20','routine operations','2025-07-23','2025-08-12','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(33,'PRJ-520','Green Index 21','routine operations','2025-03-19','2025-04-08','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(34,'PRJ-521','Quiet Lantern 22','routine operations','2025-10-05','2025-10-25','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(35,'PRJ-522','Quiet Lantern 23','routine operations','2025-04-27','2025-05-17','closed','Scheduled quarterly audit.');
INSERT INTO "projects" VALUES(36,'PRJ-523','Slate Lantern 24','routine operations','2025-07-30','2025-08-19','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(37,'PRJ-524','Quiet Index 25','routine operations','2025-08-28','2025-09-17','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(38,'PRJ-525','Green Lantern 26','routine operations','2025-07-06','2025-07-26','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(39,'PRJ-526','Slate Lantern 27','routine operations','2025-09-20','2025-10-10','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(40,'PRJ-527','Quiet Harbor 28','routine operations','2025-08-03','2025-08-23','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(41,'PRJ-528','Slate Harbor 29','routine operations','2025-08-27','2025-09-16','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(42,'PRJ-529','Slate Index 30','routine operations','2025-07-25','2025-08-14','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(43,'PRJ-530','Amber Lantern 31','routine operations','2025-08-05','2025-08-25','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(44,'PRJ-531','Slate Lantern 32','routine operations','2025-05-19','2025-06-08','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(45,'PRJ-532','Quiet Harbor 33','routine operations','2025-08-30','2025-09-19','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(46,'PRJ-533','Green Harbor 34','routine operations','2025-02-23','2025-03-15','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(47,'PRJ-534','Slate Harbor 35','routine operations','2025-02-17','2025-03-09','closed','Scheduled index cleanup.');
INSERT INTO "projects" VALUES(48,'PRJ-535','Green Harbor 36','routine operations','2025-08-12','2025-09-01','closed','Scheduled quarterly audit.');
INSERT INTO "projects" VALUES(49,'PRJ-536','Green Harbor 37','routine operations','2025-04-14','2025-05-04','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(50,'PRJ-537','Amber Index 38','routine operations','2025-05-27','2025-06-16','closed','Scheduled quarterly audit.');
INSERT INTO "projects" VALUES(51,'PRJ-538','Quiet Lantern 39','routine operations','2025-04-21','2025-05-11','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(52,'PRJ-539','Slate Lantern 40','routine operations','2025-05-16','2025-06-05','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(53,'PRJ-540','Green Lantern 41','routine operations','2025-04-15','2025-05-05','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(54,'PRJ-541','Quiet Index 42','routine operations','2025-07-31','2025-08-20','closed','Scheduled quarterly audit.');
INSERT INTO "projects" VALUES(55,'PRJ-542','Quiet Harbor 43','routine operations','2025-05-14','2025-06-03','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(56,'PRJ-543','Slate Harbor 44','routine operations','2025-02-20','2025-03-12','closed','Scheduled backup rotation.');
INSERT INTO "projects" VALUES(57,'PRJ-544','Slate Harbor 45','routine operations','2025-04-02','2025-04-22','closed','Scheduled staff training.');
INSERT INTO "projects" VALUES(58,'PRJ-545','Quiet Lantern 46','routine operations','2025-07-15','2025-08-04','closed','Scheduled catalog migration.');
INSERT INTO "projects" VALUES(59,'PRJ-546','Quiet Index 47','routine operations','2025-06-30','2025-07-20','closed','Scheduled vendor renewal.');
INSERT INTO "projects" VALUES(60,'PRJ-547','Quiet Harbor 48','routine operations','2025-07-08','2025-07-28','closed','Scheduled backup rotation.');
CREATE TABLE reports (
  report_id INTEGER PRIMARY KEY,
  case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  author_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  created_at DATETIME NOT NULL,
  report_title TEXT NOT NULL,
  finding_summary TEXT NOT NULL,
  confidence_score REAL NOT NULL CHECK (confidence_score BETWEEN 0 AND 1)
);
INSERT INTO "reports" VALUES(1,1,30,'2025-2-20 16:00:00','CASE-001 analyst report','Opening records establish the incident but do not identify a responsible group.',0.55);
INSERT INTO "reports" VALUES(2,2,10,'2025-3-12 16:00:00','CASE-002 analyst report','Repeated public phrases point to a connected discussion, not necessarily a common author.',0.62);
INSERT INTO "reports" VALUES(3,3,6,'2025-3-19 16:00:00','CASE-003 analyst report','Call metadata supports routine contacts; the leading consultant theory is cleared.',0.72);
INSERT INTO "reports" VALUES(4,4,21,'2025-3-25 16:00:00','CASE-004 analyst report','The abbreviation IB is ambiguous in this memo and cannot identify the group.',0.68);
INSERT INTO "reports" VALUES(5,5,16,'2025-4-18 16:00:00','CASE-005 analyst report','Invoice overlap is partly coincidental; a small number of vendor links remain relevant.',0.7);
INSERT INTO "reports" VALUES(6,6,10,'2025-4-29 16:00:00','CASE-006 analyst report','Alias comparison confirms a small number of mappings and rejects one false identity.',0.78);
INSERT INTO "reports" VALUES(7,7,14,'2025-5-19 16:00:00','CASE-007 analyst report','The archive event was a scheduled read-only review and is not evidence of intrusion.',0.85);
INSERT INTO "reports" VALUES(8,8,30,'2025-5-05 16:00:00','CASE-008 analyst report','The witness chronology is inconsistent; the later dated record is more reliable.',0.74);
INSERT INTO "reports" VALUES(9,9,9,'2025-6-29 16:00:00','CASE-009 analyst report','Corporate and employment overlap narrows the network but does not prove membership.',0.76);
INSERT INTO "reports" VALUES(10,10,21,'2025-7-18 16:00:00','CASE-010 analyst report','Two independent archival references preserve one group name.',0.9);
INSERT INTO "reports" VALUES(11,11,16,'2025-8-25 16:00:00','CASE-011 analyst report','Early records identify one individual as originator and map C.V. to that person.',0.97);
INSERT INTO "reports" VALUES(12,12,30,'2025-9-12 16:00:00','CASE-012 analyst report','Final review should accept only the group name and founder supported by independent records.',0.99);
CREATE TABLE social_platforms (
  platform_id INTEGER PRIMARY KEY,
  platform_name TEXT NOT NULL UNIQUE,
  platform_type TEXT NOT NULL
);
INSERT INTO "social_platforms" VALUES(1,'Faceworld','social network');
INSERT INTO "social_platforms" VALUES(2,'InstaLoop','photo-sharing network');
INSERT INTO "social_platforms" VALUES(3,'Threadline','microblog');
INSERT INTO "social_platforms" VALUES(4,'ForumSquare','discussion forum');
INSERT INTO "social_platforms" VALUES(5,'WorkNet','professional network');
INSERT INTO "social_platforms" VALUES(6,'Linkline','professional network');
INSERT INTO "social_platforms" VALUES(7,'Boardroom','forum');
INSERT INTO "social_platforms" VALUES(8,'Snapgrid','photo sharing');
CREATE TABLE social_posts (
  post_id INTEGER PRIMARY KEY,
  profile_id INTEGER NOT NULL REFERENCES social_profiles(profile_id),
  posted_at DATETIME NOT NULL,
  post_text TEXT NOT NULL,
  post_type TEXT NOT NULL,
  visibility TEXT NOT NULL
);
INSERT INTO "social_posts" VALUES(1,1,'2025-02-14 11:20:00','Our shared archive has been unavailable this morning. We are waiting for a verified update.','status','public');
INSERT INTO "social_posts" VALUES(2,3,'2025-02-15 08:10:00','Three unrelated reports may not be unrelated after all. I am checking dates, not rumours.','commentary','public');
INSERT INTO "social_posts" VALUES(3,4,'2025-03-02 09:05:00','The same phrase appeared on two different boards overnight: “the ledger remembers”.','observation','public');
INSERT INTO "social_posts" VALUES(4,5,'2025-03-02 09:18:00','Please preserve original timestamps before reposting claims.','advice','public');
INSERT INTO "social_posts" VALUES(5,7,'2025-03-03 10:00:00','A name in a screenshot is not proof of who wrote it.','commentary','public');
INSERT INTO "social_posts" VALUES(6,6,'2025-03-04 13:45:00','People keep repeating my old conference remarks without the date.','statement','public');
INSERT INTO "social_posts" VALUES(7,8,'2023-06-14 14:00:00','A small research circle is beginning a long-term records project.','status','limited');
INSERT INTO "social_posts" VALUES(8,9,'2023-07-02 15:30:00','Keep the first registry copy with its original date.','status','limited');
INSERT INTO "social_posts" VALUES(9,10,'2025-04-05 09:00:00','Invoice numbers can look alike even when the payments are unrelated.','commentary','public');
INSERT INTO "social_posts" VALUES(10,11,'2025-04-23 12:15:00','Three usernames, two confirmed people, one identity still unresolved.','observation','public');
INSERT INTO "social_posts" VALUES(11,12,'2025-05-12 16:10:00','The archive visit was scheduled and logged as read-only.','statement','public');
INSERT INTO "social_posts" VALUES(12,15,'2025-05-29 08:00:00','I was at the meeting. The date in the first note is wrong.','claim','public');
INSERT INTO "social_posts" VALUES(13,18,'2025-05-30 09:10:00','The meeting was on the nineteenth, not the seventeenth.','claim','public');
INSERT INTO "social_posts" VALUES(14,13,'2025-06-17 10:25:00','A shared supplier is not the same thing as a shared organization.','commentary','public');
INSERT INTO "social_posts" VALUES(15,14,'2025-07-03 14:40:00','The archive copy includes the word NullCourier in a handwritten index.','observation','public');
INSERT INTO "social_posts" VALUES(16,22,'2025-07-04 11:05:00','A repost of a name does not establish that the account belongs to the group.','commentary','public');
INSERT INTO "social_posts" VALUES(17,8,'2025-08-02 10:00:00','The registry date is earlier than the public claims made later that year.','observation','public');
INSERT INTO "social_posts" VALUES(18,5,'2025-08-05 12:30:00','C.V. appears in an early record; the question is whether it can be independently resolved.','commentary','public');
INSERT INTO "social_posts" VALUES(19,21,'2025-09-10 09:00:00','The case archive is ready for a final source review.','status','public');
INSERT INTO "social_posts" VALUES(20,2,'2025-09-11 08:00:00','Do not confuse a plausible story with a documented conclusion.','commentary','public');
INSERT INTO "social_posts" VALUES(21,6,'2025-03-07 17:00:00','A consultant says he was in charge, but the dated papers do not show that.','commentary','public');
INSERT INTO "social_posts" VALUES(22,7,'2025-03-08 18:00:00','Our agency handled only communications and public notices.','statement','public');
INSERT INTO "social_posts" VALUES(23,15,'2025-06-18 14:00:00','I know people who know the people. That does not make me the organizer.','statement','public');
INSERT INTO "social_posts" VALUES(24,16,'2025-04-10 09:30:00','The Greyline invoice belongs to a separate logistics job.','correction','public');
INSERT INTO "social_posts" VALUES(25,69,'2025-02-14 08:35:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(26,31,'2025-03-25 18:50:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(27,38,'2025-05-12 11:27:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(28,81,'2025-07-18 13:49:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(29,85,'2025-03-15 12:39:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(30,44,'2025-05-17 10:23:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(31,97,'2025-09-20 18:02:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(32,49,'2025-03-16 14:51:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(33,23,'2025-03-24 17:41:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(34,23,'2025-06-27 12:40:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(35,53,'2025-09-29 08:27:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(36,36,'2025-03-10 11:52:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(37,103,'2025-09-09 17:32:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(38,91,'2025-02-22 10:31:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(39,85,'2025-03-02 16:32:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(40,80,'2025-09-13 17:09:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(41,72,'2025-04-01 11:32:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(42,98,'2025-07-06 18:10:00','Long day of quarterly audit. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(43,64,'2025-07-27 15:32:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(44,30,'2025-07-23 16:14:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(45,68,'2025-03-19 08:51:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(46,61,'2025-10-05 11:11:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(47,48,'2025-04-27 15:57:00','Long day of quarterly audit. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(48,60,'2025-07-30 16:30:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(49,90,'2025-08-28 13:13:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(50,29,'2025-07-06 18:44:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(51,27,'2025-09-20 17:41:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(52,72,'2025-08-03 18:07:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(53,111,'2025-08-27 12:19:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(54,43,'2025-07-25 10:38:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(55,23,'2025-08-05 16:31:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(56,81,'2025-05-19 12:23:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(57,33,'2025-08-30 14:06:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(58,27,'2025-02-23 16:25:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(59,29,'2025-02-17 13:23:00','Long day of index cleanup. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(60,47,'2025-08-12 18:23:00','Long day of quarterly audit. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(61,42,'2025-04-14 11:35:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(62,43,'2025-05-27 17:11:00','Long day of quarterly audit. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(63,45,'2025-04-21 18:55:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(64,96,'2025-05-16 15:28:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(65,94,'2025-04-15 15:37:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(66,96,'2025-07-31 13:52:00','Long day of quarterly audit. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(67,36,'2025-05-14 17:17:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(68,59,'2025-02-20 14:36:00','Long day of backup rotation. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(69,93,'2025-04-02 13:10:00','Long day of staff training. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(70,67,'2025-07-15 11:39:00','Long day of catalog migration. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(71,97,'2025-06-30 17:24:00','Long day of vendor renewal. Coffee needed.','status','public');
INSERT INTO "social_posts" VALUES(72,52,'2025-07-08 14:33:00','Long day of backup rotation. Coffee needed.','status','public');
CREATE TABLE social_profiles (
  profile_id INTEGER PRIMARY KEY,
  platform_id INTEGER NOT NULL REFERENCES social_platforms(platform_id),
  person_id INTEGER REFERENCES persons(person_id),
  username TEXT NOT NULL,
  created_on DATE,
  profile_status TEXT NOT NULL,
  notes TEXT,
  UNIQUE(platform_id, username)
);
INSERT INTO "social_profiles" VALUES(1,1,8,'ava_lin_public','2024-06-20','active','Victim public profile.');
INSERT INTO "social_profiles" VALUES(2,2,8,'ava.lin.notes','2024-07-01','active','Second public profile.');
INSERT INTO "social_profiles" VALUES(3,3,6,'lensandline','2024-03-10','active','Journalist profile.');
INSERT INTO "social_profiles" VALUES(4,4,18,'sam_river','2024-09-09','active','Account used in the public-post comparison.');
INSERT INTO "social_profiles" VALUES(5,3,2,'mvenn','2024-02-12','active','Recurring intermediary alias.');
INSERT INTO "social_profiles" VALUES(6,4,3,'HarborGhost','2024-06-01','active','Public profile.');
INSERT INTO "social_profiles" VALUES(7,2,4,'BlueLark','2024-08-19','active','Public profile.');
INSERT INTO "social_profiles" VALUES(8,5,1,'northstar_17','2023-06-13','inactive','Early profile linked by verified records.');
INSERT INTO "social_profiles" VALUES(9,4,1,'Kestrel','2023-07-01','inactive','Alias with medium-confidence mapping.');
INSERT INTO "social_profiles" VALUES(10,1,7,'vh_finance','2024-05-14','active','Finance administrator.');
INSERT INTO "social_profiles" VALUES(11,5,10,'iris_observer','2024-09-01','active','Independent analyst.');
INSERT INTO "social_profiles" VALUES(12,1,14,'archive_juno','2024-05-09','active','Archive custodian.');
INSERT INTO "social_profiles" VALUES(13,3,19,'mira_comms','2024-10-01','active','Communications consultant.');
INSERT INTO "social_profiles" VALUES(14,2,21,'clara_records','2024-11-02','active','Records officer.');
INSERT INTO "social_profiles" VALUES(15,1,3,'ecrow_public','2024-06-01','active','Public profile.');
INSERT INTO "social_profiles" VALUES(16,4,5,'oh_records','2024-01-03','inactive','Former archive contractor.');
INSERT INTO "social_profiles" VALUES(17,5,16,'maya_audit','2024-07-22','active','Auditor profile.');
INSERT INTO "social_profiles" VALUES(18,3,17,'theogrant','2024-08-15','active','Witness profile.');
INSERT INTO "social_profiles" VALUES(19,1,22,'epike_witness','2024-11-15','active','Witness profile.');
INSERT INTO "social_profiles" VALUES(20,2,23,'robin_research','2024-12-01','active','Independent research profile.');
INSERT INTO "social_profiles" VALUES(21,4,NULL,'ledger_echo_01','2025-03-02','inactive','Unattributed reposting account.');
INSERT INTO "social_profiles" VALUES(22,3,NULL,'ib_archive_watch','2025-07-03','inactive','Unattributed account that repeats an existing group name.');
INSERT INTO "social_profiles" VALUES(23,3,31,'dario.costa31','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(24,6,32,'dario.hale32','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(25,1,33,'dario.ibarra33','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(26,5,34,'dario.lund34','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(27,3,35,'dario.novak35','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(28,4,36,'dario.quinn36','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(29,3,37,'emil.berg37','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(30,4,38,'emil.haines38','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(31,8,39,'emil.kovac39','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(32,4,40,'emil.moreau40','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(33,2,41,'emil.novak41','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(34,5,42,'emil.petrov42','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(35,5,43,'emil.sato43','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(36,1,44,'felix.berg44','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(37,8,45,'felix.costa45','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(38,2,46,'felix.hale46','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(39,4,47,'felix.novak47','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(40,8,48,'felix.quinn48','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(41,7,49,'felix.sato49','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(42,4,50,'hana.berg50','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(43,8,51,'hana.hale51','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(44,5,52,'hana.moreau52','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(45,2,53,'hana.novak53','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(46,8,54,'hana.petrov54','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(47,4,55,'hana.ruiz55','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(48,3,56,'ines.berg56','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(49,4,57,'ines.costa57','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(50,8,58,'ines.haines58','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(51,8,59,'ines.ibarra59','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(52,4,60,'ines.moreau60','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(53,6,61,'ines.petrov61','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(54,8,62,'jonas.berg62','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(55,5,63,'jonas.costa63','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(56,6,64,'jonas.lund64','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(57,1,65,'jonas.moreau65','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(58,2,66,'jonas.novak66','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(59,5,67,'lena.berg67','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(60,6,68,'lena.haines68','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(61,2,69,'lena.hale69','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(62,1,70,'lena.novak70','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(63,5,71,'lena.okafor71','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(64,7,72,'lena.ruiz72','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(65,4,73,'lena.sato73','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(66,2,74,'marek.hale74','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(67,4,75,'marek.ibarra75','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(68,5,76,'marek.kovac76','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(69,4,77,'marek.novak77','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(70,5,78,'marek.petrov78','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(71,8,79,'marek.ruiz79','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(72,2,80,'mira.berg80','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(73,1,81,'mira.lund81','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(74,5,82,'mira.novak82','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(75,4,83,'mira.ruiz83','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(76,5,84,'noor.haines84','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(77,7,85,'noor.ibarra85','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(78,5,86,'noor.moreau86','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(79,6,87,'noor.petrov87','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(80,5,88,'noor.quinn88','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(81,8,89,'oskar.berg89','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(82,3,90,'oskar.haines90','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(83,7,91,'oskar.ibarra91','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(84,1,92,'oskar.moreau92','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(85,3,93,'oskar.novak93','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(86,5,94,'oskar.okafor94','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(87,1,95,'oskar.quinn95','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(88,4,96,'priya.novak96','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(89,8,97,'priya.okafor97','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(90,8,98,'priya.quinn98','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(91,8,99,'priya.sato99','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(92,5,100,'ruben.berg100','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(93,5,101,'ruben.hale101','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(94,4,102,'ruben.ibarra102','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(95,7,103,'ruben.moreau103','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(96,3,104,'ruben.ruiz104','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(97,4,105,'sofia.costa105','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(98,6,106,'sofia.hale106','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(99,2,107,'sofia.ibarra107','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(100,8,108,'sofia.kovac108','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(101,5,109,'sofia.lund109','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(102,8,110,'sofia.quinn110','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(103,2,111,'sofia.sato111','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(104,8,112,'talia.novak112','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(105,6,113,'talia.okafor113','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(106,2,114,'talia.petrov114','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(107,6,115,'tomas.berg115','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(108,1,116,'tomas.lund116','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(109,5,117,'tomas.moreau117','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(110,2,118,'tomas.novak118','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(111,5,119,'tomas.petrov119','2025-01-05','active','Public profile.');
INSERT INTO "social_profiles" VALUES(112,6,120,'tomas.quinn120','2025-01-05','active','Public profile.');
CREATE TABLE suspects (
  suspect_id INTEGER PRIMARY KEY,
  case_id INTEGER NOT NULL REFERENCES investigation_cases(case_id),
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  suspicion_basis TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('open','cleared','unconfirmed','linked')),
  cleared_on DATE
);
INSERT INTO "suspects" VALUES(1,1,3,'Appears in a public thread; no direct case link found.','cleared','2025-03-12');
INSERT INTO "suspects" VALUES(2,1,2,'Recurring contact in a document index.','unconfirmed',NULL);
INSERT INTO "suspects" VALUES(3,2,18,'Operated one of the repeated social profiles.','open',NULL);
INSERT INTO "suspects" VALUES(4,2,4,'Public-relations role made the profile cluster appear coordinated.','cleared','2025-04-02');
INSERT INTO "suspects" VALUES(5,3,3,'Claimed ownership of a call cluster.','cleared','2025-03-19');
INSERT INTO "suspects" VALUES(6,3,2,'Repeated contact with a witness.','unconfirmed',NULL);
INSERT INTO "suspects" VALUES(7,4,19,'Prepared a memo containing the abbreviation IB.','cleared','2025-03-25');
INSERT INTO "suspects" VALUES(8,5,7,'Handled payment records.','cleared','2025-04-18');
INSERT INTO "suspects" VALUES(9,5,20,'Appears in a vendor invoice chain.','cleared','2025-04-18');
INSERT INTO "suspects" VALUES(10,6,1,'Alias and timeline overlap with early records.','linked',NULL);
INSERT INTO "suspects" VALUES(11,6,3,'Publicly claimed to be an early organizer.','cleared','2025-05-03');
INSERT INTO "suspects" VALUES(12,7,1,'Named in a read-only archive custody record.','unconfirmed',NULL);
INSERT INTO "suspects" VALUES(13,8,3,'Witness suggested his presence without dated support.','cleared','2025-06-05');
INSERT INTO "suspects" VALUES(14,9,4,'Shared vendor and company contacts.','cleared','2025-06-29');
INSERT INTO "suspects" VALUES(15,10,1,'Alias appears in two verified records.','linked',NULL);
INSERT INTO "suspects" VALUES(16,10,2,'Connected to two sources but role is not established.','unconfirmed',NULL);
INSERT INTO "suspects" VALUES(17,11,1,'Early records identify him as originator.','linked',NULL);
INSERT INTO "suspects" VALUES(18,11,3,'Later public claim conflicts with original timestamps.','cleared','2025-08-25');
INSERT INTO "suspects" VALUES(19,11,4,'Confused with a separate project author.','cleared','2025-08-25');
INSERT INTO "suspects" VALUES(20,12,1,'Final candidate supported by multiple independent records.','linked',NULL);
INSERT INTO "suspects" VALUES(21,6,56,'Was on shift during a vendor renewal.','cleared','2025-02-19');
INSERT INTO "suspects" VALUES(22,7,80,'Was on shift during a vendor renewal.','cleared','2025-03-30');
INSERT INTO "suspects" VALUES(23,11,62,'Was on shift during a index cleanup.','cleared','2025-05-17');
INSERT INTO "suspects" VALUES(24,11,91,'Was on shift during a vendor renewal.','cleared','2025-07-23');
INSERT INTO "suspects" VALUES(25,3,52,'Was on shift during a index cleanup.','cleared','2025-03-20');
INSERT INTO "suspects" VALUES(26,12,45,'Was on shift during a staff training.','cleared','2025-05-22');
INSERT INTO "suspects" VALUES(27,6,71,'Was on shift during a index cleanup.','cleared','2025-09-25');
INSERT INTO "suspects" VALUES(28,11,110,'Was on shift during a vendor renewal.','cleared','2025-03-21');
INSERT INTO "suspects" VALUES(29,11,38,'Was on shift during a staff training.','cleared','2025-03-29');
INSERT INTO "suspects" VALUES(30,2,86,'Was on shift during a index cleanup.','cleared','2025-07-02');
INSERT INTO "suspects" VALUES(31,8,51,'Was on shift during a index cleanup.','cleared','2025-10-04');
INSERT INTO "suspects" VALUES(32,2,51,'Was on shift during a backup rotation.','cleared','2025-03-15');
INSERT INTO "suspects" VALUES(33,5,92,'Was on shift during a catalog migration.','cleared','2025-09-14');
INSERT INTO "suspects" VALUES(34,1,58,'Was on shift during a index cleanup.','cleared','2025-02-27');
INSERT INTO "suspects" VALUES(35,1,102,'Was on shift during a catalog migration.','cleared','2025-03-07');
INSERT INTO "suspects" VALUES(36,11,101,'Was on shift during a index cleanup.','cleared','2025-09-18');
INSERT INTO "suspects" VALUES(37,8,49,'Was on shift during a backup rotation.','cleared','2025-04-06');
INSERT INTO "suspects" VALUES(38,7,84,'Was on shift during a quarterly audit.','cleared','2025-07-11');
INSERT INTO "suspects" VALUES(39,2,80,'Was on shift during a vendor renewal.','cleared','2025-08-01');
INSERT INTO "suspects" VALUES(40,5,66,'Was on shift during a vendor renewal.','cleared','2025-07-28');
INSERT INTO "suspects" VALUES(41,11,112,'Was on shift during a vendor renewal.','cleared','2025-03-24');
INSERT INTO "suspects" VALUES(42,5,38,'Was on shift during a catalog migration.','cleared','2025-10-10');
INSERT INTO "suspects" VALUES(43,3,119,'Was on shift during a quarterly audit.','cleared','2025-05-02');
INSERT INTO "suspects" VALUES(44,1,78,'Was on shift during a vendor renewal.','cleared','2025-08-04');
INSERT INTO "suspects" VALUES(45,7,57,'Was on shift during a backup rotation.','cleared','2025-09-02');
INSERT INTO "suspects" VALUES(46,9,69,'Was on shift during a catalog migration.','cleared','2025-07-11');
INSERT INTO "suspects" VALUES(47,3,43,'Was on shift during a index cleanup.','cleared','2025-09-25');
INSERT INTO "suspects" VALUES(48,11,106,'Was on shift during a index cleanup.','cleared','2025-08-08');
INSERT INTO "suspects" VALUES(49,1,41,'Was on shift during a backup rotation.','cleared','2025-09-01');
INSERT INTO "suspects" VALUES(50,12,84,'Was on shift during a vendor renewal.','cleared','2025-07-30');
INSERT INTO "suspects" VALUES(51,11,64,'Was on shift during a backup rotation.','cleared','2025-08-10');
INSERT INTO "suspects" VALUES(52,4,42,'Was on shift during a staff training.','cleared','2025-05-24');
INSERT INTO "suspects" VALUES(53,8,71,'Was on shift during a staff training.','cleared','2025-09-04');
INSERT INTO "suspects" VALUES(54,10,78,'Was on shift during a index cleanup.','cleared','2025-02-28');
INSERT INTO "suspects" VALUES(55,10,96,'Was on shift during a index cleanup.','cleared','2025-02-22');
INSERT INTO "suspects" VALUES(56,8,51,'Was on shift during a quarterly audit.','cleared','2025-08-17');
INSERT INTO "suspects" VALUES(57,2,65,'Was on shift during a staff training.','cleared','2025-04-19');
INSERT INTO "suspects" VALUES(58,6,68,'Was on shift during a quarterly audit.','cleared','2025-06-01');
INSERT INTO "suspects" VALUES(59,1,48,'Was on shift during a staff training.','cleared','2025-04-26');
INSERT INTO "suspects" VALUES(60,7,31,'Was on shift during a backup rotation.','cleared','2025-05-21');
INSERT INTO "suspects" VALUES(61,2,33,'Was on shift during a catalog migration.','cleared','2025-04-20');
INSERT INTO "suspects" VALUES(62,4,81,'Was on shift during a quarterly audit.','cleared','2025-08-05');
INSERT INTO "suspects" VALUES(63,11,54,'Was on shift during a catalog migration.','cleared','2025-05-19');
INSERT INTO "suspects" VALUES(64,8,70,'Was on shift during a backup rotation.','cleared','2025-02-25');
INSERT INTO "suspects" VALUES(65,9,89,'Was on shift during a staff training.','cleared','2025-04-07');
INSERT INTO "suspects" VALUES(66,7,115,'Was on shift during a catalog migration.','cleared','2025-07-20');
INSERT INTO "suspects" VALUES(67,6,94,'Was on shift during a vendor renewal.','cleared','2025-07-05');
INSERT INTO "suspects" VALUES(68,5,73,'Was on shift during a backup rotation.','cleared','2025-07-13');
CREATE TABLE transactions (
  transaction_id INTEGER PRIMARY KEY,
  source_account_id INTEGER NOT NULL REFERENCES bank_accounts(account_id),
  target_account_id INTEGER NOT NULL REFERENCES bank_accounts(account_id),
  transaction_at DATETIME NOT NULL,
  amount REAL NOT NULL CHECK (amount >= 0),
  currency TEXT NOT NULL,
  memo TEXT NOT NULL,
  transaction_status TEXT NOT NULL
);
INSERT INTO "transactions" VALUES(1,2,1,'2025-04-04 09:00:00',4200.0,'USD','Quarterly records review','settled');
INSERT INTO "transactions" VALUES(2,1,6,'2025-04-05 10:00:00',4200.0,'USD','Archive service settlement','settled');
INSERT INTO "transactions" VALUES(3,3,4,'2025-04-06 11:00:00',1850.0,'CAD','Logistics support','settled');
INSERT INTO "transactions" VALUES(4,4,3,'2025-04-07 12:00:00',1850.0,'CAD','Logistics support reversal','reversed');
INSERT INTO "transactions" VALUES(5,5,2,'2025-04-08 13:00:00',900.0,'USD','Data review service','settled');
INSERT INTO "transactions" VALUES(6,9,11,'2025-04-09 14:00:00',1200.0,'USD','Media services','settled');
INSERT INTO "transactions" VALUES(7,6,10,'2025-04-10 15:00:00',700.0,'EUR','Archive storage','settled');
INSERT INTO "transactions" VALUES(8,8,12,'2025-04-11 16:00:00',650.0,'EUR','Research records','settled');
INSERT INTO "transactions" VALUES(9,13,8,'2023-06-15 10:00:00',250.0,'USD','Historical records deposit','settled');
INSERT INTO "transactions" VALUES(10,8,13,'2023-06-20 10:00:00',250.0,'USD','Historical deposit refund','settled');
INSERT INTO "transactions" VALUES(11,10,2,'2025-06-01 12:00:00',500.0,'EUR','Audit service','settled');
INSERT INTO "transactions" VALUES(12,2,10,'2025-06-02 12:00:00',500.0,'EUR','Audit service credit','settled');
INSERT INTO "transactions" VALUES(13,7,5,'2025-07-01 10:00:00',3000.0,'CAD','Research consulting','settled');
INSERT INTO "transactions" VALUES(14,5,7,'2025-07-02 10:00:00',3000.0,'USD','Duplicate reference correction','reversed');
INSERT INTO "transactions" VALUES(15,14,9,'2025-02-01 09:00:00',1100.0,'GBP','Unrelated public communications invoice','settled');
INSERT INTO "transactions" VALUES(16,118,112,'2025-02-14 10:09:00',1858.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(17,112,115,'2025-03-25 11:02:00',3509.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(18,112,107,'2025-05-12 17:31:00',2815.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(19,109,108,'2025-07-18 08:54:00',1548.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(20,113,108,'2025-03-15 18:59:00',2580.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(21,107,117,'2025-05-17 12:52:00',2354.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(22,106,107,'2025-09-20 16:14:00',691.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(23,111,110,'2025-03-16 17:59:00',3916.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(24,106,118,'2025-03-24 12:40:00',1053.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(25,120,108,'2025-06-27 09:56:00',798.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(26,116,112,'2025-09-29 17:58:00',1425.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(27,110,106,'2025-03-10 09:02:00',250.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(28,110,109,'2025-09-09 16:49:00',1286.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(29,108,115,'2025-02-22 11:31:00',1866.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(30,116,117,'2025-03-02 13:37:00',1723.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(31,116,111,'2025-09-13 11:16:00',1877.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(32,115,119,'2025-04-01 08:47:00',883.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(33,113,111,'2025-07-06 16:43:00',1939.0,'USD','Quarterly Audit','settled');
INSERT INTO "transactions" VALUES(34,109,107,'2025-07-27 14:32:00',2305.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(35,118,107,'2025-07-23 15:41:00',387.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(36,120,115,'2025-03-19 17:40:00',3274.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(37,116,110,'2025-10-05 18:57:00',2673.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(38,122,108,'2025-04-27 10:53:00',2829.0,'USD','Quarterly Audit','settled');
INSERT INTO "transactions" VALUES(39,119,108,'2025-07-30 13:06:00',2689.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(40,119,116,'2025-08-28 08:25:00',1110.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(41,106,107,'2025-07-06 18:48:00',3446.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(42,106,117,'2025-09-20 14:36:00',3301.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(43,110,121,'2025-08-03 15:46:00',2327.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(44,123,121,'2025-08-27 15:43:00',2822.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(45,118,120,'2025-07-25 17:49:00',3293.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(46,119,111,'2025-08-05 11:59:00',1261.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(47,117,108,'2025-05-19 15:23:00',1710.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(48,106,117,'2025-08-30 13:12:00',2207.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(49,120,121,'2025-02-23 12:22:00',3614.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(50,121,107,'2025-02-17 10:58:00',673.0,'USD','Index Cleanup','settled');
INSERT INTO "transactions" VALUES(51,108,117,'2025-08-12 15:55:00',3267.0,'USD','Quarterly Audit','settled');
INSERT INTO "transactions" VALUES(52,115,116,'2025-04-14 12:15:00',1147.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(53,106,120,'2025-05-27 09:56:00',2172.0,'USD','Quarterly Audit','settled');
INSERT INTO "transactions" VALUES(54,112,115,'2025-04-21 10:36:00',121.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(55,122,120,'2025-05-16 11:39:00',574.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(56,112,114,'2025-04-15 16:37:00',3509.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(57,106,118,'2025-07-31 11:55:00',2525.0,'USD','Quarterly Audit','settled');
INSERT INTO "transactions" VALUES(58,116,119,'2025-05-14 12:07:00',2147.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(59,111,109,'2025-02-20 17:44:00',2514.0,'USD','Backup Rotation','settled');
INSERT INTO "transactions" VALUES(60,115,121,'2025-04-02 12:03:00',3433.0,'USD','Staff Training','settled');
INSERT INTO "transactions" VALUES(61,122,118,'2025-07-15 14:55:00',1530.0,'USD','Catalog Migration','settled');
INSERT INTO "transactions" VALUES(62,110,119,'2025-06-30 16:19:00',3654.0,'USD','Vendor Renewal','settled');
INSERT INTO "transactions" VALUES(63,113,116,'2025-07-08 15:00:00',1826.0,'USD','Backup Rotation','settled');
CREATE TABLE usernames (
  username_id INTEGER PRIMARY KEY,
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  platform_id INTEGER REFERENCES social_platforms(platform_id),
  username TEXT NOT NULL,
  first_seen DATE,
  last_seen DATE,
  UNIQUE(platform_id, username)
);
INSERT INTO "usernames" VALUES(1,1,5,'northstar_17','2023-06-13','2025-09-01');
INSERT INTO "usernames" VALUES(2,1,4,'Kestrel','2023-07-01','2025-05-16');
INSERT INTO "usernames" VALUES(3,2,3,'mvenn','2024-02-12','2025-09-02');
INSERT INTO "usernames" VALUES(4,3,4,'HarborGhost','2024-06-01','2025-06-01');
INSERT INTO "usernames" VALUES(5,4,2,'BlueLark','2024-08-19','2025-07-01');
INSERT INTO "usernames" VALUES(6,18,4,'sam_river','2024-09-09','2025-08-01');
INSERT INTO "usernames" VALUES(7,6,3,'lensandline','2024-03-10','2025-09-01');
INSERT INTO "usernames" VALUES(8,14,1,'archive_juno','2024-05-09','2025-08-01');
INSERT INTO "usernames" VALUES(9,10,5,'iris_observer','2024-09-01','2025-09-01');
INSERT INTO "usernames" VALUES(10,7,1,'vh_finance','2024-05-14','2025-08-01');
INSERT INTO "usernames" VALUES(11,1,5,'C.V.','2023-06-13','2025-08-20');
INSERT INTO "usernames" VALUES(12,31,3,'dario.costa31','2025-01-05','2025-09-12');
INSERT INTO "usernames" VALUES(13,32,6,'dario.hale32','2025-01-05','2025-07-31');
INSERT INTO "usernames" VALUES(14,33,1,'dario.ibarra33','2025-01-05','2025-10-09');
INSERT INTO "usernames" VALUES(15,34,5,'dario.lund34','2025-01-05','2025-08-04');
INSERT INTO "usernames" VALUES(16,35,3,'dario.novak35','2025-01-05','2025-07-25');
INSERT INTO "usernames" VALUES(17,36,4,'dario.quinn36','2025-01-05','2025-08-28');
INSERT INTO "usernames" VALUES(18,37,3,'emil.berg37','2025-01-05','2025-08-23');
INSERT INTO "usernames" VALUES(19,38,4,'emil.haines38','2025-01-05','2025-09-23');
INSERT INTO "usernames" VALUES(20,39,8,'emil.kovac39','2025-01-05','2025-09-27');
INSERT INTO "usernames" VALUES(21,40,4,'emil.moreau40','2025-01-05','2025-10-18');
INSERT INTO "usernames" VALUES(22,41,2,'emil.novak41','2025-01-05','2025-10-08');
INSERT INTO "usernames" VALUES(23,42,5,'emil.petrov42','2025-01-05','2025-10-04');
INSERT INTO "usernames" VALUES(24,43,5,'emil.sato43','2025-01-05','2025-09-15');
INSERT INTO "usernames" VALUES(25,44,1,'felix.berg44','2025-01-05','2025-08-28');
INSERT INTO "usernames" VALUES(26,45,8,'felix.costa45','2025-01-05','2025-08-24');
INSERT INTO "usernames" VALUES(27,46,2,'felix.hale46','2025-01-05','2025-08-07');
INSERT INTO "usernames" VALUES(28,47,4,'felix.novak47','2025-01-05','2025-07-30');
INSERT INTO "usernames" VALUES(29,48,8,'felix.quinn48','2025-01-05','2025-08-08');
INSERT INTO "usernames" VALUES(30,49,7,'felix.sato49','2025-01-05','2025-10-21');
INSERT INTO "usernames" VALUES(31,50,4,'hana.berg50','2025-01-05','2025-07-30');
INSERT INTO "usernames" VALUES(32,51,8,'hana.hale51','2025-01-05','2025-09-29');
INSERT INTO "usernames" VALUES(33,52,5,'hana.moreau52','2025-01-05','2025-07-20');
INSERT INTO "usernames" VALUES(34,53,2,'hana.novak53','2025-01-05','2025-10-23');
INSERT INTO "usernames" VALUES(35,54,8,'hana.petrov54','2025-01-05','2025-09-21');
INSERT INTO "usernames" VALUES(36,55,4,'hana.ruiz55','2025-01-05','2025-07-29');
INSERT INTO "usernames" VALUES(37,56,3,'ines.berg56','2025-01-05','2025-07-21');
INSERT INTO "usernames" VALUES(38,57,4,'ines.costa57','2025-01-05','2025-10-14');
INSERT INTO "usernames" VALUES(39,58,8,'ines.haines58','2025-01-05','2025-10-26');
INSERT INTO "usernames" VALUES(40,59,8,'ines.ibarra59','2025-01-05','2025-07-22');
INSERT INTO "usernames" VALUES(41,60,4,'ines.moreau60','2025-01-05','2025-08-15');
INSERT INTO "usernames" VALUES(42,61,6,'ines.petrov61','2025-01-05','2025-08-05');
INSERT INTO "usernames" VALUES(43,62,8,'jonas.berg62','2025-01-05','2025-09-08');
INSERT INTO "usernames" VALUES(44,63,5,'jonas.costa63','2025-01-05','2025-10-21');
INSERT INTO "usernames" VALUES(45,64,6,'jonas.lund64','2025-01-05','2025-07-20');
INSERT INTO "usernames" VALUES(46,65,1,'jonas.moreau65','2025-01-05','2025-10-22');
INSERT INTO "usernames" VALUES(47,66,2,'jonas.novak66','2025-01-05','2025-09-04');
INSERT INTO "usernames" VALUES(48,67,5,'lena.berg67','2025-01-05','2025-10-09');
INSERT INTO "usernames" VALUES(49,68,6,'lena.haines68','2025-01-05','2025-10-28');
INSERT INTO "usernames" VALUES(50,69,2,'lena.hale69','2025-01-05','2025-07-26');
INSERT INTO "usernames" VALUES(51,70,1,'lena.novak70','2025-01-05','2025-09-28');
INSERT INTO "usernames" VALUES(52,71,5,'lena.okafor71','2025-01-05','2025-10-22');
INSERT INTO "usernames" VALUES(53,72,7,'lena.ruiz72','2025-01-05','2025-08-04');
INSERT INTO "usernames" VALUES(54,73,4,'lena.sato73','2025-01-05','2025-09-15');
INSERT INTO "usernames" VALUES(55,74,2,'marek.hale74','2025-01-05','2025-08-11');
INSERT INTO "usernames" VALUES(56,75,4,'marek.ibarra75','2025-01-05','2025-07-22');
INSERT INTO "usernames" VALUES(57,76,5,'marek.kovac76','2025-01-05','2025-09-01');
INSERT INTO "usernames" VALUES(58,77,4,'marek.novak77','2025-01-05','2025-07-31');
INSERT INTO "usernames" VALUES(59,78,5,'marek.petrov78','2025-01-05','2025-07-22');
INSERT INTO "usernames" VALUES(60,79,8,'marek.ruiz79','2025-01-05','2025-07-20');
INSERT INTO "usernames" VALUES(61,80,2,'mira.berg80','2025-01-05','2025-08-17');
INSERT INTO "usernames" VALUES(62,81,1,'mira.lund81','2025-01-05','2025-07-20');
INSERT INTO "usernames" VALUES(63,82,5,'mira.novak82','2025-01-05','2025-09-25');
INSERT INTO "usernames" VALUES(64,83,4,'mira.ruiz83','2025-01-05','2025-09-07');
INSERT INTO "usernames" VALUES(65,84,5,'noor.haines84','2025-01-05','2025-08-29');
INSERT INTO "usernames" VALUES(66,85,7,'noor.ibarra85','2025-01-05','2025-10-18');
INSERT INTO "usernames" VALUES(67,86,5,'noor.moreau86','2025-01-05','2025-08-18');
INSERT INTO "usernames" VALUES(68,87,6,'noor.petrov87','2025-01-05','2025-10-19');
INSERT INTO "usernames" VALUES(69,88,5,'noor.quinn88','2025-01-05','2025-10-22');
INSERT INTO "usernames" VALUES(70,89,8,'oskar.berg89','2025-01-05','2025-08-17');
INSERT INTO "usernames" VALUES(71,90,3,'oskar.haines90','2025-01-05','2025-08-17');
INSERT INTO "usernames" VALUES(72,91,7,'oskar.ibarra91','2025-01-05','2025-07-26');
INSERT INTO "usernames" VALUES(73,92,1,'oskar.moreau92','2025-01-05','2025-08-12');
INSERT INTO "usernames" VALUES(74,93,3,'oskar.novak93','2025-01-05','2025-08-31');
INSERT INTO "usernames" VALUES(75,94,5,'oskar.okafor94','2025-01-05','2025-10-13');
INSERT INTO "usernames" VALUES(76,95,1,'oskar.quinn95','2025-01-05','2025-07-30');
INSERT INTO "usernames" VALUES(77,96,4,'priya.novak96','2025-01-05','2025-09-06');
INSERT INTO "usernames" VALUES(78,97,8,'priya.okafor97','2025-01-05','2025-08-14');
INSERT INTO "usernames" VALUES(79,98,8,'priya.quinn98','2025-01-05','2025-07-23');
INSERT INTO "usernames" VALUES(80,99,8,'priya.sato99','2025-01-05','2025-07-28');
INSERT INTO "usernames" VALUES(81,100,5,'ruben.berg100','2025-01-05','2025-08-31');
INSERT INTO "usernames" VALUES(82,101,5,'ruben.hale101','2025-01-05','2025-08-27');
INSERT INTO "usernames" VALUES(83,102,4,'ruben.ibarra102','2025-01-05','2025-08-02');
INSERT INTO "usernames" VALUES(84,103,7,'ruben.moreau103','2025-01-05','2025-09-21');
INSERT INTO "usernames" VALUES(85,104,3,'ruben.ruiz104','2025-01-05','2025-10-05');
INSERT INTO "usernames" VALUES(86,105,4,'sofia.costa105','2025-01-05','2025-09-08');
INSERT INTO "usernames" VALUES(87,106,6,'sofia.hale106','2025-01-05','2025-08-09');
INSERT INTO "usernames" VALUES(88,107,2,'sofia.ibarra107','2025-01-05','2025-09-11');
INSERT INTO "usernames" VALUES(89,108,8,'sofia.kovac108','2025-01-05','2025-10-07');
INSERT INTO "usernames" VALUES(90,109,5,'sofia.lund109','2025-01-05','2025-08-26');
INSERT INTO "usernames" VALUES(91,110,8,'sofia.quinn110','2025-01-05','2025-08-20');
INSERT INTO "usernames" VALUES(92,111,2,'sofia.sato111','2025-01-05','2025-09-08');
INSERT INTO "usernames" VALUES(93,112,8,'talia.novak112','2025-01-05','2025-07-24');
INSERT INTO "usernames" VALUES(94,113,6,'talia.okafor113','2025-01-05','2025-07-25');
INSERT INTO "usernames" VALUES(95,114,2,'talia.petrov114','2025-01-05','2025-09-05');
INSERT INTO "usernames" VALUES(96,115,6,'tomas.berg115','2025-01-05','2025-08-16');
INSERT INTO "usernames" VALUES(97,116,1,'tomas.lund116','2025-01-05','2025-10-04');
INSERT INTO "usernames" VALUES(98,117,5,'tomas.moreau117','2025-01-05','2025-07-29');
INSERT INTO "usernames" VALUES(99,118,2,'tomas.novak118','2025-01-05','2025-09-08');
INSERT INTO "usernames" VALUES(100,119,5,'tomas.petrov119','2025-01-05','2025-09-10');
INSERT INTO "usernames" VALUES(101,120,6,'tomas.quinn120','2025-01-05','2025-09-11');
CREATE TABLE victims (
  victim_id INTEGER PRIMARY KEY,
  incident_id INTEGER NOT NULL REFERENCES incidents(incident_id),
  person_id INTEGER REFERENCES persons(person_id),
  company_id INTEGER REFERENCES companies(company_id),
  impact_summary TEXT NOT NULL,
  CHECK ((person_id IS NOT NULL) OR (company_id IS NOT NULL))
);
INSERT INTO "victims" VALUES(1,1,NULL,1,'Archive records were temporarily unavailable; no personal data is reproduced.');
INSERT INTO "victims" VALUES(2,2,8,NULL,'Ava Lin reports impersonation and confusing public posts.');
INSERT INTO "victims" VALUES(3,3,6,NULL,'A journalist receives conflicting contact explanations.');
INSERT INTO "victims" VALUES(4,4,NULL,9,'A media organization receives an ambiguous document.');
INSERT INTO "victims" VALUES(5,5,NULL,5,'A consultancy flags inconsistent invoice references.');
INSERT INTO "victims" VALUES(6,6,10,NULL,'An analyst reports identity confusion across public accounts.');
INSERT INTO "victims" VALUES(7,7,NULL,10,'An archive bureau reviews routine access records.');
INSERT INTO "victims" VALUES(8,8,17,NULL,'A witness reports that their earlier statement was summarized incorrectly.');
INSERT INTO "victims" VALUES(9,9,NULL,3,'A company discovers its former supplier is mentioned in unrelated records.');
INSERT INTO "victims" VALUES(10,10,NULL,1,'A verified note is found in a records archive.');
INSERT INTO "victims" VALUES(11,11,21,NULL,'A records officer provides historical custody information.');
INSERT INTO "victims" VALUES(12,12,30,NULL,'The investigation team requests a final review.');
INSERT INTO "victims" VALUES(13,13,77,28,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(14,14,39,22,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(15,15,46,22,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(16,16,89,19,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(17,17,93,23,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(18,18,52,17,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(19,19,105,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(20,20,57,21,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(21,21,31,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(22,22,31,30,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(23,23,61,26,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(24,24,44,20,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(25,25,111,20,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(26,26,99,18,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(27,27,93,26,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(28,28,88,26,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(29,29,80,25,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(30,30,106,23,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(31,31,72,19,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(32,32,38,28,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(33,33,76,30,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(34,34,69,26,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(35,35,56,32,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(36,36,68,29,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(37,37,98,29,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(38,38,37,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(39,39,35,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(40,40,80,20,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(41,41,119,33,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(42,42,51,28,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(43,43,31,29,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(44,44,89,27,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(45,45,41,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(46,46,35,30,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(47,47,37,31,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(48,48,55,18,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(49,49,50,25,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(50,50,51,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(51,51,53,22,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(52,52,104,32,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(53,53,102,22,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(54,54,104,16,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(55,55,44,26,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(56,56,67,21,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(57,57,101,25,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(58,58,75,32,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(59,59,105,20,'Minor scheduling delay.');
INSERT INTO "victims" VALUES(60,60,60,23,'Minor scheduling delay.');
CREATE TABLE witnesses (
  witness_id INTEGER PRIMARY KEY,
  incident_id INTEGER NOT NULL REFERENCES incidents(incident_id),
  person_id INTEGER NOT NULL REFERENCES persons(person_id),
  statement_date DATE NOT NULL,
  statement_summary TEXT NOT NULL,
  reliability_rating TEXT NOT NULL CHECK (reliability_rating IN ('low','medium','high'))
);
INSERT INTO "witnesses" VALUES(1,1,8,'2025-02-15','Confirmed the archive interruption but could not identify its cause.','high');
INSERT INTO "witnesses" VALUES(2,1,14,'2025-02-16','Confirmed the archive was later restored through normal administration.','high');
INSERT INTO "witnesses" VALUES(3,2,6,'2025-03-04','Observed repeated phrases across public posts.','high');
INSERT INTO "witnesses" VALUES(4,2,18,'2025-03-05','Said the posts were independently written; later evidence complicates this account.','low');
INSERT INTO "witnesses" VALUES(5,3,7,'2025-03-10','Confirmed one call cluster related to a routine invoice review.','high');
INSERT INTO "witnesses" VALUES(6,3,3,'2025-03-11','Claimed the call cluster showed his leadership; no supporting record found.','low');
INSERT INTO "witnesses" VALUES(7,4,21,'2025-03-19','Explained that IB appeared in several unrelated office notes.','medium');
INSERT INTO "witnesses" VALUES(8,4,19,'2025-03-20','Said IB meant an internal bulletin in one document.','medium');
INSERT INTO "witnesses" VALUES(9,5,16,'2025-04-06','Identified duplicate invoice numbering, not a shared payer.','high');
INSERT INTO "witnesses" VALUES(10,5,7,'2025-04-07','Confirmed payments were routine service settlements.','high');
INSERT INTO "witnesses" VALUES(11,6,10,'2025-04-24','Matched one alias to a person using independent timestamps.','high');
INSERT INTO "witnesses" VALUES(12,6,2,'2025-04-25','Could not confirm the other two aliases.','medium');
INSERT INTO "witnesses" VALUES(13,7,14,'2025-05-13','Confirmed a named account had scheduled read-only archive access.','high');
INSERT INTO "witnesses" VALUES(14,7,5,'2025-05-14','Said an audit entry was incorrectly interpreted as an edit.','high');
INSERT INTO "witnesses" VALUES(15,8,17,'2025-05-29','First statement places the meeting on May 17.','medium');
INSERT INTO "witnesses" VALUES(16,8,22,'2025-05-30','Second statement places the meeting on May 19.','low');
INSERT INTO "witnesses" VALUES(17,9,9,'2025-06-17','Confirmed a former subcontract relationship.','high');
INSERT INTO "witnesses" VALUES(18,9,3,'2025-06-18','Suggested shared suppliers prove group membership; the records do not support this.','low');
INSERT INTO "witnesses" VALUES(19,10,21,'2025-07-04','Confirmed the document is an authentic archive copy.','high');
INSERT INTO "witnesses" VALUES(20,10,6,'2025-07-05','Said a public repost alone would not establish authorship.','high');
INSERT INTO "witnesses" VALUES(21,11,14,'2025-08-03','Verified an early registry record and its custody chain.','high');
INSERT INTO "witnesses" VALUES(22,11,16,'2025-08-04','Confirmed the dates in a separate financial review.','high');
INSERT INTO "witnesses" VALUES(23,12,30,'2025-09-11','Requested a final conclusion supported by independent sources.','high');
INSERT INTO "witnesses" VALUES(24,13,113,'2025-02-15','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(25,14,44,'2025-03-26','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(26,15,50,'2025-05-13','Saw the index cleanup notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(27,16,53,'2025-07-19','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(28,17,67,'2025-03-16','Saw the index cleanup notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(29,18,64,'2025-05-18','Saw the staff training notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(30,19,115,'2025-09-21','Saw the index cleanup notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(31,20,77,'2025-03-17','Saw the vendor renewal notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(32,21,36,'2025-03-25','Saw the staff training notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(33,22,79,'2025-06-28','Saw the index cleanup notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(34,23,56,'2025-09-30','Saw the index cleanup notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(35,24,110,'2025-03-11','Saw the backup rotation notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(36,25,67,'2025-09-10','Saw the catalog migration notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(37,26,103,'2025-02-23','Saw the index cleanup notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(38,27,120,'2025-03-03','Saw the catalog migration notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(39,28,115,'2025-09-14','Saw the index cleanup notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(40,29,50,'2025-04-02','Saw the backup rotation notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(41,30,113,'2025-07-07','Saw the quarterly audit notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(42,31,32,'2025-07-28','Saw the vendor renewal notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(43,32,63,'2025-07-24','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(44,33,116,'2025-03-20','Saw the vendor renewal notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(45,34,80,'2025-10-06','Saw the catalog migration notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(46,35,94,'2025-04-28','Saw the quarterly audit notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(47,36,90,'2025-07-31','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(48,37,101,'2025-08-29','Saw the backup rotation notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(49,38,82,'2025-07-07','Saw the catalog migration notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(50,39,84,'2025-09-21','Saw the index cleanup notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(51,40,107,'2025-08-04','Saw the index cleanup notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(52,41,49,'2025-08-28','Saw the backup rotation notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(53,42,111,'2025-07-26','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(54,43,72,'2025-08-06','Saw the backup rotation notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(55,44,100,'2025-05-20','Saw the staff training notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(56,45,50,'2025-08-31','Saw the staff training notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(57,46,102,'2025-02-24','Saw the index cleanup notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(58,47,64,'2025-02-18','Saw the index cleanup notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(59,48,35,'2025-08-13','Saw the quarterly audit notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(60,49,34,'2025-04-15','Saw the staff training notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(61,50,38,'2025-05-28','Saw the quarterly audit notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(62,51,57,'2025-04-22','Saw the staff training notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(63,52,107,'2025-05-17','Saw the backup rotation notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(64,53,34,'2025-04-16','Saw the catalog migration notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(65,54,90,'2025-08-01','Saw the quarterly audit notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(66,55,98,'2025-05-15','Saw the catalog migration notice; nothing unusual.','medium');
INSERT INTO "witnesses" VALUES(67,56,45,'2025-02-21','Saw the backup rotation notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(68,57,77,'2025-04-03','Saw the staff training notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(69,58,87,'2025-07-16','Saw the catalog migration notice; nothing unusual.','low');
INSERT INTO "witnesses" VALUES(70,59,46,'2025-07-01','Saw the vendor renewal notice; nothing unusual.','high');
INSERT INTO "witnesses" VALUES(71,60,42,'2025-07-09','Saw the backup rotation notice; nothing unusual.','medium');
CREATE INDEX idx_social_posts_time ON social_posts(posted_at);
CREATE INDEX idx_phone_calls_time ON phone_calls(call_at);
CREATE INDEX idx_transactions_time ON transactions(transaction_at);
CREATE INDEX idx_document_mentions_entity ON document_mentions(entity_type, entity_id);
COMMIT;