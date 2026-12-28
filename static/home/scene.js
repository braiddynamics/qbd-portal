'use strict';
// Shared topology and two different spatial layouts for the k=3 tree.
const spectrumScenes=(()=>{
  const {sin,cos,PI,hypot,abs,max,min,exp}=Math,tau=2*PI;
  const clamp=x=>min(1,max(0,x)),smooth=x=>clamp(x)**2*(3-2*clamp(x));
  const lerp=(x,y,t)=>x+(y-x)*t;
  const between=(a,b,t)=>a.map((x,i)=>lerp(x,b[i],t));
  // Each branch gets a sector of solid angle. Alternate the splitting plane
  // so the outer generations have room to separate in depth.
  const tree=[{parent:-1,depth:0,az:0,el:0,point:[0,0,0]}];

  for(let i=0;i<tree.length;i++){
    const p=tree[i],depth=p.depth+1;
    if(depth>7)break;
    for(let j=0;j<(i?2:3);j++){
      const sign=j?1:-1;
      const az=i?p.az+sign*(depth%2===0?PI/(6*2**(depth/2-1)):.055):j*tau/3-PI/2;
      const el=p.el+(depth===1?0:sign*(depth%2?.53/2**((depth-3)/2):.048));
      const radius=[0,.265,.485,.65,.795,.93,1.055,1.165][depth];
      const point=[radius*cos(az)*cos(el),radius*sin(az)*cos(el),radius*sin(el)];

      tree.push({parent:i,depth,az,el,point});
    }
  }
  const cycle=[0,1,4,0];
  return {tree,cycle};
})();
'use strict';
// Numerical inputs come from the Spectrum records and the matching sections of the local text.
const spectrumModel=(()=>{
  const {sin,cos,PI,sqrt,exp}=Math,tau=2*PI;
  const r=exp(-.40*.029*2)/3;
  const mixing=r/(1+r);
  const flux=x=>(1/64+9*x*x)*exp(-6*x/sqrt(2*PI))-.5*x*(1+6*(Math.E-1)*x);
  let lo=0,hi=.1;
  for(let k=0;k<60;k++){
    const mid=(lo+hi)/2;
    if(flux(mid)>0)lo=mid;else hi=mid;
  }
  const rho=(lo+hi)/2;
  return {rho,flux};
})();
const $ = s => document.querySelector(s);
const main = $('main');
const pad = n=>String(n).padStart(2,'0');
const escapeText = s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;');
const label = text=>`<div class="label">${text}</div>`;
const range = n=>Array.from({length:n},(_,i)=>i);
const svg = (w,h,name,content)=>`<svg viewBox="0 0 ${w} ${h}" role="img" aria-label="${name}" xmlns="http://www.w3.org/2000/svg">${content}</svg>`;
$('#menu').onclick=e=>{
  const open=$('nav').classList.toggle('open');
  e.currentTarget.setAttribute('aria-expanded',open);
  e.currentTarget.textContent=open?'Close −':'Menu +';
};
'use strict';
window.fieldEdition=(()=>{
  const {sin,cos,exp,PI}=Math;
  const clamp=x=>Math.min(1,Math.max(0,x));
  const ease=x=>clamp(x)**2*(3-2*clamp(x));
  const mix=(x,y,t)=>x+(y-x)*t;
  let refresh=()=>{};
  function randomSource(){
    let seed=24751;
    return ()=>((seed=seed*16807%2147483647)/2147483647);
  }
  // The diagonal band is a projected lattice. Nearby vertices reveal their
  // actual neighbors, with a lens falloff in screen space.
  function background(canvas,wake){
    const rand=randomSource();
    const stars=range(5800).map(()=>[rand(),rand(),rand(),rand(),rand()]);
    const cols=66,rows=22;
    const nodes=range(cols*rows).map((_,i)=>({
      u:(i%cols+.45*(Math.floor(i/cols)%2)+rand()*.28)/cols,
      v:(Math.floor(i/cols)+rand()*.4)/rows,weight:rand(),x:0,y:0
    }));
    let mx=-2000,my=0,px=mx,py=0,hover=false,hold=0,speed=1,flash=-10;
    let clock=0,origin=[0,0];
    function locate(e){
      if(paused)return;
      mx=e.offsetX;my=e.offsetY;
      if(!hover){px=mx;py=my}
      hover=e.pointerType==='mouse'||e.buttons;
      hold=0;
    }
    canvas.addEventListener('pointermove',locate);
    function burst(x,y){
      if(paused)return;
      origin=[x,y];flash=clock;wake();
    }
    canvas.addEventListener('pointerdown',e=>{
      locate(e);burst(e.offsetX,e.offsetY);
    });
    canvas.addEventListener('pointerleave',()=>{hover=false;wake()});
    canvas.addEventListener('pointerup',e=>{if(e.pointerType!=='mouse')hover=false});
    canvas.addEventListener('pointercancel',()=>hover=false);
    function rate(dt){
      clock+=dt;hold+=dt;
      const focused=hover&&hold>.36&&(canvas.askPose||mx>canvas.clientWidth*(canvas.clientWidth>740?.45:0));
      speed=mix(speed,focused?0:1,1-exp(-dt*8));
      return speed<.008?0:speed;
    }
    function draw(ctx,w,h,t,sprites){
      const mobile=w<=740;
      const radius=Math.min(71,w*.12),r2=radius*radius;
      px=mix(px,mx,.17);py=mix(py,my,.17);
      const lens=hover?1:1-ease(hold*1.6);
      const wave=(clock-flash)*.95;
      const color=night?'#81cfff':'#126678';
      const ink=night?'#ffffff':'#002b54';
      const warm=night?'#ffd6ac':'#ce4527';
      const horizon=u=>(canvas.askPose?.55-.34*u:.79-.37*u)+.103*sin(7*u+.32*t)+.04*cos(13*u-.25*t);
      ctx.save();
      ctx.globalCompositeOperation=night?'lighter':'source-over';
      for(const [u,v,r,s,k] of stars){
        const x=(u-.06+.12*u+.021*sin(7*s+t*.2))*w;
        const f=canvas.askPose?.91:mobile?.8:ease((u-.3)*3.5);
        const y=h*(horizon(u)+(v-.5)*(.04+1.27*r*r)+.02*sin(t*.45+s*13+u*9));
        const d2=(x-px)**2+(y-py)**2;
        const focus=d2<r2?lens*(1-d2/r2)**2:0;
        const a=(.23+.62*k)*(.8+.2*cos(t*1.65+49*v));
        const size=(.35+1.45*s**5+focus*1.9)*(mobile?.77:1);
        ctx.fillStyle=s>.97?warm:r>.54?ink:color;
        ctx.globalAlpha=clamp(f*(a*(night?.89:.64)+focus));
        ctx.fillRect(x+(x-px)*focus*.32,y+(y-py)*focus*.32,size,size);
        if(night&&(s>.977||focus>.48)){
          const l=size*(3+6*k);
          ctx.drawImage(sprites[k>.75?5:1],x+(x-px)*focus*.32-l*.5,y+(y-py)*focus*.32-l*.5,l,l);
        }
      }
      for(const node of nodes){
        const {u,v}=node;
        const x=w*(u+.012*cos(t*.21+v*6)),y=h*(horizon(u)+(v-.5)*.9+.034*sin(t*.5+v*7));
        const d2=(x-px)**2+(y-py)**2;
        const intensity=lens*clamp(1-d2/r2)**2;
        let ripple=0;
        if(wave<1.5){
          const delta=Math.hypot(x-origin[0],y-origin[1])-wave*w*.275;
          ripple=exp(-delta*delta/300)*clamp(1-wave*.68);
        }
        node.x=x+((x-px)*intensity+(x-origin[0])*ripple)*.34;
        node.y=y+((y-py)*intensity+(y-origin[1])*ripple)*.34;
        node.level=clamp(intensity+ripple);
      }
      ctx.lineWidth=.85;
      for(let i=0;i<nodes.length;i++){
        const {x,y,level,weight,u}=nodes[i];
        const fade=canvas.askPose?.85:mobile?.8:ease((u-.29)*4);
        if(level>.015){
          ctx.beginPath();
          for(const j of [i+1,i+cols,i+cols+(Math.floor(i/cols)%2?1:-1)]){
            const b=nodes[j];
            if(b&&Math.abs(b.u-u)<.045){ctx.moveTo(x,y);ctx.lineTo(b.x,b.y)}
          }
          ctx.strokeStyle=color;ctx.globalAlpha=.82*level;ctx.stroke();
        }
        if(weight<.7&&level<.025)continue;
        const size=.42+weight+level*1.25;
        ctx.globalAlpha=clamp(fade*(.14+.54*weight)+level);
        ctx.fillStyle=weight>.92?warm:color;
        ctx.beginPath();ctx.arc(x,y,size,0,PI*2);ctx.fill();
        if(night&&(level>.2||weight>.975)){
          const r=size*6;
          ctx.drawImage(sprites[weight>.92?5:2],x-r,y-r,r*2,r*2);
        }
      }
      ctx.restore();
    }
    return {rate,draw,burst,resting:()=>speed<.008&&hover&&clock-flash>1.5};
  }

  // Start from a triangulated rectangle and lift its vertices onto a smooth
  // height field. Connections stay fixed as the projected surface folds.
  function landscape(canvas){
    const ctx=canvas.getContext('2d'),rand=randomSource();
    let cols,rows,verts,w,h,frame,last=0,time=0,visible=false,active=false;
    let blend=.56,mx=.48,my=.5,focus=0;

    const ramps=[['#4644b8','#007793','#009c86','#cb5b29'],
      ['#6e8fff','#57e6ff','#7cfdd4','#ffe2a3']].map(stops=>range(193).map(i=>{
        const start=Math.min(2,Math.floor(i/64));
        return 'rgb('+[1,3,5].map(j=>{
          const channel=k=>parseInt(stops[k].slice(j,j+2),16);
          return Math.round(mix(channel(start),channel(start+1),i/64-start));
        }).join(',')+')';
      }));
    function size(){
      w=canvas.clientWidth;h=canvas.clientHeight;
      const dpr=Math.min(devicePixelRatio,1.65);
      canvas.width=w*dpr;canvas.height=h*dpr;ctx.setTransform(dpr,0,0,dpr,0,0);
      cols=Math.max(40,Math.min(110,Math.round(w/12)));rows=w<600?30:46;
      verts=range(rows*cols).map((_,i)=>({u:(i%cols)/(cols-1),v:Math.floor(i/cols)/(rows-1),
        a:rand()-.5,b:rand()-.5,c:rand(),x:0,y:0,z:0}));
      wake();
    }
    function plot(){
      ctx.clearRect(0,0,w,h);
      const form=ease((blend-.35)/.59),connect=ease((blend-.18)/.32);
      const scatter=1-ease(blend/.35);
      const cx=mx*w,cy=my*h;
      for(const p of verts){
        const {u,v,a,b}=p;
        const across=(u-.5)*(1.05+v*.33);
        const rise=.15*sin(7.3*across+v*3.2+time*.27)+.112*cos(4*across-6*v+time*.19)+
          .043*sin(across*14+v*7-time*.31);
        const x=(.5+across+(.06*scatter+.005*(1-form))*a)*w;
        const y=(.53+(v-.5)*.58+(.45*scatter+.012*(1-form))*b+rise*form)*h;
        const d=Math.hypot(x-cx,y-cy)/Math.min(w*.36,h*.6);
        p.local=focus*exp(-3*d*d);
        p.x=x+(x-cx)*p.local*.29;
        p.y=y-h*.17*p.local;
        p.z=rise*form-.23*p.local;
      }
      const colors=ramps[+night];
      const alpha=night?.92:.8;
      for(let j=0;j<rows;j++){
        for(let k=0;k<cols;k++){
          const i=j*cols+k,p=verts[i];
          const f=clamp(.48-1.6*p.z+.18*sin(p.u*7+time*.4));
          const tone=colors[Math.round(f*192)];
          const weight=.18+.8*p.v;
          if(j&&k&&connect>.002){
            const left=verts[i-1],back=verts[i-cols],diag=verts[i-cols-1];
            ctx.strokeStyle=tone;ctx.fillStyle=tone;
            ctx.beginPath();ctx.moveTo(left.x,left.y);ctx.lineTo(p.x,p.y);
            ctx.lineTo(back.x,back.y);ctx.lineTo(diag.x,diag.y);ctx.closePath();
            if(form>.01){
              ctx.globalAlpha=alpha*form*(.08+.3*f+.17*p.local);ctx.fill();
            }
            ctx.beginPath();ctx.moveTo(left.x,left.y);ctx.lineTo(p.x,p.y);
            ctx.lineTo(back.x,back.y);ctx.lineTo(left.x,left.y);
            ctx.lineWidth=.52+p.local;
            ctx.globalAlpha=clamp((.22+.52*weight+.3*p.local)*connect);
            ctx.stroke();
          }
          const point=(1.1+1.75*p.c**4)*(1-.74*form)+p.local*2;
          ctx.globalAlpha=clamp(weight*.65+p.c*.43+p.local);
          ctx.fillStyle=p.local>.48?(night?'white':'#922f15'):tone;
          ctx.fillRect(p.x-point*.5,p.y-point*.5,point,point);
        }
      }
      ctx.globalAlpha=1;
    }
    function tick(now){
      frame=0;if(!visible||document.hidden)return;
      const elapsed=(now-last)/1000;
      const dt=Math.min(.06,elapsed);
      if(dt>.028||paused||active){
        last=now;
        if(!paused&&!active){
          time+=dt;
          blend=mix(blend,.52+.48*sin(.43*time+.08),1-exp(-dt*8));
        }
        focus=paused?0:mix(focus,Number(active),1-exp(-elapsed*8));
        plot();
      }
      if(!paused&&(!active||Math.abs(focus-Number(active))>.001))wake();
    }
    function wake(){if(!frame)frame=requestAnimationFrame(tick)}
    const ro=new ResizeObserver(size);
    const io=new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;wake()});
    ro.observe(canvas);io.observe(canvas);
    document.addEventListener('visibilitychange',wake);
    function inspect(e){
      mx=e.offsetX/w;my=e.offsetY/h;
      active=true;
      wake();
    }
    canvas.onpointerenter=canvas.onpointerdown=inspect;
    canvas.onpointermove=inspect;
    canvas.onpointerleave=canvas.onpointercancel=()=>{active=false;wake()};
    canvas.onpointerup=e=>{if(e.pointerType!=='mouse'){active=false;wake()}};
    size();
    refresh=wake;
    refresh();
    return ()=>{ro.disconnect();io.disconnect();cancelAnimationFrame(frame);
      document.removeEventListener('visibilitychange',wake);refresh=()=>{}};
  }

  // Adapt the original DagGraphic and BraidGraphic paths to a common scale.
  function miniature(i,viewBox='0 0 200 220'){
    const paths=[
      ['M50 140L100 40L150 140Z'],
      ['M100 200V160C100 140 150 140 150 120V20','M50 200V100C50 80 100 80 100 60V20',
       'M150 200V160C150 140 100 140 100 120V100C100 80 50 80 50 60V20'],
      ['M18 110Q60 20 100 110T182 110','M18 110Q60 200 100 110T182 110']
    ][i];
    const strokes=paths.map((d,k)=>{
      const erase=i===1&&k===2?'<path d="'+d+'" stroke="var(--bg)" stroke-width="18"/>':'';
      return erase+'<path d="'+d+'" stroke="var(--r'+k+')" stroke-width="3.5"/>'+
        '<path class="tracer" pathLength="100" d="'+d+'" stroke="var(--r'+(k+1)%3+')" stroke-width="7" style="animation-delay:-'+k*.76+'s"/>';
    }).join('');
    const nodes=i===0?[[50,140],[100,40],[150,140]]:i===1?[[50,200],[100,200],[150,200],[50,20],[100,20],[150,20]]:[[18,110],[100,110],[182,110]];
    const art='<g fill="none" stroke-linecap="round" stroke-linejoin="round">'+strokes+'</g>'+
      nodes.map(([x,y],k)=>'<circle cx="'+x+'" cy="'+y+'" r="7" fill="var(--bg)" stroke="var(--r'+k%3+')" stroke-width="4"/>').join('');
    return '<svg viewBox="'+viewBox+'" aria-hidden="true">'+art+'</svg>';
  }
  return {background,landscape,miniature,refresh:()=>refresh()};
})();
const fieldEdition=window.fieldEdition;
// The local film slate is editorial data. Only published films load a player, on click.
window.qbdFilms=(divider,opts)=>{
  const parts=[
    ['What if space isn’t fundamental?','','vT3vW-tcad8'],
    ['How to Boot a Universe from 3 Rules','','VRO2EDy0Hmw'],
    ['A Self Aware Quantum Graph','','oEK2juBxHTI'],
    ['Geometrogenesis','When a Network Freezes into Space','vLbsN4pOzlo'],
    ['Topological Scars','How Braided Graphs Become Matter, Spin, Charge, and Mass',null],
    ['The Architecture of Force','From Ribbon Swaps to Higgs Viscosity and Penta-Ribbon Unification',null],
    ['Hidden Shortcuts','Bi-Metric Wormholes, Bell Violations, and the Quantum Eraser',null],
    ['The Holographic Engine','Surface Codes, Emergent Gravity, and Moving Cuts',null]
  ];
  const lengths=['01:34','05:52','05:33','07:22'];
  const filmRows=parts.map(([title,sub,id],i)=>`
    <section class="filmTile" data-film="${i}" tabindex="-1">
      <div class="filmArt">
        <canvas aria-hidden="true"></canvas>
        ${id?`<button class="playFilm" aria-label="Play ${title}">
          <img alt="" loading="lazy" decoding="async" referrerpolicy="no-referrer" data-video="${id}">
          <svg aria-hidden="true" viewBox="0 0 24 24"><path fill="currentColor" d="M7 4L21 12 7 20Z"/></svg>
        </button>`:''}
      </div>
      <div class="cineTag">QBD Films &nbsp; / &nbsp; ${pad(i)}${id?' &nbsp; · &nbsp; '+lengths[i]:''}</div>
      <h3>${title}</h3>${sub?'<p>'+sub+'</p>':''}
    </section>`);
  divider.insertAdjacentHTML('afterend',`<section class="cinema" aria-label="Films">
    <div class="filmGrid">${filmRows.slice(0,4).join('')}</div>
    <h2>In development</h2>
    <div class="filmGrid">${filmRows.slice(4).join('')}</div>
    <dialog id="cinemaPlayer" aria-label="Film player">
      <button aria-label="Close video" autofocus>×</button><div></div>
    </dialog>
  </section>`);
  const dialog=$('#cinemaPlayer');
  const screens=[...document.querySelectorAll('.cinema [data-film]')];
  const cleanups=screens.map((screen,i)=>animateArt(screen,i,opts));
  function openFilm(i){
    const [title,,id]=parts[i];
    if(!id)return;
    const player=document.createElement('iframe');
    player.title=title;
    player.allow='autoplay; encrypted-media; picture-in-picture; fullscreen';
    player.allowFullscreen=true;
    player.referrerPolicy='strict-origin-when-cross-origin';
    player.src='https://www.youtube-nocookie.com/embed/'+id+'?autoplay=1';
    dialog.querySelector('div').replaceChildren(player);
    dialog.showModal();
  }
  screens.forEach((screen,i)=>{
    const play=screen.querySelector('.playFilm');
    if(!play)return;
    play.onclick=()=>openFilm(i);
    const image=play.querySelector('img');
    const sizes=['maxresdefault','mqdefault'];
    function loadCard(){
      const size=sizes.shift();
      if(size)image.src='https://i.ytimg.com/vi/'+image.dataset.video+'/'+size+'.jpg';
      else image.remove();
    }
    image.onerror=loadCard;
    image.onload=()=>{
      if(image.naturalWidth<300)loadCard();
      else image.classList.add('ready');
    };
    loadCard();
  });
  dialog.querySelector('button').onclick=()=>dialog.close();
  dialog.onclick=e=>{if(e.target===dialog)dialog.close()};
  dialog.onclose=()=>dialog.querySelector('div').replaceChildren();
  return {
    go(i){
      const target=screens[i].querySelector('button')||screens[i];
      target.focus({preventScroll:true});
      screens[i].scrollIntoView({behavior:paused?'instant':'smooth',block:'center'});
    },
    stop(){dialog.close();cleanups.forEach(stop=>stop())}
  };
};

