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
INSERT INTO "evidence" VALUES(4,2,'EV-002-B','BlueLark account theory','A communications adviser appears linked but the contract shows a public-relations role only.','profile','low','false_lead');
INSERT INTO "evidence" VALUES(5,3,'EV-003-A','Routine call cluster','Call metadata and an invoice review explain the apparent contact cluster.','call_metadata','high','fact');
INSERT INTO "evidence" VALUES(6,3,'EV-003-B','Elias Crow founder claim','The claim conflicts with the earliest preserved records.','statement','low','false_lead');
INSERT INTO "evidence" VALUES(7,4,'EV-004-A','Ambiguous IB abbreviation','In this memo IB means internal bulletin.','document','high','fact');
INSERT INTO "evidence" VALUES(8,5,'EV-005-A','Invoice reference overlap','Similar invoice references do not map to a single operation.','financial_record','high','fact');
INSERT INTO "evidence" VALUES(9,5,'EV-005-B','Greyline connection','A closed vendor contract creates a false association.','financial_record','low','false_lead');
INSERT INTO "evidence" VALUES(10,6,'EV-006-A','C.V. alias mapping','Independent profile and archive records connect C.V. to one individual.','identity_record','high','fact');
INSERT INTO "evidence" VALUES(11,6,'EV-006-B','Three identities theory','One apparent identity cluster is caused by reposting and shared public references.','profile','medium','hypothesis');
INSERT INTO "evidence" VALUES(12,7,'EV-007-A','Read-only archive access','The access record documents a scheduled administrative visit only.','audit_log','high','fact');
INSERT INTO "evidence" VALUES(13,8,'EV-008-A','Contradictory witness dates','Two statements conflict; later calendar metadata supports the May 19 date.','witness_record','high','fact');
INSERT INTO "evidence" VALUES(14,8,'EV-008-B','Elias Crow attendance theory','The dated attendance evidence does not place him at the meeting.','witness_record','low','false_lead');
INSERT INTO "evidence" VALUES(15,9,'EV-009-A','Recurring intermediary','Mara Venn appears across several independent case records.','cross_case','medium','hypothesis');
INSERT INTO "evidence" VALUES(16,9,'EV-009-B','Shared supplier equals shared group','Shared vendor data alone does not establish group membership.','company_record','low','false_lead');
INSERT INTO "evidence" VALUES(17,10,'EV-010-A','the group name in archive index','A verified archive index contains the exact group name.','document','high','fact');
INSERT INTO "evidence" VALUES(18,10,'EV-010-B','Independent second name reference','A separately preserved historical index contains the same group name.','document','high','fact');
INSERT INTO "evidence" VALUES(19,11,'EV-011-A','Founding memorandum','The earliest verified memorandum names one individual as originator in the fictional case narrative.','document','high','fact');
INSERT INTO "evidence" VALUES(20,11,'EV-011-B','Independent originator record','A separate custody record confirms the same person and maps C.V. to him.','document','high','fact');
INSERT INTO "evidence" VALUES(21,11,'EV-011-C','Elias Crow alternative','His claim appears later and is contradicted by earlier records.','statement','low','false_lead');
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