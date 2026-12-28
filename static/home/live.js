import {AskQbdClient} from './client.js';

function recordingOff(){
  try{return localStorage.getItem('qbd.analytics')==='off'}catch{return true}
}
window.showAskPolicy=async()=>{
  let sections;
  try {
    sections=await (await fetch(new URL('./policy.json',import.meta.url))).json();
  } catch { window.top.location.href='/data-policy'; return; }
  const dialog=add(document.querySelector('#paper'),'dialog','');
  dialog.id='askPolicy';
  dialog.setAttribute('aria-labelledby','policyHeading');
  const close=add(dialog,'button','×');
  close.setAttribute('aria-label','Close data policy');
  close.onclick=()=>dialog.close();
  add(dialog,'h2','Data Policy').id='policyHeading';
  for(const section of sections){
    add(dialog,'h3',section.title);
    add(dialog,'p',section.body);
  }
  add(dialog,'a','Google Gemini API terms ↗').href='https://ai.google.dev/gemini-api/terms';
  add(dialog,'br','');
  add(dialog,'a','Contact Braid Dynamics ↗').href='https://x.com/BraidDynamics';
  const toggle=add(dialog,'button','');
  const update=()=>{toggle.textContent=recordingOff()?'Allow website recording':'Turn off website recording'};
  update();
  toggle.onclick=()=>{
    try{
      if(recordingOff())localStorage.removeItem('qbd.analytics');
      else localStorage.setItem('qbd.analytics','off');
      update();
    }catch{toggle.textContent='Browser preference unavailable';toggle.disabled=true}
  };
  dialog.onclose=()=>dialog.remove();
  dialog.showModal();
};

const labels={queued:'In queue',retrieving:'Finding sources',reranking:'Comparing sources',generating:'Writing',validating:'Checking sources'};
function add(parent,tag,text){
  const el=document.createElement(tag);
  el.textContent=text;
  parent.append(el);
  return el;
}
function cite(parent,item){
  if(typeof item?.url!=='string'||!item.title)return;
  let url;
  try{url=new URL(item.url,'https://braiddynamics.com')}catch{return}
  if(url.origin!=='https://braiddynamics.com'||!url.pathname.startsWith('/monograph/')||url.username||url.password)return;
  const link=add(parent,'a',item.title+' ↗');
  link.href=url.href;
  link.target='_blank';
  link.rel='noopener noreferrer';
}
window.connectAsk=({panel,turns,film})=>{
  let conversation=crypto.randomUUID();
  const api=new AskQbdClient({fetchImpl:(url,options)=>{
    const headers=new Headers(options.headers);
    if(recordingOff())headers.set('X-QBD-Analytics','off');
    else headers.set('X-QBD-Conversation-Id',conversation);
    return fetch(url,{...options,headers});
  }});
  const state=panel.querySelector('.exchangeHead span');
  const submit=document.querySelector('#askForm button');
  const arrow=submit.innerHTML;
  const history=[];
  let active=null;
  state.setAttribute('role','status');
  state.textContent='Ask QBD';
  function idle(){
    clearTimeout(active?.timer);
    active=null;
    submit.innerHTML=arrow;
    submit.setAttribute('aria-label','Send question');
  }
  function stop(){
    if(!active)return;
    active.controller.abort();
    active.dots.remove();
    active.p.textContent='Response stopped.';
    state.textContent='Stopped';
    idle();
  }
  async function send(question){
    const turn=add(turns,'article','');
    add(turn,'h2',question);
    const dots=add(turn,'div','');
    dots.className='writing';
    dots.innerHTML='<i></i><i></i><i></i>';
    const p=add(turn,'p','');
    const links=add(turn,'div','');
    links.className='sources';
    links.hidden=true;
    const controller=new AbortController();
    const req={controller,p,dots,timer:setTimeout(()=>controller.abort(),55000)};
    active=req;
    turns.scrollTop=turn.offsetTop;
    submit.setAttribute('aria-label','Stop response');
    submit.innerHTML='<svg viewBox="0 0 24 24" fill="currentColor"><rect x="6" y="6" width="12" height="12" rx="2"/></svg>';
    state.textContent='Connecting';
    try{
      const result=await api.askStream({question,audience:'accessible',history:history.slice(-6)},{
        onProgress:e=>{if(active===req)state.textContent=labels[e.stage]||'Researching'},
        onDelta:e=>{if(active===req){dots.remove();p.append(e.text)}}
      },controller.signal);
      if(active!==req)return;
      if(result?.schemaVersion!==1||typeof result.answer!=='string'||!Array.isArray(result.citations))throw Error('Invalid response');
      const search=result.outcome==='search_only';
      state.textContent=search?'Source search':result.outcome==='abstention'||result.outcome==='insufficient_evidence'?'Limited evidence':result.degraded?'Limited results':'Ask QBD';
      p.textContent=search?'I found these passages in the monograph.':result.answer;
      const seen=new Set();
      for(const item of result.citations){
        if(seen.has(item.url)||seen.size===4)continue;
        seen.add(item.url);
        cite(links,item);
      }
      if(search&&!links.childElementCount)p.textContent='I couldn’t find a matching passage. Try a different question.';
      for(const v of (result.visualizations||[]).slice(0,3)){
        if(v.kind==='spectrum'&&/^[a-z0-9-]+$/.test(v.slug))add(links,'a','Explore '+v.name+' ↗').href='/spectrum#'+v.slug;
      }
      links.hidden=!links.childElementCount;
      if(result.answer&&!search){
        history.push({role:'user',content:question},{role:'assistant',content:result.answer.slice(0,800)});
        if(history.length>6)history.splice(0,2);
      }
    }catch(err){
      if(active!==req)return;
      links.replaceChildren();
      const busy=err.httpStatus===429||err.code==='OVERLOADED';
      const offline=err.httpStatus===503||err.code==='ORIGIN_UNAVAILABLE'||err instanceof TypeError;
      state.textContent=busy?'Busy':offline?'Offline':'Interrupted';
      p.textContent=busy?'Ask QBD is busy. Try again in '+(err.retryAfterSeconds||30)+' seconds.':
        offline?'Ask QBD is offline. You can still explore the videos and the monograph.':
        'The answer didn’t finish. Please try again.';
      add(links,'button','Try again').onclick=()=>{if(!active)document.querySelector('#question').value=question;else return;document.querySelector('#askForm').requestSubmit()};
      add(links,'button','Watch the videos ↓').onclick=()=>film.go(0);
      add(links,'a','Read the monograph ↗').href='/monograph/';
      links.hidden=false;
    }finally{
      dots.remove();
      if(active===req)idle();
    }
  }
  return {send,stop,busy:()=>!!active,reset(){stop();conversation=crypto.randomUUID();history.length=0;state.textContent='Ask QBD';turns.replaceChildren()}};
};