function animateArt(screen,scene,opts){
  const c=screen.querySelector('canvas'),ctx=c.getContext('2d');
  let show=false,clock=0,frame,last=0,px=.62,py=.53;
  const {sin,cos,PI}=Math;
  let seed=40;
  const rand=()=>((seed=Math.imul(1664525,seed)+1013904223>>>0)/4294967296);
  const stars=range(1600).map(()=>[rand(),rand(),rand(),rand()]);
  // Reuse glow sprites instead of allocating a gradient at every vertex.
  const sparks=new Map();
  function spark(x,y,r,color,brightness=1){
    if(!sparks.has(color)){
      const sprite=document.createElement('canvas');
      sprite.width=sprite.height=48;
      const g=sprite.getContext('2d'),light=g.createRadialGradient(24,24,0,24,24,24);
      light.addColorStop(0,'#ffffff');light.addColorStop(.09,color);
      light.addColorStop(.24,color+'88');light.addColorStop(1,color+'00');
      g.fillStyle=light;g.fillRect(0,0,48,48);sparks.set(color,sprite);
    }
    ctx.globalAlpha=brightness;
    ctx.drawImage(sparks.get(color),x-r,y-r,2*r,2*r);
    ctx.globalAlpha=1;
  }
  const tau=2*PI,clamp=x=>Math.min(1,Math.max(0,x));
  const smooth=x=>clamp(x)**2*(3-2*clamp(x));
  // 00 — three framed strips condense out of a field of unbound events.
  // Use the same depth order for the filament strokes and their traveling lights.
  function matter(w,h,t){
    const colors=['#49efd7','#6a9eff','#ffae72'];
    const columns=104,points=[],strips=[];
    const angle=.26*(py-.5)+.09*sin(t*.47);
    for(let j=0;j<3;j++){
      const rail=[];
      for(let k=0;k<=columns;k++){
        const u=k/columns,x=u*2-1,phase=2.13*PI*x+tau*j/3-t*.86;
        const z=cos(phase),twist=phase*.84+1.3*j+t*.24;
        const y=.217*sin(phase)+.067*sin(3.2*x-t*.48)-angle*x;
        const fade=smooth((1-Math.abs(x))/.39);
        const q={x:w*u,y:h*(.50+y),z,fade,span:h*(.032+.036*Math.abs(cos(twist)))*(1+.2*z)};
        rail.push(q);
        if(k)strips.push([rail[k-1],q,j]);
      }
      points.push(rail);
    }
    strips.sort((a,b)=>a[1].z-b[1].z);
    for(const [a,b,j] of strips){
      const shade=b.fade*(.65+.35*b.z);
      if(shade<.005)continue;
      ctx.globalCompositeOperation='source-over';
      ctx.globalAlpha=.93*b.fade;
      ctx.beginPath();ctx.moveTo(a.x-.4,a.y-a.span);ctx.lineTo(b.x+.4,b.y-b.span);
      ctx.lineTo(b.x+.4,b.y+b.span);ctx.lineTo(a.x-.4,a.y+a.span);
      ctx.closePath();ctx.fillStyle='#061529';ctx.fill();
      ctx.globalCompositeOperation='lighter';
      ctx.strokeStyle=colors[j];
      for(let i=-6;i<=6;i++){
        const edge=Math.abs(i)===6;
        ctx.globalAlpha=shade*(edge?.95:.25+.18*cos(i*2+t*1.8));
        ctx.lineWidth=edge?1.4:.85;
        ctx.beginPath();ctx.moveTo(a.x,a.y+a.span*i/6);ctx.lineTo(b.x,b.y+b.span*i/6);ctx.stroke();
      }
    }
    ctx.globalAlpha=1;
    for(const [u,v,r,q] of stars){
      const j=Math.floor(q*3),a=((u+t*.043)%1)*columns,i=Math.floor(a),p=points[j][i],b=points[j][i+1];
      const drift=(1-p.fade)**2;
      const x=w*a/columns,y=p.y+(b.y-p.y)*(a-i)+(v-.5)*(p.span*2+h*drift*.96)+drift*17*cos(t+u*45);
      if(r>.965)spark(x,y,4+6*r,colors[j],.42+.31*p.z);
      else{
        ctx.fillStyle=colors[j];ctx.globalAlpha=(.44+.33*p.z)*(.55+.45*r);
        ctx.fillRect(x,y,1+r,1+r);ctx.globalAlpha=1;
      }
    }
  }
  // 01 — the same three-branch root and binary descendants as the Spectrum.
  // The first return chord is 4 → 0. Light pulses follow existing tree edges.
  function ignition(w,h,t,cx,cy){
    const tree=spectrumScenes.tree,pts=[],r=Math.min(h*.47,w*.285);
    const spin=.10*t+(px-.5)*.42,phase=(clock+3.3)%9;
    const open=smooth((phase-1.55)/.85)*(1-smooth((phase-7.6)/.95));
    const front=(phase-2.1)*1.48;
    const angles=[0];
    for(let i=0;i<tree.length;i++){
      const {depth:d,parent}=tree[i];
      if(d>6)break;
      const a=d===1?(i-1)*tau/3-PI*.75:d?angles[parent]+(i%2?1:-1)*PI/(3*2**(d-1)):0;
      angles[i]=a;
      const dist=r*[0,.27,.49,.67,.81,.92,1][d];
      const x=cx+dist*cos(a+spin)*Math.min(1.65,w/(2.18*r));
      const y=cy+dist*sin(a+spin)*(.9+.06*cos(2*a+t*.32));
      pts.push([x,y]);
      if(!d)continue;
      const [X,Y]=pts[parent],lit=Math.exp(-((front-d)**2)*1.6);
      const color=d<3?'#7feaff':'#518fff';
      ctx.strokeStyle=color;ctx.lineWidth=2.4-.28*d;ctx.globalAlpha=.9-.11*d+.3*lit;
      ctx.beginPath();ctx.moveTo(X,Y);ctx.lineTo(x,y);ctx.stroke();ctx.globalAlpha=1;
      spark(x,y,11-d+lit*6,color,.96-.075*d);
      const f=front-d+1;
      if(f>0&&f<1)spark(X+(x-X)*f,Y+(y-Y)*f,11,'#ffb54d');
    }
    const [a,b,c]=spectrumScenes.cycle.map(i=>pts[i]);
    ctx.beginPath();ctx.moveTo(...a);ctx.lineTo(...b);ctx.lineTo(...c);
    ctx.lineTo(c[0]+(cx-c[0])*open,c[1]+(cy-c[1])*open);
    ctx.fillStyle='rgba(255,125,25,'+open*.32+')';ctx.fill();
    ctx.strokeStyle='#ffad49';ctx.lineWidth=2.4;ctx.stroke();
    for(const [x,y] of [a,b,c])spark(x,y,14+4*open,'#ff922b');
    if(open>.01){
      const pos=(phase*1.25)%3,i=Math.floor(pos),path=[c,a,b,c],f=pos-i;
      spark(path[i][0]*(1-f)+path[i+1][0]*f,path[i][1]*(1-f)+path[i+1][1]*f,16,'#ffd765',open);
    }
  }
  // 03 — integrate §5.2's density equation once, then advance lights in model time.
  // The triangulated sheet beyond the attractor is a conceptual illustration.
  const paths=scene===3?range(46).map(j=>{
    const samples=[];
    let density=.002+.076*j/45;
    for(let i=0;i<=160;i++){
      samples.push(density);
      const mid=density+.05*spectrumModel.flux(density);
      density+=.1*spectrumModel.flux(mid);
    }
    return samples;
  }):[];
  function equilibrium(w,h,t){
    const fixed=spectrumModel.rho,center=h*(.5+.065*(py-.5)),meet=w*(.59+.09*(px-.5));
    const y=rho=>center+(fixed-rho)*h*12;
    const point=(path,f)=>{
      const u=f*159,i=Math.floor(u);
      return [meet*f,y(path[i]+(path[i+1]-path[i])*(u-i))];
    };
    paths.forEach((path,j)=>{
      const color=path[0]>fixed?'#30efbd':'#ffa860';
      ctx.strokeStyle=color;
      ctx.globalAlpha=.14+.12*(.5+.5*cos(j*1.2+t*1.5));
      ctx.lineWidth=.85;ctx.beginPath();
      path.forEach((d,i)=>ctx.lineTo(meet*i/160,y(d)));
      ctx.stroke();ctx.globalAlpha=1;
      for(let k=0;k<3;k++){
        const f=(j*.618+t*.14+k/3)%1;
        spark(...point(path,f),3+2.7*(1-f),color,.78-.55*f);
      }
    });
    const cols=25,rows=16,vertices=[];
    for(let i=0;i<=cols;i++){
      const col=[],u=i/cols;
      for(let j=0;j<=rows;j++){
        const v=j/rows-.5;
        const z=sin(8*u+t+4*v);
        const x=meet+(w-meet)*u*(1+.12*v+.025*sin(6*v+t)+.021*(j%2));
        const Y=center+h*(v*.86+.106*z+.04*cos(v*11-t))*u**.82;
        col.push([x,Y]);
        if(i&&j){
          const a=vertices[i-1][j],b=vertices[i-1][j-1],d=col[j-1];
          const hot=(.5+.5*cos(13*u-2*t+v*2))**8;
          ctx.beginPath();ctx.moveTo(...a);ctx.lineTo(x,Y);ctx.lineTo(...d);ctx.lineTo(...a);
          ctx.strokeStyle='rgba(85,235,211,'+u*(.49+.22*z)+')';
          ctx.lineWidth=.78;ctx.stroke();
          ctx.fillStyle='rgba(43,194,255,'+(.06+.33*hot)*u+')';ctx.fill();
          ctx.beginPath();ctx.moveTo(...b);ctx.lineTo(...d);ctx.stroke();
          spark(x,Y,2+4*hot,'#64ffce',.3+.55*u);
        }
      }
      vertices.push(col);
    }
    spark(meet,center,h*.24,'#72ffeb',.66);
    ctx.fillStyle='#a9fff0';ctx.font=Math.max(11,Math.min(h*.062,15))+'px Consolas,monospace';
    ctx.textAlign='right';ctx.fillText('ρ* ≈ '+fixed.toFixed(5),meet-10,center-17);
  }
  function draw(){
    const w=c.clientWidth,h=c.clientHeight;if(!w||!h)return;
    const t=clock*.47,base=[186,204,262,158,18,190,282,165][scene];
    ctx.globalCompositeOperation='source-over';ctx.fillStyle='#040916';ctx.fillRect(0,0,w,h);
    const haze=(x,y,r,hue,power)=>{
      const g=ctx.createRadialGradient(x,y,0,x,y,r);
      g.addColorStop(0,'hsla('+hue+',90%,54%,'+power+')');g.addColorStop(1,'hsla('+hue+',90%,25%,0)');
      ctx.fillStyle=g;ctx.fillRect(x-r,y-r,r*2,r*2);
    };
    ctx.globalCompositeOperation='lighter';
    const x0=w*(.5+(px-.5)*.055),y0=h*.50+h*(py-.5)*.06;
    haze(x0,y0,h*.9,base+36,.26);haze(x0-w*.18,y0,h*.49,base,.14);
    for(const [x,y,r,v] of stars){
      ctx.fillStyle='rgba(198,227,255,'+(.16+.35*v+.14*sin(20*r+t*2))+')';
      ctx.fillRect(x*w,y*h+6*cos(t+r*11),.35+1.5*r**5,.35+1.5*r**5);
    }
    if(scene===0)matter(w,h,t);
    else if(scene===1)ignition(w,h,t,x0,y0);
    else if(scene===3)equilibrium(w,h,t);
    else filaments(w,h,t,base,x0,y0);
    ctx.globalCompositeOperation='source-over';
  }
  function filaments(w,h,t,base,x0,y0){
    const span=scene===2?h*.58:Math.min(w*.43,h*.80);
    const spanX=scene===5?w*.345:span;
    // Sample one continuous family of filaments in projected space.
    for(let j=0;j<104;j++){
      const v=j/103-.5,k=v*PI*2,hue=base+78*v+24*sin(k+t*.34);
      ctx.beginPath();
      for(let i=0;i<=176;i++){
        const u=i/176,a=u*2*PI,x=(u-.5)*2;
        let X,Y,z;
        if(scene===4){
          const q=a+.19*t,b=2*q+.17*sin(k),r=.69+.24*cos(3*q+k*.44);
          X=r*cos(b);Y=r*sin(b)*.79+.18*sin(3*q+k*.44);z=sin(b);
        }else if(scene===7){
          const r=.6+.08*sin(5*a+2*t)+v*.46+.03*cos(34*a+k+t);
          X=cos(a)*r;Y=sin(a)*r;z=sin(a*12);
        }else if(scene===5){
          const phase=2*PI*(j%5)/5;
          X=x*1.6;Y=.48*sin(5*x+t+phase)+.115*v;z=cos(5*x+t+phase);
        }else if(scene===2){
          const angle=t*.18+k*.26,r=.68+.25*v;
          const q=u*3,j0=Math.floor(q)*2*PI/3+angle,f=q%1;
          X=r*((1-f)*cos(j0)+f*cos(j0+2*PI/3));
          Y=r*((1-f)*sin(j0)+f*sin(j0+2*PI/3));
          z=sin(k+q);
        }else if(scene===6){
          X=.9*cos(a);Y=.61*sin(2*a+t*.26)*cos(.4*k)+v*.43;z=sin(a);
        }
        const xx=x0+X*spanX,yy=y0+Y*span;
        ctx.lineTo(xx,yy);
        if((i+j*7)%17===0){
          const s=.6+1.25*(1+z)*(.51+.45*cos(k+t));
          ctx.fillStyle='hsla('+hue+',95%,76%,.72)';ctx.fillRect(xx,yy,s,s);
        }
      }
      ctx.strokeStyle='hsla('+hue+',96%,62%,'+(.11+.26*Math.cos(k*.5)**2)+')';
      ctx.lineWidth=j%9===0?1.05:.48;ctx.stroke();
    }
    ctx.globalCompositeOperation='source-over';
  }
  function tick(now){
    frame=0;if(!show)return;
    const dt=Math.min(.1,(now-last)/1000);
    if(dt>=.032||paused){
      last=now;
      if(!paused)clock+=dt;
      draw();
    }
    if(!paused)wake();
  }
  function wake(){if(!frame)frame=requestAnimationFrame(tick)}
  const io=new IntersectionObserver(([entry])=>{
    show=entry.intersectionRatio>=.12;
    if(show){resize();wake()}
  },{threshold:[0,.12]});
  const ro=new ResizeObserver(()=>{
    if(show)resize();
  });
  function resize(){
    const d=Math.min(1.5,devicePixelRatio);
    c.width=c.clientWidth*d;c.height=c.clientHeight*d;
    ctx.setTransform(d,0,0,d,0,0);draw();
  }
  screen.onpointermove=e=>{const r=screen.getBoundingClientRect();px=(e.clientX-r.left)/r.width;py=(e.clientY-r.top)/r.height};
  $('#pause').addEventListener('click',wake,opts);
  io.observe(c);ro.observe(c);
  return ()=>{io.disconnect();ro.disconnect();cancelAnimationFrame(frame)};
};

