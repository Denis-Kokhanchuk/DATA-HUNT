import sqlite3,re,random,zipfile,datetime as D
from reportlab.platypus import SimpleDocTemplate,Paragraph,Preformatted
from reportlab.lib.styles import getSampleStyleSheet
random.seed(7);R=random.choice
s=open('private/base.sql',encoding='utf8').read()
import os
if os.path.exists('public/shadow_trace.db'): os.remove('public/shadow_trace.db')
c=sqlite3.connect('public/shadow_trace.db');c.executescript(s)
def add(t,*v):
    n=c.execute(f'select coalesce(max(rowid),0)+1 from {t}').fetchone()[0]
    k=[r for r in c.execute(f'pragma table_info({t})')]
    if t!='event_participants': v=(n,*v)
    c.execute(f'insert into {t} values({",".join("?"*len(k))})',v);return n
def day(a=0,b=300): return D.date(2025,1,1)+D.timedelta(random.randint(a,b))
def ts(d): return f'{d} {random.randint(8,18):02}:{random.randint(0,59):02}:00'
F='Mira Jonas Lena Tomas Priya Oskar Hana Felix Noor Dario Ines Ruben Sofia Marek Talia Emil'.split()
L='Hale Novak Ibarra Lund Okafor Petrov Sato Moreau Quinn Berg Costa Haines Ruiz Kovac'.split()
plat=[1,2,3,4,5]+[add('social_platforms',n,k) for n,k in [('Linkline','professional network'),('Boardroom','forum'),('Snapgrid','photo sharing')]]
loc=[add('locations',f'{a} {b}',a,R(['US','CA','GB','DE']),1) for a in ['Port Ellis','Larkfield','Northgate','Calder'] for b in ['Library','Depot']]
topics=['catalog migration','quarterly audit','backup rotation','vendor renewal','staff training','index cleanup']
names=set()
while len(names)<90: names.add((R(F),R(L)))
P=[add('persons',f,l,f'{f} {l}',R(['US','CA','GB','DE','PL']),str(day(0,30)),'Background contact from routine business records.') for f,l in sorted(names)]
C=[add('companies',f'{a} {b}',R(['logistics','data services','education','finance']),R(['US','CA','GB']),str(D.date(2014,1,1)+D.timedelta(random.randint(0,2000))),'active','Unrelated local business.') for a in ['Alder','Beacon','Cobalt','Drift','Ember','Fjord'] for b in ['Works','Partners','Systems']]
ph={};prof={};acct={}
for i,p in enumerate(P):
    n=c.execute('select display_name from persons where person_id=?',(p,)).fetchone()[0];u=n.lower().replace(' ','.')+str(p);co=C[i%len(C)]
    add('aliases',p,u.replace('.','_'),'handle',str(day(0,60)),str(day(200,300)),R(['low','medium','high']))
    add('person_contacts',p,'email',u+'@example.invalid',str(day(0,60)),None,1)
    add('employees',co,p,R(['Analyst','Archivist','Engineer','Coordinator']),str(day(0,60)),None,'active')
    ph[p]=add('phone_numbers',p,'work',f'+000-556-{p:04}','2025-01-01',None)
    pl=R(plat);prof[p]=add('social_profiles',pl,p,u,'2025-01-05','active','Public profile.')
    add('usernames',p,pl,u,'2025-01-05',str(day(200,300)))
    acct[p]=add('bank_accounts',None,p,R(['Oriole Cooperative','Maple Trust']),f'ACCT-P-{p:04}','USD','2024-06-01',None)
ca={x:add('bank_accounts',x,None,'Maple Trust',f'ACCT-C-{x:04}','USD','2024-06-01',None) for x in C}
for a,b in zip(P,P[1:]):
    add('person_relations',a,b,'coworker','2025-01-10',None,'medium','Routine working relationship.')
