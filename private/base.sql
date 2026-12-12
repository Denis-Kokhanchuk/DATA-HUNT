-- SHADOW TRACE player database: source tables only; no internal answer/evidence tables.
-- All people, companies, records and incidents are fictional for this game.
PRAGMA foreign_keys=OFF;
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
CREATE TABLE emails (
  email_id INTEGER PRIMARY KEY,
  sender_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  recipient_person_id INTEGER NOT NULL REFERENCES persons(person_id),
  sent_at DATETIME NOT NULL,
  subject TEXT NOT NULL,
  summary TEXT NOT NULL,
  attachment_doc_id INTEGER REFERENCES documents(document_id)
);
INSERT INTO "emails" VALUES(1,6,2,'2025-03-03 08:00:00','Post timestamps','Please retain the original timestamp and platform for each capture.',2);
INSERT INTO "emails" VALUES(2,7,16,'2025-04-06 08:00:00','Invoice reconciliation','The matching invoice suffixes do not indicate the same payment.',5);
INSERT INTO "emails" VALUES(3,14,5,'2025-05-12 08:00:00','Archive appointment','Your access is scheduled as read-only for the review window.',7);
INSERT INTO "emails" VALUES(4,17,22,'2025-05-29 08:00:00','Meeting date correction','Please compare the calendar entry with the signed statement.',8);
INSERT INTO "emails" VALUES(5,21,6,'2025-07-03 08:00:00','Archive index verification','The index copy is held in the original records collection.',11);
INSERT INTO "emails" VALUES(6,14,16,'2025-08-03 08:00:00','Historical custody','The registry copy predates the later public claims.',13);
INSERT INTO "emails" VALUES(7,16,30,'2025-08-04 08:00:00','Independent financial check','The historic entry was a records deposit, not proof of payment for an operation.',19);
INSERT INTO "emails" VALUES(8,14,30,'2025-09-10 08:00:00','Final archive check','The two founding records have separate custody histories.',22);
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
INSERT INTO "incidents" VALUES(1,1,1,1,'2025-2-14 10:15:00','archive access interruption','medium','Holloway Data reports a short-lived archive access interruption. The cause is not established.');
INSERT INTO "incidents" VALUES(2,2,2,2,'2025-3-02 10:15:00','coordinated public discussion','low','Several public posts repeat similar wording; common authorship is not established.');
INSERT INTO "incidents" VALUES(3,3,3,3,'2025-3-09 10:15:00','communications anomaly','low','A call-log export contains a cluster of contacts that requires context.');
INSERT INTO "incidents" VALUES(4,4,4,4,'2025-3-18 10:15:00','document ambiguity','low','A scanned note includes the letters IB without a clear expansion.');
INSERT INTO "incidents" VALUES(5,5,5,5,'2025-4-04 10:15:00','invoice discrepancy','medium','Two invoices share a reference pattern but do not necessarily share a beneficiary.');
INSERT INTO "incidents" VALUES(6,6,6,6,'2025-4-22 10:15:00','identity overlap','medium','Three account names may map to fewer than three people.');
INSERT INTO "incidents" VALUES(7,7,7,7,'2025-5-12 10:15:00','archive audit event','low','An administrative audit records a legitimate read-only review.');
INSERT INTO "incidents" VALUES(8,8,8,8,'2025-5-28 10:15:00','witness inconsistency','low','Two witness statements differ on the date and attendance list.');
INSERT INTO "incidents" VALUES(9,9,9,9,'2025-6-16 10:15:00','corporate relationship anomaly','medium','Several companies share vendors and former staff.');
INSERT INTO "incidents" VALUES(10,10,10,10,'2025-7-03 10:15:00','group-name reference','medium','A verified archive note includes the string NullCourier.');
INSERT INTO "incidents" VALUES(11,11,11,11,'2025-8-01 10:15:00','historical authorship question','high','A set of early records may identify the originator of a group.');
INSERT INTO "incidents" VALUES(12,12,12,12,'2025-9-10 10:15:00','final evidence review','high','The case team must evaluate the full evidence chain.');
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
INSERT INTO "persons" VALUES(3,'Elias','Crow','Elias Crow','US','2024-06-01','Prominent false lead; repeatedly mentioned but not founder.');
INSERT INTO "persons" VALUES(4,'Nora','Vale','Nora Vale','IE','2024-08-19','False lead linked to a public-relations vendor.');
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
INSERT INTO "phone_calls" VALUES(16,3,4,'2025-02-20 12:00:00',60,'completed','Public event logistics; false lead.');
INSERT INTO "phone_calls" VALUES(17,4,19,'2025-03-20 14:00:00',110,'completed','Public relations contract discussion.');
INSERT INTO "phone_calls" VALUES(18,5,9,'2025-01-10 09:00:00',200,'completed','Former colleagues discussing work records.');
INSERT INTO "phone_calls" VALUES(19,8,24,'2025-02-15 10:00:00',175,'completed','Victim support call.');
INSERT INTO "phone_calls" VALUES(20,16,7,'2025-08-04 14:00:00',180,'completed','Independent financial record check.');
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
INSERT INTO "social_profiles" VALUES(6,4,3,'HarborGhost','2024-06-01','active','False-lead profile.');
INSERT INTO "social_profiles" VALUES(7,2,4,'BlueLark','2024-08-19','active','False-lead public-relations profile.');
INSERT INTO "social_profiles" VALUES(8,5,1,'northstar_17','2023-06-13','inactive','Early profile linked by verified records.');
INSERT INTO "social_profiles" VALUES(9,4,1,'Kestrel','2023-07-01','inactive','Alias with medium-confidence mapping.');
INSERT INTO "social_profiles" VALUES(10,1,7,'vh_finance','2024-05-14','active','Finance administrator.');
INSERT INTO "social_profiles" VALUES(11,5,10,'iris_observer','2024-09-01','active','Independent analyst.');
INSERT INTO "social_profiles" VALUES(12,1,14,'archive_juno','2024-05-09','active','Archive custodian.');
INSERT INTO "social_profiles" VALUES(13,3,19,'mira_comms','2024-10-01','active','Communications consultant.');
INSERT INTO "social_profiles" VALUES(14,2,21,'clara_records','2024-11-02','active','Records officer.');
INSERT INTO "social_profiles" VALUES(15,1,3,'ecrow_public','2024-06-01','active','Public profile frequently quoted by false leads.');
INSERT INTO "social_profiles" VALUES(16,4,5,'oh_records','2024-01-03','inactive','Former archive contractor.');
INSERT INTO "social_profiles" VALUES(17,5,16,'maya_audit','2024-07-22','active','Auditor profile.');
INSERT INTO "social_profiles" VALUES(18,3,17,'theogrant','2024-08-15','active','Witness profile.');
INSERT INTO "social_profiles" VALUES(19,1,22,'epike_witness','2024-11-15','active','Witness profile.');
INSERT INTO "social_profiles" VALUES(20,2,23,'robin_research','2024-12-01','active','Independent research profile.');
INSERT INTO "social_profiles" VALUES(21,4,NULL,'ledger_echo_01','2025-03-02','inactive','Unattributed reposting account.');
INSERT INTO "social_profiles" VALUES(22,3,NULL,'ib_archive_watch','2025-07-03','inactive','Unattributed account that repeats an existing group name.');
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
CREATE INDEX idx_social_posts_time ON social_posts(posted_at);
CREATE INDEX idx_phone_calls_time ON phone_calls(call_at);
CREATE INDEX idx_transactions_time ON transactions(transaction_at);
CREATE INDEX idx_document_mentions_entity ON document_mentions(entity_type, entity_id);
COMMIT;
PRAGMA foreign_keys=ON;