$('.brand svg').outerHTML=fieldEdition.miniature(1,'24 0 152 220');
$('#askPolicyLink').onclick=event=>{
  if(event.ctrlKey||event.metaKey||event.shiftKey||event.altKey)return;
  event.preventDefault();
  window.showAskPolicy();
};
function mountAsk(hero){
  const canvas=hero.querySelector('canvas');
  const abort=new AbortController(),opts={signal:abort.signal};
  const samples=[['Where does space come from?'],['What is a particle?'],['How does time begin?'],['What is QBD?']];
  hero.classList.add('askStage');
  hero.querySelector('.intro').remove();

  hero.insertAdjacentHTML('beforeend',`
    <div class="askTitle"><h1>Quantum <em>Braid Dynamics</em></h1>
    <p>A Computational Process of Discrete Gravity</p></div>
    <div class="exchange" inert>
      <div class="exchangeHead"><button id="startAgain">← &nbsp; New question</button><span>Ask QBD</span></div>
      <div id="turns" tabindex="0" role="log" aria-label="Conversation"></div>
    </div>
    <div class="askDock">
      <form id="askForm">
        <span class="askMark" aria-hidden="true">${fieldEdition.miniature(0,'34 24 132 132')}</span>
        <input id="question" autocomplete="off" type="text" maxlength="420" aria-label="Ask about QBD" placeholder="Ask anything about QBD…">
        <button type="submit" aria-label="Send question"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7"><path d="M12 21V4m-7 7 7-7 7 7"/></svg></button>
      </form>
      <div class="prompts">${samples.slice(0,3).map(([q],i)=>`<button data-sample="${i}">${q}</button>`).join('')}</div>
    </div>`);
  $('.emergence').insertAdjacentHTML('beforeend',
    '<button class="watchCue"><span aria-hidden="true">▷</span> Watch the videos <b aria-hidden="true">↓</b></button>');

  const film=window.qbdFilms($('.emergence'),opts);
  const input=$('#question'),turns=$('#turns'),panel=$('.exchange'),prompts=$('.prompts');
  const live=window.connectAsk({panel,turns,film});
  let progress=0,opened=false,raf;
  canvas.askPose=(w,h)=>{
    const mobile=w<=740;
    const mix=(a,b)=>a+(b-a)*progress;
    return {x:w*mix(.5,mobile?.88:.765),y:h*mix(mobile?.21:.228,mobile?.10:.445),
      scale:mix(Math.min((mobile?.049:.062)*h,.112*w),mobile?Math.min(.044*h,.085*w):Math.min(.10*h,.066*w))};
  };
  function transition(to){
    const start=performance.now(),initial=progress;
    cancelAnimationFrame(raf);
    function frame(now){
      const t=paused?1:Math.min(1,(now-start)/950);
      progress=initial+(to-initial)*(t*t*(3-2*t));
      paint();
      if(t<1)raf=requestAnimationFrame(frame);
    }
    frame(start);
  }
  function setOpen(on){
    opened=on;
    hero.classList.toggle('reading',on);
    panel.inert=!on;prompts.inert=on;
    input.placeholder=on?'Ask a follow-up…':'Ask anything about QBD…';
    transition(Number(on));
  }
  function submit(text){
    if(live?.busy()){live.stop();return}

    if(!paused){
      const button=$('#askForm button'),box=button.getBoundingClientRect(),bounds=canvas.getBoundingClientRect();
      const x=box.left+box.width/2-bounds.left,y=box.top+box.height/2-bounds.top;
      canvas.sendPulse(x,y);
      const ring=document.createElement('div');
      ring.className='sendWave';
      ring.style.left=x+'px';ring.style.top=y+'px';
      hero.append(ring);
      ring.animate([{opacity:.85,transform:'scale(.4)'},{opacity:0,transform:'scale(6)'}],
        {duration:850,easing:'cubic-bezier(.12,.54,.4,1)'}).onfinish=()=>ring.remove();
    }
    const first=!opened;
    if(first)setOpen(true);
    input.value='';
    if(live){
      live.send(text);
      if(innerWidth<741)input.blur();
      if(hero.getBoundingClientRect().top < -10)hero.scrollIntoView({behavior:paused?'instant':'smooth'});
      return;
    }
  }
  $('#askForm').onsubmit=e=>{e.preventDefault();submit(input.value.trim()||samples[3][0])};
  for(const b of prompts.children)b.onclick=()=>submit(b.textContent);
  $('#startAgain').onclick=()=>{live?.reset();setOpen(false);input.value='';input.focus({preventScroll:true});setTimeout(()=>{if(!opened)turns.replaceChildren()},paused?0:420)};
  $('#question').onkeydown=e=>{if(e.key==='Escape'&&opened)$('#startAgain').click()};
  $('.watchCue').onclick=()=>film.go(0);
  return ()=>{live?.reset();abort.abort();film.stop();cancelAnimationFrame(raf);};
};