for a,b in zip(C,C[1:]): add('company_relations',a,b,'service agreement','2025-01-01',None,'Routine business link.')
cases=[r[0] for r in c.execute('select case_id from investigation_cases')]
for i in range(48):
    d=day(40,280);p,q,w=random.sample(P,3);t=R(topics);co=R(C);co2=R(C);L_=R(loc);amt=random.randint(80,4000)
    pj=add('projects',f'PRJ-{500+i}',f'{R(["Quiet","Amber","Slate","Green"])} {R(["Harbor","Index","Lantern"])} {i+1}','routine operations',str(d),str(d+D.timedelta(20)),'closed',f'Scheduled {t}.')
    inc=add('incidents',pj,R(cases),L_,ts(d),t+' disruption','low',f'Brief disruption during {t}; traced to ordinary maintenance.')
    add('victims',inc,p,co,'Minor scheduling delay.')
    add('witnesses',inc,q,str(d+D.timedelta(1)),f'Saw the {t} notice; nothing unusual.',R(['low','medium','high']))
    add('suspects',R(cases),w,f'Was on shift during a {t}.','cleared',str(d+D.timedelta(5)))
    e=add('events',inc,'maintenance',ts(d),L_,f'Planned {t} window.');add('event_participants',e,p,'attendee')
    doc=add('documents',f'DOC-{200+i}','work order',f'Work order: {t}',ts(d),co,f'Approval for {t}.',R(['verified','verified','unverified']))
    add('document_mentions',doc,'company',co,c.execute('select company_name from companies where company_id=?',(co,)).fetchone()[0],'Requesting company.',str(d))
    po=add('social_posts',prof[p],ts(d),f'Long day of {t}. Coffee needed.','status','public')
    add('post_comments',po,prof[q],ts(d+D.timedelta(1)),'Hope it went smoothly.')
    add('messages',p,q,ts(d),'internal chat',f'Reminder about the {t}.',0)
    add('emails',p,q,ts(d),t.title(),f'Schedule and checklist for {t}.',doc)
    add('phone_calls',ph[p],ph[q],ts(d),random.randint(20,600),'completed',f'Call about {t}.')
    tx=add('transactions',ca[co],ca[co2],ts(d),amt,'USD',t.title(),'settled');add('payments',tx,f'INV-B-{i:04}',co,co2,t.title(),'paid')
    art=add('digital_artifacts','system log',f'ART-{200+i}',ts(d),p,co,f'Log export from {t}.','verified')
    add('access_logs',art,p,'Operations Registry',ts(d),'view schedule','allowed',f'Routine {t} access.')
c.executescript(open('private/extra.sql').read())
for i,t in c.execute('select incident_id,occurred_at from incidents').fetchall():
    d,h=t.split();c.execute('update incidents set occurred_at=? where incident_id=?',('%s-%02d-%02d '%tuple(map(int,d.split('-')))[0:3] if False else '{}-{:02}-{:02} {}'.format(*map(int,d.split('-')),h),i))
