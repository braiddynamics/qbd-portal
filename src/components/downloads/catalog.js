import catalog from '../../data/ai-downloads-info.json';
import sets from '../../data/download-sets.json';

const summaries = [
  "Establishing spacetime substrates, topological causal axioms, and quantum equilibrium.",
  "Formulating particle generations, gauge symmetries, and topological quantum computation.",
  "Unifying continuous Einstein field equations, Lorentzian time, holographic entanglements, and boundary decoding.",
  "Numerical inflationary metrics, Big Bang nucleosynthesis, and dark sector lattice defects.",
  "Exploring operational verification, non-perturbative foundations, and architectural synthesis.",
  "Citation libraries, simulation models, and the mathematical notation catalog."
];
const db = {
  ...sets,
  chapters: catalog.chapters,
  parts: catalog.parts.map((part,i)=>({...part,summary:summaries[i]})),
  book: catalog.full_book,
  packages: catalog.codebase.lean_bundles,
  lean: catalog.codebase.lean.map(m=>m.description.startsWith('Lean 4 (') && sets.headings[m.section]
    ? {...m,description:sets.headings[m.section]} : m),
};
const escapeText = s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
const pad = n=>String(n).padStart(2,'0');
const titleOf = c=>c.name.split(': ').slice(1).join(': ');
const label = text=>`<div class="label">${text}</div>`;