const reduce = matchMedia('(prefers-reduced-motion: reduce)');
let paused=reduce.matches;
const themeKey='qbd-ask-night';
let night=true;
try{night=JSON.parse(localStorage.getItem(themeKey)??String(night))}catch{}
let dispose=()=>{}, paint=()=>{};
function controls(){
  const paper=$('#paper');
  paper.classList.toggle('night',night);
  paper.classList.toggle('still',paused);
  const icon=d=>'<svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"><path d="'+d+'"/></svg>';
  const control=(id,name,d)=>{
    const el=$(id);
    el.title=name;
    el.setAttribute('aria-label',name);
    el.innerHTML=icon(d);
  };
  control('#light',night?'Switch to Journal light':'Switch to Atlas dark',night?
    'M17 12a5 5 0 1 1-10 0a5 5 0 1 1 10 0M12 1v2M12 21v2M1 12h2M21 12h2M4 4l1.5 1.5M18.5 18.5L20 20M4 20l1.5-1.5M18.5 5.5L20 4':
    'M20 15A9 9 0 0 1 9 3a9.2 9.2 0 1 0 11 12Z');
  control('#pause',paused?'Resume motion':'Pause motion',paused?'M6 4L20 12L6 20Z':'M8 5v14M16 5v14');

  document.querySelectorAll('main svg').forEach(s=>paused?s.pauseAnimations():s.unpauseAnimations());
  paint();
  window.fieldEdition?.refresh();
}
reduce.onchange=()=>{paused=reduce.matches;controls()};

