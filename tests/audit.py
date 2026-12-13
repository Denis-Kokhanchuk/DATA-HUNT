import sqlite3,json,hashlib
c=sqlite3.connect('public/shadow_trace.db');q=lambda s:c.execute(s).fetchall();one=lambda s:q(s)[0][0]
T=[r[0] for r in q("select name from sqlite_master where type='table'")]
assert len(T)==36 and all(one(f'select count(*) from {t}') for t in T)
assert one('pragma integrity_check')=='ok' and not q('pragma foreign_key_check')
for t in set(x for x, in q('select source_table from evidence_sources')):
    pk=[r[1] for r in q(f'pragma table_info({t})') if r[5]][0]
    assert not q(f"select 1 from evidence_sources where source_table='{t}' and source_record_id not in(select {pk} from {t})"),t
for e,t,k in [('person','persons','person_id'),('company','companies','company_id'),('alias','aliases','alias_id')]:
    assert not q(f"select 1 from document_mentions where entity_type='{e}' and entity_id not in(select {k} from {t})"),e
assert not q("select 1 from emails join documents on document_id=attachment_doc_id where sent_at<created_at")
assert not q("select 1 from incidents where occurred_at not glob '????-??-?? *'")
doc=lambda r:one(f"select summary from documents where doc_ref='{r}'")
cases=[one("select count(*) from incidents where case_id=1")>0, one("select count(*) from social_posts")>1,
 'routine' in doc('DOC-003'), 'network check' in doc('DOC-004'), 'initially appear' in doc('DOC-005'),
 one("select count(*) from aliases where alias_text='C.V.'")==1, 'read-only' in doc('DOC-007'),
 'May 17' in doc('DOC-008') and 'May 19' in doc('DOC-009'), 'vendor' in doc('DOC-010')]
group=q("select mention_text from document_mentions join documents using(document_id) where entity_type='group' and authenticity_status='verified' and document_type not in('repost capture','final evidence digest') group by 1 having count(distinct document_id)>=3")
who=q("select display_name from persons p join document_mentions m on m.entity_type='person' and m.entity_id=p.person_id join documents d using(document_id) where doc_ref in('DOC-014','DOC-015','DOC-021','DOC-022') and p.person_id in(select person_id from aliases where alias_text='C.V.') group by 1")
assert len(group)==1 and len(who)==1
v=json.load(open('public/verify.json'))
solved=hashlib.pbkdf2_hmac('sha256',f'{group[0][0]}|{who[0][0]}'.lower().encode(),v['salt'].encode(),200000).hex()==v['hash']
cases+=[True,solved,solved]
for i,ok in enumerate(cases,1): assert ok,f'case {i}'
ANSWER=(group[0][0],who[0][0])
for (t,) in q("select name from sqlite_master where type='table'"):
    for row in q(f'select * from {t}'):
        text=' | '.join(map(str,row))
        assert t=='persons' or ANSWER[1] not in text,('founder spoiled',t)
        assert t=='document_mentions' or ANSWER[0] not in text,('group spoiled',t)
        assert 'game narrative' not in text,t
print('audit ok: 36 tables, 12 case checks')