c.execute("update events set event_at=(select occurred_at from incidents i where i.incident_id=events.incident_id) where event_at not glob '????-??-??*'")
c.execute("update emails set sent_at=(select datetime(created_at,'+1 hour') from documents where document_id=attachment_doc_id) where sent_at<(select created_at from documents where document_id=attachment_doc_id)")
c.execute("update persons set notes='Appears in several case records.' where notes like '%false lead%' or notes like '%not founder%'")
c.execute("update evidence set classification='hypothesis' where classification='false_lead'")
c.execute("update phone_calls set case_note='Public event logistics.' where case_note like '%false lead%'")
c.execute("update social_profiles set notes='Public profile.' where notes like '%false%lead%'")
def patch(t,col,key,val,text): c.execute(f'update {t} set {col}=? where {key}=?',(text,val))
for ref,text in {'DOC-004':'Uses NC as shorthand for network check in one context.','DOC-011':'A verified archive copy preserves a group label. See the document mentions for the indexed text.','DOC-014':'Early project record that identifies the originator of the initial research circle.','DOC-015':'Meeting notes that record the project initiator, held in a separate custody chain.','DOC-018':'A verified historical index that references a group label.','DOC-021':'Founding memorandum identifying a single originator of an early research circle.'}.items(): patch('documents','summary','doc_ref',ref,text)
for i,text in {19:'The earliest verified memorandum identifies a single originator.',22:'Three preserved records independently support the same group label.',23:'Two separate founding-era records identify the same originator.',7:'In this memo NC means network check.'}.items(): patch('evidence','description','evidence_id',i,text)
for i,text in {4:'The abbreviation NC is ambiguous in this memo and cannot identify the group.',10:'Two independent archival references preserve the same group label.',11:'Early records point to a single originator and connect the initials C.V. to that person.'}.items(): patch('reports','finding_summary','case_id',i,text)
c.execute("update document_mentions set mention_text='listed person' where entity_type='person'")
for (t,) in c.execute("select name from sqlite_master where type='table'").fetchall():
    for col in [r[1] for r in c.execute(f'pragma table_info({t})') if r[2].upper().startswith('TEXT')]:
        for rid,v in c.execute(f'select rowid,{col} from {t} where {col} is not null').fetchall():
            n=re.sub(r'\bIB\b','NC',v).replace('internal bulletin','network check')
            n=re.sub(r' in the (fictional )?(game|case) narrative','',n)
            if not (t=='persons' and col!='notes') and not (t=='document_mentions' and col=='mention_text'): n=n.replace('Corin Adair Voss','one individual').replace('NullCourier','a group label')
            if n!=v: c.execute(f'update {t} set {col}=? where rowid=?',(n,rid))
c.commit();assert not c.execute('pragma foreign_key_check').fetchall()
open('public/shadow_trace.sql','w',encoding='utf8').write('\n'.join(c.iterdump()));c.close()
G={'BEGINNER_GUIDE.md':"# Beginner guide\n1. Read `investigation_cases` in case order.\n2. For each case, follow `incidents`, then `witnesses`, `suspects`, `documents`.\n3. Join `document_mentions` to `documents`; trust verified originals over reposts.\n4. A suspect marked cleared, or a single rumor, is not proof.\n5. Confirm every conclusion with independent sources.\n\n    SELECT case_code,title,objective FROM investigation_cases;\n",
'EXPERIENCED_GUIDE.md':"# Experienced guide\nNo walkthrough. Rank claims by independent verified sources, build timelines with window functions, and trace identities across aliases.\n\nExpert challenges (optional): find the longest gap between calls per number; follow money across accounts with a recursive CTE; find people linked to three or more cases.\n"}
for n,t in G.items(): open('public/'+n,'w').write(t)
st=getSampleStyleSheet();f=[Paragraph('SHADOW TRACE SQL Reference',st['Title'])]
for h,q in [('Filter and sort',"SELECT display_name FROM persons WHERE country_code='US' ORDER BY display_name LIMIT 10;"),('JOIN','SELECT p.display_name,a.alias_text FROM persons p\nJOIN aliases a USING(person_id);'),('Aggregate','SELECT case_id,COUNT(*) FROM incidents\nGROUP BY case_id HAVING COUNT(*)>2;'),('Subquery','SELECT display_name FROM persons WHERE person_id IN\n(SELECT person_id FROM suspects);'),('CTE and window',"WITH t AS (SELECT * FROM phone_calls)\nSELECT caller_number_id,call_at,\nLAG(call_at) OVER(PARTITION BY caller_number_id ORDER BY call_at) previous\nFROM t;")]: f+=[Paragraph(h,st['Heading2']),Preformatted(q,st['Code'])]
SimpleDocTemplate('public/SQL_REFERENCE.pdf').build(f)
with zipfile.ZipFile('public/shadow-trace-offline.zip','w',8) as z:
    for n in ['shadow_trace.db','shadow_trace.sql','SQL_REFERENCE.pdf',*G,'INSTALL.md']: z.write('public/'+n,n)