// A (2,3) torus knot. Project each filament separately and order short
// sections by camera depth to preserve the alternating crossings.
function knot(canvas,mini){
  const ctx=canvas.getContext('2d');
  const field=!mini && window.fieldEdition?.background(canvas,wake);
  const {sin,cos,PI}=Math, tau=2*PI;
  const day=['#003250','#006888','#00ae98','#57ce98','#edb338','#f36932','#aa2857','#4547b8'];
  const dusk=['#5440c7','#3575fb','#1aded5','#a4ffed','#fff3b8','#ffac69','#fa6298','#a07bff'];
  const ramps=[day,dusk].map(colors=>range(225).map(i=>{
    const t=i/32, a=Math.min(6,Math.floor(t));
    const rgb=[1,3,5].map(j=>{
      const channel=k=>parseInt(colors[k].slice(j,j+2),16);
      return Math.round(channel(a)+(channel(a+1)-channel(a))*(t-a));
    });
    return 'rgb('+rgb.join(',')+')';
  }));
  let w,h,dpr,frame,last=0,time=0,visible=true;
  let yaw=0,tilt=0,tx=0,ty=0,drag=null,pulse=-10,shape=0,target=0;
  const closed=!mini && true;
  if(closed){
    shape=target=1;
    canvas.sendPulse=(x,y)=>{
      if(paused)return;
      pulse=time;
      field.burst(x,y);
    };
  }
  let seed=32849;
  function random(){seed=seed*16807%2147483647;return seed/2147483647}
  const dust=range(mini?220:3400).map(()=>[random(),random(),random(),random(),random()]);
  const flecks=range(mini?100:1300).map(()=>[random(),random(),random(),random()]);
  const lights=[day,dusk].map(colors=>colors.map(c=>{
    const sprite=document.createElement('canvas');
    sprite.width=sprite.height=48;
    const g=sprite.getContext('2d'),r=g.createRadialGradient(24,24,0,24,24,24);
    r.addColorStop(0,'#fff');r.addColorStop(.1,c);r.addColorStop(.28,c+'60');r.addColorStop(1,c+'00');
    g.fillStyle=r;g.fillRect(0,0,48,48);
    return sprite;
  }));
  function render(){
    const phone=w<740||$('#site').clientWidth<=740;
    const pose=!mini && canvas.askPose?.(w,h);
    const cx=pose?pose.x:w*(mini?.64:phone?.5:.737),cy=pose?pose.y:h*(mini?.5:phone?.5:.475);
    const scale=(pose?pose.scale:mini?Math.min(w*.14,h*.147):Math.min(w*(phone?.139:.079),h*.138))*(1-.13*shape);
    const palette=night?dusk:day;
    const elapsed=time-pulse;
    ctx.setTransform(dpr,0,0,dpr,0,0);
    ctx.clearRect(0,0,w,h);
    function bloom(x,y,size,col){
      const grad=ctx.createRadialGradient(x,y,0,x,y,size);
      grad.addColorStop(0,col);grad.addColorStop(1,col.slice(0,7)+'00');
      ctx.fillStyle=grad;ctx.fillRect(x-size,y-size,2*size,2*size);
    }
    if(!mini){
      bloom(cx-scale*(1.2+.5*sin(time*.42)),cy-scale*cos(time*.27),scale*4.4,night?'#1949a382':'#72e6dd72');
      bloom(cx+scale*(1.5+.5*cos(time*.42)),cy+scale*.9,scale*4,night?'#6021a384':'#f9a38667');
      bloom(cx+scale*1.7,cy-scale*1.2,scale*3.3,night?'#095c804f':'#ffcf5673');
    }
    const sprites=lights[+night];
    if(field)field.draw(ctx,w,h,time,sprites);
    else for(const [u,v,r,s] of flecks){
      const x=cx+(u-.5)*scale*8.4+scale*.2*cos(s*25+time*.18)+yaw*scale*.12*r;
      const y=cy+(v-.5)*scale*7+scale*.15*sin(time*.2+r*42);
      const size=(.7+r*r*2.4)*(mini?.5:1);
      ctx.globalAlpha=(.15+.7*s)*(.7+.29*sin(r*75+time));
      ctx.fillStyle=palette[Math.floor(v*8)];
      ctx.fillRect(x,y,size*.6,size*.6);
      if(r>.976&&night)ctx.drawImage(sprites[3],x-size*3,y-size*3,size*6,size*6);
    }
    const a=tilt+(closed?.32+.58*sin(time*.146):.13+.2*sin(time*.27));
    const b=yaw+(closed?.78*sin(time*.134):.16*sin(time*.32));
    const sa=sin(a),ca=cos(a),sb=sin(b),cb=cos(b);
    const rot=-.38+time*(closed?.115:.065),cr=cos(rot),sr=sin(rot);
    const n=mini?160:360;
    const samples=[];
    for(let j=0;j<n;j++){
      const t=tau*j/n;
      const loop=3*t;
      const r=1.04+.13*sin(time*.45)+.45*shape;
      let x=r*sin(t)+1.86*sin(2*t),y=r*cos(t)-1.86*cos(2*t),z=-sin(loop);
      if(mini){
        const angle=t+time*.18;
        const twist=4;
        const radius=1.92+.62*cos(twist*t+time*.44);
        x=radius*cos(angle);y=radius*sin(angle);z=sin(twist*t);
      }
      const X=x*cb+z*sb,Z=z*cb-x*sb,Y=y*ca-Z*sa;
      const depth=Z*ca+y*sa;
      const width=(.37+.11*cos(6*t-time*.5)+.1*shape)*(1+.09*depth);
      const wave=elapsed<3?Math.exp(-14*(1-cos(t-2.6*elapsed)))*Math.max(0,1-elapsed/3):0;
      const perspective=scale*(1+depth*.075);
      samples.push({x:cx+(X*cr-Y*sr)*perspective,y:cy+(X*sr+Y*cr)*perspective,
        depth,t,width:scale*width*(1+wave*.8),wave});
    }
    // Leave enough space for a tilted loop and its control caption.
    const span=Math.max(...samples.map(p=>Math.abs(p.y-cy)+p.width));
    const fit=Math.min(1,h*(mini||phone?.47:.405)/span);
    for(const p of samples){
      p.x=cx+fit*(p.x-cx);p.y=cy+fit*(p.y-cy);p.width*=fit;
    }
    for(let j=0;j<n;j++){
      const p=samples[j],q=samples[(j+1)%n],prev=samples[(j+n-1)%n];
      const dx=q.x-prev.x,dy=q.y-prev.y,len=Math.hypot(dx,dy)||1;
      p.nx=-dy/len;p.ny=dx/len;
    }
    const bands=mini?16:48,step=mini?5:6;
    const segments=range(n/step).map(i=>i*step).sort((i,j)=>samples[i+2].depth-samples[j+2].depth);
    ctx.lineCap='round';
    for(const j of segments){
      const p=samples[j+2];
      const light=.68+.26*Math.tanh(p.depth);
      const base=2.6+2.2*sin(p.t*2+time*.29)+1.4*cos(p.t*3-time*.34);
      // A soft core keeps the overpass legible against the filaments behind it.
      ctx.lineCap='butt';
      ctx.globalAlpha=.45;
      ctx.strokeStyle=night?'#091837':'#fff8ed';
      ctx.lineWidth=p.width*.82;
      ctx.beginPath();
      for(let l=0;l<=step;l++){
        const q=samples[(j+l)%n];ctx.lineTo(q.x,q.y);
      }
      ctx.stroke();
      ctx.lineCap='round';
      for(let k=0;k<bands;k++){
        const f=k/bands;
        const hue=Math.min(224,Math.max(0,Math.round(32*(base+2*f+.35*sin(k*36)))));
        ctx.strokeStyle=ramps[+night][hue];
        ctx.globalAlpha=Math.min(1,(.45+.47*light)*(k%6===0?.45:1));
        ctx.lineWidth=(mini?.63:.65+1.35*(.5+.5*sin(k*8.41)))*(.68+light*.47);
        ctx.beginPath();
        for(let l=0;l<=step;l++){
          const q=samples[(j+l)%n];
          const ang=5*q.t+time*.48+f*3.9;
          const d=q.width*((f-.5)*1.55+.38*sin(ang)+.14*sin(ang*2.4+f*6)+.04*cos(k*32));
          ctx.lineTo(q.x+d*q.nx,q.y+d*q.ny);
        }
        ctx.stroke();
      }
    }
    ctx.globalCompositeOperation=night?'lighter':'source-over';
    for(const [u,v,r,s,k] of dust){
      const pos=((u+time*(.014+.022*s))%1)*n;
      const p=samples[Math.floor(pos)],q=samples[(Math.floor(pos)+1)%n];
      const d=(v-.5)*p.width*(1.6+4*r**5)+.31*p.width*sin(5*p.t+time*.48+4*v);
      const x=p.x+(pos%1)*(q.x-p.x)+d*p.nx,y=p.y+(pos%1)*(q.y-p.y)+d*p.ny;
      const size=(.4+1.45*k*k)*(1+.21*p.depth)*(mini?.55:1);
      const index=Math.floor(8*s);
      ctx.globalAlpha=Math.min(1,.38+.43*sin(v*98+time*1.1)**2+.2*p.wave);
      ctx.fillStyle=night&&k>.64?'white':palette[index];
      ctx.fillRect(x,y,size,size);
      if(k>.955||p.wave>.55){
        const m=size*(5+7*p.wave);
        ctx.drawImage(sprites[index],x-m/2,y-m/2,m,m);
      }
    }
    ctx.globalCompositeOperation='source-over';ctx.globalAlpha=1;
  }
  function animate(now){
    frame=0;
    if(!visible||document.hidden)return;
    const dt=Math.min(.06,(now-last)/1000);
    if(dt>=.015||paused||field?.resting?.()){
      last=now;
      if(!paused)time+=dt*(field?field.rate(dt):1);
      const ease=paused?1:1-Math.exp(-dt*5);
      yaw+=(tx-yaw)*ease;tilt+=(ty-tilt)*ease;shape+=(target-shape)*ease;
      render();
    }
    const settled=field?.resting?.()&&Math.abs(yaw-tx)+Math.abs(tilt-ty)+Math.abs(target-shape)<.001;
    if(!paused&&!settled)frame=requestAnimationFrame(animate);
  }
  function wake(){
    if(!frame)frame=requestAnimationFrame(animate);
  }
  function resize(){
    w=canvas.clientWidth;h=canvas.clientHeight;
    dpr=Math.min(devicePixelRatio,1.65);
    canvas.width=w*dpr;canvas.height=h*dpr;
    last=0;wake();
  }
  const resizeObserver=new ResizeObserver(resize);
  const observer=new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;if(visible)wake()});
  resizeObserver.observe(canvas);observer.observe(canvas);
  document.addEventListener('visibilitychange',wake);
  resize();
  if(!mini){
    canvas.onpointerdown=e=>{
      canvas.setPointerCapture(e.pointerId);
      drag=[e.clientX,e.clientY,tx,ty];pulse=time;
    };
    canvas.onpointermove=e=>{
      if(drag){
        tx=drag[2]+(e.clientX-drag[0])*.009;
        ty=drag[3]-(e.clientY-drag[1])*.008;
      }else if(!paused&&e.pointerType==='mouse'){
        tx=(e.offsetX/w-(closed?.5:.7))*.52;ty=(e.offsetY/h-.5)*.48;
      }
      wake();
    };
    canvas.onlostpointercapture=()=>{drag=null};
    canvas.onkeydown=e=>{
      if(!['ArrowLeft','ArrowRight','ArrowUp','ArrowDown'].includes(e.key))return;
      e.preventDefault();
      tx+=e.key==='ArrowLeft'?-.21:e.key==='ArrowRight'?.21:0;
      ty+=e.key==='ArrowDown'?-.21:e.key==='ArrowUp'?.21:0;
      wake();
    };
    if(!closed)$('#reshape').onclick=e=>{
      target=1-target;pulse=time;
      e.currentTarget.textContent=target?'Relax the knot':'Tighten the knot';
      wake();
    };
  }
  paint=wake;
  return ()=>{
    cancelAnimationFrame(frame);observer.disconnect();resizeObserver.disconnect();
    document.removeEventListener('visibilitychange',wake);
    paint=()=>{};
  };
}


$('#light').onclick=()=>{night=!night;try{localStorage.setItem(themeKey,JSON.stringify(night))}catch{}controls()};
$('#pause').onclick=()=>{paused=!paused;controls()};
controls();
knot($('.stage canvas'),false);
fieldEdition.landscape($('#mesh'));
mountAsk($('.stage'));
