import sqlite3,re,random,zipfile,datetime as D
from reportlab.platypus import SimpleDocTemplate,Paragraph,Preformatted
from reportlab.lib.styles import getSampleStyleSheet
random.seed(7);R=random.choice
import os
if os.path.exists('public/shadow_trace.db'): os.remove('public/shadow_trace.db')
c=sqlite3.connect('public/shadow_trace.db');c.executescript(open('private/schema.sql').read())
def add(t,*v):
    n=c.execute(f'select coalesce(max(rowid),0)+1 from {t}').fetchone()[0]
    k=[r for r in c.execute(f'pragma table_info({t})')]
    if t!='event_participants': v=(n,*v)
    c.execute(f'insert into {t} values({",".join("?"*len(k))})',v);return n
def day(a=0,b=300): return D.date(2025,1,1)+D.timedelta(random.randint(a,b))
def ts(d): return f'{d} {random.randint(8,18):02}:{random.randint(0,59):02}:00'
F='Mira Jonas Lena Tomas Priya Oskar Hana Felix Noor Dario Ines Ruben Sofia Marek Talia Emil'.split()
L='Hale Novak Ibarra Lund Okafor Petrov Sato Moreau Quinn Berg Costa Haines Ruiz Kovac'.split()
F='Mira Jonas Lena Tomas Priya Oskar Hana Felix Noor Dario Ines Ruben Sofia Marek Talia Emil'.split()
L='Hale Novak Ibarra Lund Okafor Petrov Sato Moreau Quinn Berg Costa Haines Ruiz Kovac'.split()
plat=[add('social_platforms',n,k) for n,k in [('Linkline','professional network'),('Boardroom','forum'),('Snapgrid','photo sharing')]]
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
for i in range(48):
    d=day(40,280);p,q,w=random.sample(P,3);t=R(topics);co=R(C);co2=R(C);L_=R(loc);amt=random.randint(80,4000)
    pj=add('projects',f'PRJ-{500+i}',f'{R(["Quiet","Amber","Slate","Green"])} {R(["Harbor","Index","Lantern"])} {i+1}','routine operations',str(d),str(d+D.timedelta(20)),'closed',f'Scheduled {t}.')
    inc=add('incidents',pj,L_,ts(d),t+' disruption','low',f'Brief disruption during {t}; traced to ordinary maintenance.')
    add('victims',inc,p,co,'Minor scheduling delay.')
    add('witnesses',inc,q,str(d+D.timedelta(1)),f'Saw the {t} notice; nothing unusual.',R(['low','medium','high']))
    add('suspects',w,f'Was on shift during a {t}.','cleared',str(d+D.timedelta(5)))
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
who=lambda f,l,n:add('persons',f,l,f'{f} {l}','GB','2025-01-02',n)
boss=who('Corin','Adair Voss','Former records consultant.');mara=who('Mara','Venn','Night-shift analyst.');guard=who('Owen','Hart','Security guard.')
dario=who('Dario','Kade','Courier driver.');clerk=who('Victor','Hale','Finance administrator.');crow=who('Elias','Crow','Blogger.');lark=who('Nora','Vale','Publicist.')
arch=add('locations','Harbor Archive','1 Quay Road','GB',1)
pj=add('projects','PRJ-001','Night Index','archive','2025-01-10',None,'active','Index of the archive.')
inc=add('incidents',pj,arch,'2025-05-17 23:40:00','Archive breach','high','The Night Index was copied. A security guard was on duty.')
add('witnesses',inc,guard,'2025-05-18','Minutes before the alarm someone used the Night Index system. Its access log will show who exported data after 23:00.','high')
art=add('digital_artifacts','system log','ART-NIGHT',"2025-05-17 23:31:00",mara,None,'Export from the Night Index.','verified')
add('access_logs',art,mara,'Night Index','2025-05-17 23:31:00','export','allowed','Temporary key. Receipt to follow by message.')
add('messages',dario,mara,'2025-05-17 23:55:00','text','Got the file. Your fee is under invoice INV-7741.',0)
gf=add('companies','Gray Finch Consulting','consulting','GB','2023-03-01','active','Small consultancy.')
mc=add('companies','Venn Services','consulting','GB','2023-03-01','active','Sole trader.')
for p,j in [(clerk,'Bookkeeper'),(dario,'Courier')]: add('employees',gf,p,j,'2024-01-01',None,'active')
a1=add('bank_accounts',gf,None,'Maple Trust','ACCT-GF','USD','2024-01-01',None);a2=add('bank_accounts',mc,None,'Maple Trust','ACCT-VS','USD','2024-01-01',None)
tx=add('transactions',a1,a2,'2025-05-18 09:00:00',4800,'USD','Ask our bookkeeper why.','settled');add('payments',tx,'INV-7741',gf,mc,'Services','paid')
add('emails',clerk,dario,'2025-05-18 10:00:00','Payment made','I only pay what the forum account HarborGhost asks for. Read what it posted on 18 May.',None)
pr={}
for p,u,pl in [(crow,'HarborGhost',plat[0]),(lark,'BlueLark',plat[1])]:
    pr[p]=add('social_profiles',pl,p,u,'2025-01-05','active','Public profile.');add('usernames',p,pl,u,'2025-01-05','2025-06-01')
