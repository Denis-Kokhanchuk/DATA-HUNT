import sqlite3,json,hashlib
c=sqlite3.connect('public/shadow_trace.db');q=lambda s,*a:c.execute(s,a).fetchall()
def one(s,*a):
    r=q(s,*a);assert len(r)==1,(s,r);return r[0]
T=[r[0] for r in q("select name from sqlite_master where type='table'")]
assert len(T)==31 and all(q(f'select 1 from {t} limit 1') for t in T)
assert not q('pragma foreign_key_check') and q('pragma integrity_check')[0][0]=='ok'
# the player's trail, one record at a time
inc=one("select incident_id from incidents join locations using(location_id) where location_name='Harbor Archive' and occurred_at like '2025-05-17%'")[0]
one("select 1 from witnesses where incident_id=?",inc)
mara=one("select person_id from access_logs where system_label='Night Index' and event_at>'2025-05-17 23:00'")[0]
one("select 1 from messages where receiver_person_id=? and summary like '%INV-7741%'",mara)
gf=one("select payer_company_id from payments where invoice_ref='INV-7741'")[0]
clerk=one("select person_id from employees where company_id=? and role_title='Bookkeeper'",gf)[0]
one("select 1 from emails where sender_person_id=?",clerk) if 'sender_person_id' in [r[1] for r in q('pragma table_info(emails)')] else None
prof=one("select profile_id from social_profiles join usernames using(person_id,platform_id) where usernames.username='HarborGhost'")[0]
one("select 1 from post_comments join social_posts using(post_id) where social_posts.profile_id=? and comment_text like '%DOC-K17%'",prof)
text=one("select summary from documents where doc_ref='DOC-K17'")[0]
group=text.split('called ')[1].split('.')[0]
founder=one("select display_name from persons join aliases using(person_id) where alias_text='Kestrel'")[0]
hits=[t for t in T for r in q(f'select * from {t}') if group in str(r)]
assert hits==['documents'],hits
v=json.load(open('public/verify.json'))
assert hashlib.pbkdf2_hmac('sha256',f'{group}|{founder}'.lower().encode(),v['salt'].encode(),200000).hex()==v['hash']
ANSWER=(group,founder)
print('audit ok: trail solvable, 31 tables linked')
