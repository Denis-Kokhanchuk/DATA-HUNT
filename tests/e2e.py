import subprocess,sys,time,runpy
from playwright.sync_api import sync_playwright
G,F=runpy.run_path('tests/audit.py')['ANSWER']
s=subprocess.Popen([sys.executable,'-m','http.server','8765'],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL);time.sleep(1)
try:
  with sync_playwright() as w:
    b=w.chromium.launch();g=b.new_page(viewport={'width':1366,'height':768});bad=[];g.add_init_script('localStorage.seenStory=1')
    g.on('pageerror',lambda e:bad.append(str(e)));g.on('response',lambda r:r.status>=400 and bad.append(r.url))
    g.goto('http://localhost:8765/dist/');g.wait_for_selector('#run:enabled');assert g.locator('#db details').count()==31
    def run(q): g.fill('#sql',q);g.click('#run');return g.inner_text('#info'),g.inner_text('#err')
    for t in g.locator('#db summary').all_inner_texts(): assert not run(f'select * from {t}')[1],t
    for q in ['select * from persons join aliases using(person_id)','with x as(select location_id,count(*) n from incidents group by 1) select rank() over(order by n) from x','select * from persons where person_id in(select person_id from suspects)']: assert 'rows' in run(q)[0]
    assert run('select nope')[1] and run('drop table persons')[1]
    g.click('#clr');assert g.input_value('#sql')==''
    g.click('#add');g.fill('#ttl','Lead');g.fill('#note','abc');g.reload();g.wait_for_selector('#run:enabled');assert g.input_value('#note')=='abc'
    g.click('#del');g.click('#del');assert g.locator('#pg option').count()==1
    run('select * from persons');g.click('#sb');assert g.locator('#sv g').count()==31;g.screenshot(path='/tmp/desk.png');g.keyboard.press('Escape')
    g.click('header >> text=Final report')
    for a,c,ok in [('x','y',False),(G,'y',False),('x',F,False),(G,F,True)]:
        g.fill('#g',a);g.fill('#f',c);g.evaluate("document.getElementById('res').textContent=''");g.click('#sub');g.wait_for_function("document.getElementById('res').textContent")
        assert ('SOLVED' in g.inner_text('#res'))==ok
    assert g.locator('header a').get_attribute('href').startswith('https://github.com/')
    m=b.new_page(viewport={'width':390,'height':800});m.goto('http://localhost:8765/dist/');m.wait_for_selector('#run:enabled');print('mobile width',m.evaluate('document.documentElement.scrollWidth'));m.screenshot(path='/tmp/mob.png')
    assert not bad,bad
    print('e2e ok')
finally:s.kill()