po=add('social_posts',pr[crow],'2025-05-18 20:00:00','People say I started it. I did not. I only relay orders from whoever signed the first memo.','status','public')
add('post_comments',po,pr[lark],'2025-05-18 21:00:00','Careful. The founding memorandum is filed as DOC-K17.')
memo=add('documents','DOC-K17','founding memorandum','Founding memorandum','2023-06-13 10:00:00',None,'From today our circle is called NullCourier. I will lead it. Signed: Kestrel.','verified')
add('document_mentions',memo,'alias',None,'Kestrel','Signature.','2023-06-13')
add('aliases',boss,'Kestrel','handle','2023-07-01','2025-05-16','high')
add('documents','DOC-PR9','press release','Founder unmasked!','2025-05-20 10:00:00',None,'A rumor claims Elias Crow founded a group called GhostExchange.','unverified')
c.commit();assert not c.execute('pragma foreign_key_check').fetchall()
open('public/shadow_trace.sql','w',encoding='utf8').write('\n'.join(c.iterdump()));c.close()
G={'BEGINNER_GUIDE.md':"# Beginner guide\nStory: on 17 May 2025, around 23:40, the Harbor Archive was breached. That is all you know. Find the hacker group’s name and its founder’s full name.\nStart with the incident record, then ask who saw it. Every record points to the next one.\n",
'EXPERIENCED_GUIDE.md':"# Experienced guide\nStory: on 17 May 2025, around 23:40, the Harbor Archive was breached. That is all you know. Find the hacker group’s name and its founder’s full name.\nNo hints.\n"}
for n,t in G.items(): open('public/'+n,'w').write(t)
st=getSampleStyleSheet();f=[Paragraph('SHADOW TRACE SQL Reference',st['Title'])]
for h,q in [('Filter and sort',"SELECT display_name FROM persons WHERE country_code='US' ORDER BY display_name LIMIT 10;"),('JOIN','SELECT p.display_name,a.alias_text FROM persons p\nJOIN aliases a USING(person_id);'),('Aggregate','SELECT location_id,COUNT(*) FROM incidents\nGROUP BY location_id HAVING COUNT(*)>2;'),('Subquery','SELECT display_name FROM persons WHERE person_id IN\n(SELECT person_id FROM suspects);'),('CTE and window',"WITH t AS (SELECT * FROM phone_calls)\nSELECT caller_number_id,call_at,\nLAG(call_at) OVER(PARTITION BY caller_number_id ORDER BY call_at) previous\nFROM t;")]: f+=[Paragraph(h,st['Heading2']),Preformatted(q,st['Code'])]
SimpleDocTemplate('public/SQL_REFERENCE.pdf').build(f)
with zipfile.ZipFile('public/shadow-trace-offline.zip','w',8) as z:
    for n in ['shadow_trace.db','shadow_trace.sql','SQL_REFERENCE.pdf',*G,'INSTALL.md']: z.write('public/'+n,n)