export function createDownloads(main) {
  const $ = selector=>main.querySelector(selector);
  let paused = false;
  const sections={book:'Monograph',lean:'Lean 4',python:'Python'};
  const size=n=>n<1024?n+' B':n<1048576?(n/1024).toFixed(1)+' KB':(n/1048576).toFixed(2)+' MB';
  const tokens=n=>n.toLocaleString('en-US')+' tokens';
  const fmt={pdf:'PDF',markdown:'Markdown',json:'JSON'};
  const route=id=>'#downloads'+(id==='book'?'':'/'+id);
  const chapterOf=m=>m.chapter==='Core'&&/\.Ch\d+$/.test(m.name)?String(Number(m.name.split('.Ch')[1])):m.chapter.replace('Ch. ','');
  const numberOf=p=>p.folder==='repo/python'?p.name.split('.')[0]:'';
  function file(url,text,n,t){
    const hint=[n&&size(n),t&&tokens(t)].filter(Boolean).join(' · ');
    return `<a href="${url}" download ${hint?'title="'+hint+'"':''}>${text}${n?` <span>${size(n)}</span>`:''}<i aria-hidden="true">↓</i></a>`;
  }
  const files=c=>`<span class="tokenCount">${tokens(c.estimated_tokens)}</span>`+
    file(c.pdf_url,'PDF',c.pdf_file_size_bytes)+file(c.url,'MD',c.file_size_bytes)+file(c.json_url,'JSON',c.json_file_size_bytes);
  const selector=(id,name,items)=>`<select id="${id}" aria-label="${name}"><option value="">${name}</option>${items.map(([v,t])=>`<option value="${v}">${t}</option>`).join('')}</select>`;
  const info=(...values)=>`<small class="metrics">${values.filter(Boolean).map(x=>`<span>${escapeText(x)}</span>`).join('')}</small>`;
  const tabs=(items,active)=>`<div class="scopeLinks" role="group" aria-label="Filter collection">${items.map(([v,t,n])=>`<button type="button" data-value="${v}" aria-pressed="${v===active}">${t} <span>${n}</span></button>`).join('')}</div>`;
  const input=(id,placeholder)=>`<input type="search" id="${id}" placeholder="${placeholder}" aria-label="${placeholder}">`;
  const collate=new Intl.Collator('en',{numeric:true});
  const unique=values=>[...new Set(values.filter(Boolean))].sort(collate.compare);
  const row=(no,title,detail,meta,links,id='')=>`<div class="source" ${id?'id="'+id+'"':''}><b>${escapeText(no)}</b><div class="fileBody"><div class="fileName">${escapeText(title)}</div>${detail?'<div class="desc">'+escapeText(detail)+'</div>':''}${meta}</div><div class="take">${links}</div></div>`;
  const kindLabel={def:'Definition',lemma:'Lemma',theorem:'Theorem',support:'Support'};
  function describe(m){
    const barrel=m.name.match(/^QBD(?:Mathlib)?\.Ch(\d+)$/);
    if(barrel)return 'Imports the '+(m.package==='core'?'Core':'Mathlib')+' modules for Chapter '+Number(barrel[1])+' · '+titleOf(db.chapters[Number(barrel[1])-1])+'.';
    if(m.description.startsWith('Lean 4 (')){
      const shared={
        'QBD.Core':'Imports the shared definitions used throughout the Core formalization.',
        'QBDMathlib.Core':'Imports shared mathematical definitions for the analytic extension.',
        'QBDMathlib.Core.Matrix':'Shared matrix definitions for the analytic extension.',
        'QBDMathlib.Core.QuantumGates':'Shared definitions for quantum gate calculations.'
      };
      if(shared[m.name])return shared[m.name];
      const chapter=Number(m.name.match(/\.Ch(\d+)/)?.[1]);
      if(chapter){
        const topic=m.name.split('.').pop().replace(/^[A-Z][\d_]+/,'').replace(/([a-z])([A-Z])/g,'$1 $2').replace(/Defs$/,' definitions').trim();
        return (topic==='definitions'?'Shared definitions':topic)+' · '+titleOf(db.chapters[chapter-1])+'.';
      }
    }
    return m.description.replace(/\$\\mathbf\{(Caus|Hist)\}(_t)?\$/g,(_,name,t)=>name+(t?'ₜ':'')).replace('$\\Lambda$','Λ').replace('$J_{auto}$','Jₐᵤₜₒ').replace('$P_{acc}$','Pₐcc');
  }
  function render(arg="book",chapter=0){
    const section=Object.hasOwn(sections,arg)?arg:'book';
    const lean=section==='lean',python=section==='python';
    const book=['pdf','markdown','json'].map(type=>db.book.find(f=>f.type===type));
    const scripts=db.python.filter(m=>numberOf(m)).sort((a,b)=>collate.compare(a.name,b.name));
    const engine=db.python.filter(m=>!numberOf(m));
    const [title,meta,links]={
      book:['Quantum<br><em>Braid Dynamics</em>',`Complete monograph · ${db.chapters.length} chapters and appendices`,book.map(f=>file(f.url,fmt[f.type],f.file_size_bytes,f.estimated_tokens)).join('')],
      lean:['Lean 4<br><em>Formal proofs</em>',`Lean ${db.version} · ${db.lean.length} modules across two packages`,file(db.leanBundle.filename,'Both packages · ZIP',db.leanBundle.size)],
      python:['Python<br><em>Source code</em>',`${engine.length} model, simulation and test files · ${scripts.length} section scripts`,file(db.pythonBundle.filename,'All '+db.python.length+' files · ZIP',db.pythonBundle.size)],
    }[section];
    const shell=`<div class="edition" data-part="${section}">
      <section class="volume"><div><h1>${title}</h1><p>${meta}</p><div class="take">${links}</div></div><div id="weave" aria-hidden="true"></div></section>
      <div class="collections"><nav aria-label="Download collections">${Object.entries(sections).map(([id,name])=>`<a href="${route(id)}" ${id===section?'aria-current="page"':''}>${name}</a>`).join('')}</nav></div>
      <section class="catalog"></section></div>`;
    if (main) main.innerHTML=shell;
    const el=main && $('.catalog');
    function explorer(id,title,items,options){
      const {module=false,runner=false,description='',bundle}=options;
      const chapterId=runner?'engineChapter':'ch';
      const nameId=runner?'engineNeedle':'needle';
      const chapters=unique(items.map(module?chapterOf:numberOf));
      const zip=bundle?db.pythonBundles[bundle]:null;
      const filters=module?[['core','QBD Core'],['mathlib','QBDMathlib']]:runner?[['model','Model'],['simulations','Simulations'],['tests','Tests']]:[];
      const by=m=>module?m.package:m.folder;
      const groups=[['','All',items.length],...filters.map(([v,t])=>[v,t,items.filter(m=>by(m)===v).length])];
      const placeholder=module?'Search modules or sections':runner?'Search the simulation model':'Search topics, filenames or sections';
      const view=document.createElement('section');
      view.className='fileExplorer';
      view.innerHTML=`<div class="setHeading"><h2>${title}</h2>${zip?`<div class="take">${file(zip.filename,items.length+' files · ZIP',zip.size)}</div>`:''}</div>
        ${description?`<p class="setNote">${description}</p>`:''}
        <div class="filterbar">${filters.length?tabs(groups,''):''}<div class="searchline">
        ${input(nameId,placeholder)}
        ${chapters.length?selector(chapterId,'All chapters',chapters.map(c=>[c,c==='Core'?'Shared core':'Chapter '+c])):''}
        ${module?selector('kind','All types',Object.entries(kindLabel)):''}
        ${!runner?selector('recorded','Output filter',[['yes','With console output'],['no','Source only']]):''}</div></div>
        <div class="resultBar"><small role="status"></small><button type="button" hidden>Clear filters ×</button></div>
        <div class="scrollFiles" id="${id}" role="region" aria-label="${title}" tabindex="0"></div>`;
      el.append(view);
      const get=s=>view.querySelector(s),body=get('.scrollFiles'),query=get('input'),ch=get('#ch'),kind=get('#kind'),recorded=get('#recorded');
      const buttons=[...view.querySelectorAll('[data-value]')],reset=get('.resultBar button');
      let active='';
      if(ch&&chapters.includes(String(chapter)))ch.value=chapter;
      const prepared=items.map(m=>({m,description:module?describe(m):m.description,search:[m.name,m.title,m.description,m.section,m.filename,m.kind,m.folder,m.chapter,module?describe(m):''].join(' ').toLowerCase()}));
      function list(){
        const q=query.value.trim().toLowerCase();
        for(const button of buttons)button.setAttribute('aria-pressed',String(button.dataset.value===active));
        const matches=prepared.filter(({m,search})=>(!active||by(m)===active)&&(!ch?.value||ch.value===(module?chapterOf(m):numberOf(m)))&&(!kind?.value||kind.value===m.kind)&&(!recorded?.value||Boolean(m.output||m.output_url)===(recorded.value==='yes'))&&search.includes(q));
        reset.hidden=!(active||q||ch?.value||kind?.value||recorded?.value);
        get('[role=status]').textContent=matches.length+' of '+items.length+(module?' modules':' files');
        body.innerHTML=matches.map(({m,description})=>{
          const output=m.output_url||m.output;
          const no=module?m.section||(chapterOf(m)==='Core'?'Shared':'Ch. '+chapterOf(m)):runner?({model:'Model',simulations:'Runner',tests:'Test'})[m.folder]:m.name.slice(0,-3);
          const meta=info(module?(m.package==='core'?'QBD Core':'QBDMathlib'):'',module&&m.section?m.chapter:!module&&!runner?m.name:'',module?kindLabel[m.kind]:'',size(m.file_size_bytes??m.size),tokens(m.estimated_tokens));
          return row(no,module||runner?m.name:description,module||runner?description:'',meta,file(m.url,'Source file')+(output?file(output,'Console output'):''));
        }).join('')||'<p class="empty">No files match these filters.</p>';
        body.scrollTop=0;
      }
      for(const b of buttons)b.onclick=()=>{active=b.dataset.value;list()};
      for(const control of view.querySelectorAll('input,select'))control.oninput=list;
      reset.onclick=()=>{active='';for(const c of view.querySelectorAll('input,select'))c.value='';list();query.focus({preventScroll:true})};
      list();
      if(chapter&&ch?.value)requestAnimationFrame(()=>view.scrollIntoView({block:'start'}));
    }
    if(lean){
      el.innerHTML=`<section class="packages"><h2>Source packages</h2><div class="packagePair">${db.packages.map(pkg=>{
        const core=pkg.id==='core';
        return `<article><div class="setHeading"><h3>${core?'QBD Core':'QBDMathlib'}</h3><div class="take">${file(pkg.url,'ZIP',pkg.file_size_bytes)}</div></div>
        ${info(pkg.module_count+' modules',core?'No external dependencies':'Requires QBD Core and Mathlib '+db.version)}
        <p class="setNote">${escapeText(pkg.description)}</p></article>`;
      }).join('')}</div></section>
      <section class="buildLocal"><h3>Building locally</h3><div><p>Extract both packages side by side. Build <code>lean/</code> first, then <code>lean-mathlib/</code> with Lean ${db.version}.</p>
      <small>For the extension, install Mathlib ${db.version} and its dependencies locally first. The ZIP files exclude dependency caches.</small></div>
      <pre><code>cd lean
lake --offline build
cd ../lean-mathlib
lake --offline build</code></pre></section>`;
      explorer('archive','Modules',db.lean,{module:true});
      return;
    }
    if(python){
      el.innerHTML=`<div class="jumpSets"><button type="button" data-jump="engine">Simulation model <span>${engine.length}</span> ↓</button><button type="button" data-jump="archive">Section scripts <span>${scripts.length}</span> ↓</button></div>`;
      for(const b of el.querySelectorAll('[data-jump]'))b.onclick=()=>{
        const view=document.getElementById(b.dataset.jump).closest('.fileExplorer');
        view.scrollIntoView({block:'start',behavior:paused?'instant':'smooth'});
        view.querySelector('input').focus({preventScroll:true});
      };
      explorer('engine','Simulation model',engine,{runner:true,bundle:'engine',description:'The physics library, simulation runners and tests share a folder structure. Download them together to keep imports intact.'});
      explorer('archive','Section scripts',scripts,{bundle:'sections',description:'Individual calculations from the monograph, organized by section. Some excerpts need surrounding code. Saved console output is available for '+scripts.filter(m=>m.output).length+' scripts.'});
      return;
    }
    const lookup=`<div class="lookup"><h2>Parts & chapters</h2><div class="searchline">${input('needle','Search chapters or parts')}</div></div>
      <div id="hits" role="status"></div><div id="archive"></div>
      <div class="tokenNote">*Token size is approximate based on the markdown version</div>`;
    const ends=[0,5,10,18,25,28,28];
    function parts(q){
      const match=s=>s.toLowerCase().includes(q);
      const results=db.chapters.filter(m=>match(m.name)||q===pad(m.chapter_number));
      return db.parts.map((part,i)=>{
          const subset=db.chapters.slice(ends[i],ends[i+1]);
          const all=match(part.name)||match(part.summary);
          const rows=all?subset:subset.filter(c=>results.includes(c));
          if(!rows.length&&!all)return '';
          const title=titleOf(part).split(' (')[0];
          const range=subset.length?' (Chapters '+(ends[i]+1)+'–'+ends[i+1]+')':'';
          const description=part.summary;
          return `<section class="bookPart">
            <div class="source partHeading">
              ${label('Part '+['I','II','III','IV','V','VI'][i])}
              <div><h3>${escapeText(title)}${range}</h3><div class="partSummary">${escapeText(description)}</div></div>
              <div class="take">${files(part)}</div>
            </div>
            ${rows.map(m=>{
              const n=String(m.chapter_number);
              const related=[['lean',db.lean.filter(x=>chapterOf(x)===n).length],['python',scripts.filter(x=>numberOf(x)===n).length]]
                .filter(([,total])=>total).map(([id,total])=>`<a href="${route(id)}/${n}">${total} ${id==='lean'?'Lean module':'Python script'}${total===1?'':'s'} ↗</a>`).join('');
              return row(pad(n),titleOf(m),'',`<small class="related">${related}</small>`,files(m),'chapter-'+n);
            }).join('')}</section>`;
        }).join('');
    }
    if (!main) return shell.replace('<section class="catalog"></section>',
      ()=>'<section class="catalog">'+lookup.replace('<div id="archive"></div>',()=>'<div id="archive">'+parts('')+'</div>')+'</section>');
    el.innerHTML=lookup;
    const query=$('#needle');
    function list(){
      const html=parts(query.value.trim().toLowerCase());
      $('#hits').textContent=html?'':'No matches. Try a different search.';
      $('#archive').innerHTML=html;
    }
    query.oninput=list;
    list();
    if(chapter)requestAnimationFrame(()=>$('#chapter-'+chapter)?.scrollIntoView({block:'center'}));
  }
  // Draw ruled surfaces along three phase-shifted paths. Each thread carries a traveling point.
  function animate(){
    const host=$('#weave'),canvas=document.createElement('canvas');
    host.append(canvas);
    const ctx=canvas.getContext('2d'),{sin,cos,PI,exp}=Math;
    let w,h,frame=0,t=0,last=0,inside=false,visible=false,x=.5,y=.5,focus=0;
    const variant=Object.keys(sections).indexOf($('.edition').dataset.part);
    function wake(){if(!frame)frame=requestAnimationFrame(draw)}
    function draw(now){
      frame=0;
      if(!visible||!w)return;
      const dt=Math.min(.075,(now-last)/1000);
      if(!paused&&dt<.029){wake();return}
      last=now;
      if(!paused&&!inside)t+=dt;
      focus=paused?0:focus+(Number(inside)-focus)*(1-exp(-dt*8));
      ctx.clearRect(0,0,w,h);
      ctx.globalCompositeOperation='lighter';
      const hues=['#328eff','#1ae5bd','#ff9752'];
      const amp=h*.33;
      function point(u,v,k){
        const a=u*(8.1+variant*.65)-t*.31+k*2*PI/3+variant;
        const b=v*(1.13+.41*cos(5*u+t*.35));
        const z=cos(a+b);
        const px=w*(u+.042*sin(a+b)+.032*v*cos(a*.7));
        const py=h*.5+amp*(.84*sin(a+b)+.21*sin(13*u+t*.51)+v*.33*cos(a*.51+t*.3));
        const r=focus*exp(-((px/w-x)**2*48+(py/h-y)**2*15));
        return [px+(px-w*x)*r*.48,py+(py-h*y)*r*.55,z,r];
      }
      for(let k=0;k<3;k++){
        const grad=ctx.createLinearGradient(0,0,w,0);
        grad.addColorStop(0,hues[(k+1)%3]);grad.addColorStop(.52,hues[k]);grad.addColorStop(1,hues[(k+2)%3]);
        ctx.strokeStyle=grad;ctx.fillStyle=hues[k];
        for(let j=0;j<46;j++){
          const v=j/22.5-1;
          ctx.beginPath();
          for(let i=-8;i<=128;i++){
            const [px,py]=point(i/120,v,k);ctx.lineTo(px,py);
          }
          ctx.lineWidth=j%9===0?1.12:.68;ctx.globalAlpha=.26+.13*cos(v*4+t*.4);ctx.stroke();
          const u=(j*.618+k*.17+t*.057)%1;
          const [px,py,z,r]=point(u,v,k);
          ctx.globalAlpha=.63+.32*z;
          ctx.beginPath();ctx.arc(px,py,1.18+.54*z+r*2,0,2*PI);ctx.fill();
          if(j%6===0||r>.3){
            const g=ctx.createRadialGradient(px,py,0,px,py,10+r*16);
            g.addColorStop(0,hues[k]+'88');g.addColorStop(1,hues[k]+'00');
            ctx.fillStyle=g;ctx.fillRect(px-26,py-26,52,52);ctx.fillStyle=hues[k];
          }
        }
      }
      if(!paused&&(!inside||focus<.999))wake();
    }
    const resize=new ResizeObserver(()=>{
      w=host.clientWidth;h=host.clientHeight;
      const ratio=Math.min(2,devicePixelRatio);
      canvas.width=w*ratio;canvas.height=h*ratio;
      ctx.setTransform(ratio,0,0,ratio,0,0);wake();
    });
    const view=new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;wake()});
    resize.observe(host);view.observe(host);
    canvas.onpointerenter=canvas.onpointermove=e=>{inside=true;x=e.offsetX/w;y=e.offsetY/h;wake()};
    canvas.onpointerleave=canvas.onpointercancel=()=>{inside=false;wake()};
    return {wake,stop(){resize.disconnect();view.disconnect();cancelAnimationFrame(frame)}};
  }
  function mount(){
    const motion = window.matchMedia('(prefers-reduced-motion: reduce)');
    let art;
    let previous;
    function navigate(){
      if(previous===location.hash)return;
      const [,tab,chapter]=location.hash.split('/');
      art?.stop();
      paused=motion.matches;
      render(tab,Number(chapter)||0);
      art=animate();
      if(previous!==undefined && !chapter)window.scrollTo(0,0);
      previous=location.hash;
    }
    function changeMotion(){paused=motion.matches;art.wake()}
    navigate();
    motion.addEventListener('change',changeMotion);
    window.addEventListener('hashchange',navigate);
    return ()=>{
      window.removeEventListener('hashchange',navigate);
      motion.removeEventListener('change',changeMotion);
      art.stop();
    };
  }
  return {render,mount};
}

