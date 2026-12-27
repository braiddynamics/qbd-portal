import particles from './particles.json';
import {spectrumModel} from './model';
import {spectrumScenes} from './scenes';
import {spectrumBlueprint} from './blueprint';
import {range} from './range';

// All markup comes from the bundled catalog. URL fragments only select known entries.
const label = text => `<div class="label">${text}</div>`;
export function createSpectrum(main){
  const $ = selector => main.querySelector(selector);
  let paused=false,night=false;
  const families=['Up-type quarks','Down-type quarks','Charged leptons','Neutrinos'];
  const names=['Up','Charm','Top','Gluon','Pentaribbon','Down','Strange','Bottom','Photon','Tripartite','Electron','Muon','Tau','Z boson','Higgs','Electron ν','Muon ν','Tau ν','W boson','Vacuum'];
  const slug=p=>p.name.toLowerCase().replaceAll(' ','-');
  const group=p=>p.col<4?families[p.row-1]+' · Gen '+['I','II','III'][p.col-1]:p.col===4?'Gauge fields':'Vacuum & topology';
  const hue=p=>p.col>=4?p.col:p.row<=2?1:p.row===3?2:3;
  const mass=p=>parseFloat(p.mass.replaceAll(',',''))*(p.mass.endsWith('GeV')?1000:1);
  function replayControls(){
    return `<div class="runPanel">
      <div class="runStats"><span id="runRead"></span><button id="holdRun">Hold</button></div>
      <div class="runPlot"><div id="traceBars" aria-hidden="true"></div>
        <input id="runTick" type="range" min="0" max="${spectrumScenes.end}" step="1" value="0" aria-label="Inspect simulation tick">
      </div>
    </div>`;
  }
  const stateColors=['#4edac5','#ffa655','#ac9aff'];
  const states=['ν₁','ν₂','ν₃'];
  let inverted=false;
  const weights=p=>spectrumModel.oscillation(inverted).weights[p.col-1];
  const percent=x=>(100*x).toFixed(1)+'%';
  function legend(p){
    return '<span class="massKey">NuFIT · '+(inverted?'IO':'NO')+'</span>'+weights(p).map((x,j)=>
      `<span class="mixKey" style="--mix:${stateColors[j]}">${states[j]} ${percent(x)}</span>`).join('');
  }
  function reference(p){
    const {offsets}=spectrumModel.oscillation(inverted);
    return `<section class="oscillations">
      ${label('Experimental reference · NuFIT 6.0')}
      <div class="mixTitle"><h3>Three mass states, one flavor</h3>
        <div class="turnViews" role="group" aria-label="Mass ordering">
          <button data-order="normal" aria-pressed="${!inverted}">Normal</button>
          <button data-order="inverted" aria-pressed="${inverted}">Inverted</button>
        </div>
      </div>
      <p>The ring shows how much each mass state contributes to ${p.symbol}. Its arc lengths are the squared mixing amplitudes |U<sub>αi</sub>|². The braid shows the shared QBD fold.</p>
      <div class="mixRow mixHeader"><span>State</span><span>Weight in ${p.symbol}</span><span>mᵢ² − m<sub>min</sub>² (eV²)</span></div>
      ${weights(p).map((x,j)=>`<div class="mixRow" style="--mix:${stateColors[j]}">
        <span class="mixKey">${states[j]}</span><span class="mixBar"><i style="--share:${100*x}%"></i>${percent(x)}</span>
        <span>${offsets[j]===0?'0':offsets[j].toFixed(7)}</span></div>`).join('')}
      <small>Zero marks the lightest state. Oscillations give differences in squared masses and leave the absolute mass scale open. Values use the <a href="https://www.nu-fit.org/sites/default/files/v60.tbl-parameters.pdf" target="_blank" rel="noopener">NuFIT 6.0 best fit, IC24 with SK ↗</a> for each ordering. These are external fit values. <a href="https://pdg.lbl.gov/2024/reviews/rpp2024-rev-neutrino-mixing.pdf" target="_blank" rel="noopener">How mixing works ↗</a></small>
    </section>`;
  }
  function plateDrawing(p,i){
    const record=spectrumModel.model(p);
    return spectrumBlueprint(p,record,record.fold?weights(p):null,stateColors,'plateGrid'+i);
  }
  function poster(){
    return `<section class="specPoster" aria-labelledby="posterTitle">
      <h2 id="posterTitle">Reference chart</h2>
      <div class="plateGrid">
        <div class="plateMatter">Three generations of matter</div>
        ${['I','II','III'].map(n=>`<div class="plateGen">Gen ${n}</div>`).join('')}
        <div class="plateField" data-tone="4">Gauge fields</div>
        <div class="plateField" data-tone="5">Vacuum &amp; topology</div>
        ${particles.map((p,i)=>{
          const charge=p.col===5&&p.symbol!=='H'?'':p.charge||'0';
          const value=p.row===4&&p.col<4?'Flavor state':p.mass;
          return (p.col===1?`<div class="plateFamily" data-tone="${hue(p)}">${families[p.row-1]}</div>`:'')+
            `<button data-plate="${i}" data-tone="${hue(p)}" aria-label="Explore ${p.name}, ${value}${charge?', charge '+charge:''}">
              <span class="plateTop"><i>${p.symbol}</i><span>${charge}</span></span>
              ${plateDrawing(p,i)}
              <strong>${p.name}</strong><span class="plateValue">${value}</span>
            </button>`;
        }).join('')}
      </div>
    </section>`;
  }
  function render(){
    return `<div class="spectra">
      <section class="specStage">
        <div class="specTitle">${label('Quantum Braid Dynamics')}<h1>Particle <em>spectrum</em></h1></div>
        <div class="instrument">
          <button id="spectrumMotion" aria-label="Pause animation">Ⅱ Pause</button><div class="orbit"></div><div class="invariant"></div>
          <div class="specRead"><button aria-label="Previous entry" id="backAtom">←</button>
            <button id="liveAtom" aria-controls="specDetail"></button><button aria-label="Next entry" id="nextAtom">→</button>
          </div>
        </div>
        <div class="specIndex">
          <div class="specHead"><span>Gen I</span><span>Gen II</span><span>Gen III</span><span>Gauge</span><span>Vacuum</span></div>
          <div class="specKeys" role="group" aria-label="Particle and structure index">${particles.map((p,i)=>`<button data-index="${i}" data-tone="${hue(p)}" aria-label="${p.name}, ${group(p)}"><i>${p.symbol}</i><span>${names[i]}</span></button>`).join('')}</div>
        </div>
      </section>
      <section id="specDetail" tabindex="-1"></section>
      <section class="specMass">${label('Comparison · logarithmic scale')}<h2>From electron to top quark</h2>
        <p>Compare the reference masses of charged fermions and massive bosons. Each interval on the scale represents a tenfold increase.</p>
        <div class="massAxis"><span>MeV</span><div>${range(6).map(i=>`<span style="left:${(i+1)/7*100}%">10<sup>${i}</sup></span>`).join('')}</div><span></span></div>
        ${particles.map((p,i)=>({p,i})).filter(({p})=>p.mass.match(/^[\d,.]+ [MG]eV$/)&&mass(p)>0).sort((a,b)=>mass(a.p)-mass(b.p)).map(({p,i})=>
          `<button data-tone="${hue(p)}" data-mass="${i}" aria-label="Inspect ${p.name}, ${p.mass}"><span>${names[i]}</span><span class="axisLine"><span style="width:${(Math.log10(mass(p))+1)/7*100}%"></span></span><span>${p.mass}</span></button>`).join('')}
      </section>${poster()}</div>`;
  }
  function animate(){
    const stage=$('.specStage'),keys=[...stage.querySelectorAll('[data-index]')];
    const fromHash=()=>particles.findIndex(p=>slug(p)===location.hash.slice(1).replace(/^spectrum\//,''));
    let selected=fromHash();
    const preference=window.matchMedia('(prefers-reduced-motion: reduce)');
    paused=preference.matches;
    const root=document.documentElement;
    night=root.dataset.theme==='dark';
    if(selected<0)selected=10;
    let current=-1,hoverTimer;
    const art=sculpture($('.orbit'),()=>selected,syncMotion);
    const facts=(k,v)=>`<div><dt>${k}</dt><dd>${v}</dd></div>`;
    function show(i){
      if(i===current)return;
      current=i;
      const p=particles[i];
      for(const [j,b] of keys.entries())b.classList.toggle('lit',j===i);
      $('#liveAtom').ariaLabel='Inspect '+p.name;
      $('#liveAtom').innerHTML=`<span class="atomName"><i data-tone="${hue(p)}">${p.symbol}</i>${p.name}</span><small>${group(p)} ↓</small>`;
      const record=spectrumModel.model(p);
      $('.invariant').innerHTML=p.symbol==='ρ*'?replayControls():record.fold?legend(p):'<span>'+record.read+'</span>'+(record.w>3?
        '<div class="turnViews" role="group" aria-label="Ribbon view"><button id="wholeBraid" aria-pressed="true">Full braid</button><button id="magnify" aria-pressed="false">Inspect 3 turns</button></div>':'');
      art.set(i,record);
      for(const button of stage.querySelectorAll('#wholeBraid,#magnify'))button.onclick=()=>{
        if(button.ariaPressed==='true')return;
        const zoom=button.id==='magnify';
        $('#wholeBraid').ariaPressed=String(!zoom);
        $('#magnify').ariaPressed=String(zoom);
        art.zoom(zoom);
      };
    }
    function select(i,update=true){
      clearTimeout(hoverTimer);
      if(i!==selected)art.resetView();
      selected=i;show(i);
      const p=particles[i],record=spectrumModel.model(p);
      keys.forEach((b,j)=>b.setAttribute('aria-pressed',j===i));
      if(update){
        history.replaceState(history.state,'','#'+slug(p));
      }
      $('#specDetail').innerHTML=`
        <div class="specText">${label('QBD model · '+group(p))}<h2>${p.name}</h2>
          <p>${record.fold?`The ${p.name.toLowerCase()} is a mixture of three mass states. In the QBD example, opposite ribbon twists cancel at a shared fold. The fold still carries a positive complexity cost.`:p.description}</p>
          <dl>${facts(p.chargeLabel||'Electric charge',p.modalCharge||p.charge||'0')}
          ${facts('Writhe / topology',p.writheConfig)}
          ${record.fold?facts('Fold complexity','N<sub>fold</sub> &gt; 0')+
          facts('Light eigenvalue · §9.6.9','0.64 or 2.56 meV')+
          facts('Benchmark inputs','y = 0.5 or 1, M<sub>R</sub> = 2.36 × 10¹⁶ GeV'):
          facts(p.complexityLabel||'Net complexity',p.complexity)+
          facts(p.massLabel||'Reference mass',p.mass)+
          (p.qbdMass?facts(p.qbdMassLabel||'QBD estimate',p.qbdMass):'')}</dl>
        </div>
        <figure class="blueprint"><div>${spectrumBlueprint(p,record,record.fold?weights(p):null,stateColors)}</div><figcaption>${record.read}</figcaption></figure>
        <small class="specNote">${record.note}${record.fold?' The two light masses are alternative single-generation examples, with different Yukawa couplings. Neither is a mass assigned to a particular flavor.':''}</small>
        ${record.fold?reference(p):''}`;
      for(const b of main.querySelectorAll('[data-order]'))b.onclick=()=>{
        if(b.ariaPressed==='true')return;
        inverted=b.dataset.order==='inverted';
        for(const tile of main.querySelectorAll('[data-plate]')){
          const j=+tile.dataset.plate;
          if(particles[j].row===4&&particles[j].col<4)tile.querySelector('svg').outerHTML=plateDrawing(particles[j],j);
        }
        current=-1;select(i,false);
        $('.oscillations [aria-pressed=true]').focus({preventScroll:true});
      };
      main.querySelectorAll('[data-mass]').forEach(b=>b.classList.toggle('marked',+b.dataset.mass===i));
      if(paused)$('#specDetail svg')?.pauseAnimations();
    }
    function syncMotion(){
      main.classList.toggle('still',paused);
      const toggle=$('#spectrumMotion');
      toggle.textContent=paused?'▶ Play':'Ⅱ Pause';
      toggle.setAttribute('aria-label',paused?'Play animation':'Pause animation');
      art.wake();
    }
    $('#spectrumMotion').onclick=()=>{paused=!paused;syncMotion()};
    const motionChanged=()=>{paused=preference.matches;syncMotion()};
    const theme=new MutationObserver(()=>{night=root.dataset.theme==='dark';art.wake()});
    theme.observe(root,{attributes:true,attributeFilter:['data-theme']});
    const hashChanged=()=>{const i=fromHash();select(i<0?10:i,false)};
    window.addEventListener('hashchange',hashChanged);
    preference.addEventListener('change',motionChanged);
    select(selected,false);
    syncMotion();
    keys.forEach((b,i)=>{
      b.onpointerenter=e=>{
        if(e.pointerType!=='mouse')return;
        clearTimeout(hoverTimer);
        hoverTimer=setTimeout(()=>show(i),90);
      };
      b.onpointerleave=()=>{clearTimeout(hoverTimer);hoverTimer=setTimeout(()=>show(selected),120)};
      b.onclick=()=>select(i);
      b.onkeydown=e=>{
        const step={ArrowRight:1,ArrowLeft:-1,ArrowDown:5,ArrowUp:-5}[e.key];
        if(!step)return;
        e.preventDefault();const k=(i+step+20)%20;keys[k].focus();select(k);
      };
    });
    $('#nextAtom').onclick=()=>select((selected+1)%20);
    $('#backAtom').onclick=()=>select((selected+19)%20);
    $('#liveAtom').onclick=()=>{
      select(current);
      $('#specDetail').focus({preventScroll:true});
      $('#specDetail').scrollIntoView({behavior:paused?'instant':'smooth'});
    };
    for(const b of main.querySelectorAll('[data-mass],[data-plate]'))b.onclick=()=>{
      select(+(b.dataset.mass??b.dataset.plate));stage.scrollIntoView({behavior:paused?'instant':'smooth'});
      keys[selected].focus({preventScroll:true});
    };
    return ()=>{
      clearTimeout(hoverTimer);
      window.removeEventListener('hashchange',hashChanged);
      preference.removeEventListener('change',motionChanged);
      theme.disconnect();
      art.stop();
    };
  }
  // Construct framed strips in 3D; the centerline and twist are separate.
  // Resolve each winding in the mesh, with a separate local view for dense windings.
  function sculpture(host,selectedIndex,resume){
    const canvas=document.createElement('canvas');
    host.replaceChildren();
    canvas.tabIndex=0;canvas.setAttribute('aria-label','Rotate the illustration by dragging or using the arrow keys. Double-click to reset.');
    host.append(canvas);
    const ctx=canvas.getContext('2d'),{sin,cos,PI,exp}=Math,turn=2*PI;
    let width,height,scale,time=0,last=0,frame,visible=false,index=-1;
    let yaw=0,pitch=0,drag,over=false,mx=0,my=0,lens=0,blend=1;
    let source=[],target=[],surface=[];
    let seed=4543;
    const rand=()=>((seed=Math.imul(1664525,seed)+1013904223>>>0)/4294967296);
    const stars=range(680).map(()=>[rand(),rand(),rand(),rand()*turn]);
    let steps,model,zoomed=false,inspectTime=0,waveTime=0;
    const size=382;
    let held=null,displayed=-1;
    function readTick(){
      const toggle=$('#holdRun'),action=paused||held!==null?'Play':'Hold';
      if(toggle.textContent!==action)toggle.textContent=action;
      const tick=held??spectrumScenes.playback(waveTime).tick;
      if(tick===displayed)return;
      displayed=tick;
      const snapshot=spectrumScenes.runs[size][tick],count=snapshot.cycles.length;
      const text=tick>=spectrumScenes.end-1
        ? 'Closing mean · ⟨ρ⟩ '+spectrumScenes.target.toFixed(5)+' · '+count+' △'
        : 'Tick '+snapshot.tick+' · '+count+' △ · ρ '+(count/size).toFixed(4);
      $('#runRead').textContent=text;
      $('#runTick').value=tick;
      $('#runTick').setAttribute('aria-valuetext','Tick '+snapshot.tick+', '+count+' triangles');
      $('#traceBars .now')?.classList.remove('now');
      $('#traceBars').children[tick].classList.add('now');
    }
    function startRun(){
      displayed=-1;held=null;waveTime=paused?spectrumScenes.seedTime*.85:0;
      const counts=spectrumScenes.runs[size].map(f=>f.cycles.length);
      const peak=Math.max(...counts);
      $('#traceBars').innerHTML=counts.map(v=>`<i style="height:${v*100/peak}%"></i>`).join('');
      const toggle=$('#holdRun');
      $('#runTick').oninput=e=>{held=+e.target.value;readTick();wake()};
      toggle.onclick=()=>{
        if(held===null&&!paused){held=displayed;readTick();wake();return}
        const {seedTime,interval}=spectrumScenes;
        if(held!==null)waveTime=held===spectrumScenes.end?0:held===0?seedTime*.63:seedTime+(held-.5)*interval;
        held=null;
        if(paused){paused=false;resume()}
        wake();
      };
      readTick();wake();
    }
    function build(){
      steps=zoomed?180:Math.max(180,12*(model.w||1));
      target=[];
      if(model.twists)for(let k=0;k<model.twists.length;k++){
        for(let j=0;j<=steps;j++){
          const t=j/steps;
          if(zoomed){
            // Straighten a three-turn interval of the local frame, preserving signed phase.
            const theta=turn*model.twists[k]*3*t/model.w;
            target.push([(k-1)*.59,t*1.86-.93,0,.188*cos(theta),0,-.188*sin(theta),model.twists[k]?1:.05]);
          }else target.push(spectrumModel.frame(model,k,t));
        }
      }
      source=target.map((v,j)=>surface.length===target.length?surface[j]:[...v.slice(0,3),0,0,0,v[6]]);
      blend=paused?1:0;
      wake();
    }
    function set(i,record){
      if(particles[i].symbol==='ρ*')startRun();
      index=i;model=record;zoomed=false;
      build();
    }
    function zoom(on){zoomed=on;inspectTime=0;build()}
    const palettes=[
      [204,170,259,38,321],[28,347,267,203,48],[164,206,267,340,35],
      [252,189,307,218,32],[342,27,194,272,151],[37,17,323,264,178,190,210]
    ];
    function fieldGeometry(project,ease){
      const symbol=particles[index].symbol;
      const shade=(h,l=night?65:42)=>'hsl('+h+',86%,'+l+'%)';
      function edge(a,b,h,alpha,w=1){
        ctx.globalAlpha=ease*alpha;ctx.lineWidth=w;ctx.strokeStyle=shade(h);
        ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.stroke();
      }
      function glow([x,y],h,r=4,alpha=1){
        ctx.globalAlpha=ease*alpha;
        const s=r*5,g=ctx.createRadialGradient(x,y,0,x,y,s);
        g.addColorStop(0,shade(h,70));g.addColorStop(.24,shade(h,56));
        g.addColorStop(1,'hsla('+h+',90%,52%,0)');
        ctx.globalAlpha*=night?.55:.26;
        ctx.fillStyle=g;ctx.fillRect(x-s,y-s,2*s,2*s);
        ctx.globalAlpha=ease*alpha;ctx.fillStyle=shade(h,night?78:43);
        ctx.beginPath();ctx.arc(x,y,r,0,turn);ctx.fill();
        ctx.fillStyle='white';ctx.beginPath();ctx.arc(x,y,r*.5,0,turn);ctx.fill();
      }
      const tween=(a,b,t)=>a.map((v,i)=>v+(b[i]-v)*t);
      const radial=(a,r,z)=>project(r*cos(a),r*sin(a),z);
      function pulse(points,h,position,size=4){
        const n=points.length-1;
        for(let j=14;j>=0;j--){
          const u=((position-j*.006)%1+1)%1*n;
          const i=Math.min(n-1,Math.floor(u));
          const q=tween(points[i],points[i+1],u-i);
          if(!j)glow(q,h,size);
          else {ctx.fillStyle=shade(h);ctx.globalAlpha=ease*(1-j/15);
            ctx.beginPath();ctx.arc(q[0],q[1],size*(1-j/15),0,turn);ctx.fill()}
        }
      }
      function cycle(n,r,z,h,sign=1,tilt=0){
        const path=(rad,d)=>range(n+1).map(j=>{
          const a=sign*turn*j/n-PI/2;
          return project(rad*cos(a),rad*sin(a)*cos(tilt),z+d+rad*sin(a)*sin(tilt));
        });
        for(let l=-13;l<=13;l++){
          const pts=path(r+l*.004,l*.008);
          for(let j=0;j<n;j++)edge(pts[j],pts[j+1],h+l,l===0?.96:.2,l===0?2.5:1);
          if(l%4===0)pulse(pts,h+l,time*.17+l*.228,2.4);
        }
        const pts=path(r,0);
        for(let j=0;j<n;j++)glow(pts[j],h,6);
        pulse(pts,h,time*.17,5);
        return pts;
      }
      function ring(r,z,h,speed=1,tilt=0){
        const points=range(97).map(j=>{
          const a=turn*j/96;
          return project(r*cos(a),r*sin(a)*cos(tilt),z+r*sin(a)*sin(tilt));
        });
        for(let j=0;j<96;j++)edge(points[j],points[j+1],h,.54,1.4);
        pulse(points,h,time*speed*.17);
      }
      if(symbol==='β₅'){
        const points=range(5).map(k=>{
          const [x,y,z]=spectrumModel.frame(model,k,.22);
          return project(x,y,z);
        });
        for(const a of points.slice(0,3))for(const b of points.slice(3)){
          edge(a,b,36,.52+.44*cos(time*1.7),2);glow(a,36,3);glow(b,36,3);
        }
      }else if(model.fold){
        glow(project(-.715,0,0),39,9);
      }else if(symbol==='γ'){
        cycle(4,.99,0,196);
        ring(.48,0,164);
        const a=turn*time*.17;
        edge(project(0,0,0),radial(a,.48,0),164,1,2);
        glow(project(0,0,0),164);
      }else if(symbol==='W'){
        const triangle=cycle(3,1,0,349);
        for(const sign of [-1,1]){
          const path=range(65).map(j=>{
            const t=j/64,base=tween(triangle[1],triangle[2],t);
            return tween(base,project(0,-.54,.49*sign),.76*sin(PI*t));
          });
          if(sign<0)path.reverse();
          for(let j=0;j<64;j++)edge(path[j],path[j+1],sign>0?186:38,.9,2.4);
          pulse(path,sign>0?186:38,time*.31,5);
        }
      }else if(symbol==='Z'){
        cycle(3,1.11*Math.sqrt(1-spectrumModel.mixing),-.08,344,1,-.28);
        cycle(4,1.11*Math.sqrt(spectrumModel.mixing),.08,199,-1,.12);
      }else if(symbol==='g'){
        for(let k=0;k<3;k++){
          const a=k*turn/3,b=a+turn/3,h=[345,162,213][k];
          for(let l=-1;l<=1;l+=2){
            const points=range(81).map(j=>{
              const t=j/80,q=sin(PI*t);
              return radial(a+t*(b-a),.92-.28*q,l*.35*q);
            });
            for(let j=0;j<80;j++){
              edge(points[j],points[j+1],h,.12,13);
              edge(points[j],points[j+1],h,.9,2);
            }
            if(l<0)points.reverse();
            pulse(points,h,time*.24,5);
          }
          glow(radial(a,.92,0),h,8);
        }
        ring(.36,0,40,1,.45);ring(.27,0,280,-1,-.56);
      }else if(symbol==='H'){
        spectrumScenes.higgs(project,time,scale,edge,glow,ctx,night,ease);
      }else if(symbol==='ρ*'){
        readTick();
        spectrumScenes.vacuum(project,waveTime,scale,edge,glow,ctx,night,ease,size,held);
      }
      ctx.globalAlpha=1;
    }
    function projection(cx,cy,size,phi,angle,az){
      const c=cos(angle),s=sin(angle),u=cos(phi),v=sin(phi);
      const ca=cos(az),sa=sin(az);
      return function project(x,y,z){
        const X=x*c-y*s,Y=x*s+y*c,Z=Y*v+z*u;
        const ratio=size/(1-Z*.134),q=Y*u-z*v;
        return [(X*ca-q*sa)*ratio+cx,(q*ca+X*sa)*ratio+cy,Z];
      }
    }
    function colors(p){
      return p.symbol==='β₅'?[197,219,253,23,43]:palettes[p.col>=4?p.col:p.row-1];
    }
    // Amplitude in radians, peak angular speed in radians per second.
    // A wider sweep takes longer, keeping its peak speed unchanged.
    const sweep=(seconds,amplitude,peakSpeed)=>amplitude*sin(seconds*peakSpeed/amplitude);
    function draw(){
      const cx=width*.5,cy=height*.5;
      const p=particles[index],palette=colors(p);
      const ease=blend*blend*(3-2*blend);
      if(blend===1)surface=target;
      else surface=target.map((v,j)=>v.map((a,l)=>source[j][l]*(1-ease)+a*ease));
      // Preview a different entry without inheriting or discarding the selected view.
      const selected=index===selectedIndex();
      const phi=(selected?pitch:0)+(zoomed ? .12+sweep(inspectTime,.26,.0351) : .59+sweep(time,.54,.0682));
      const angle=(selected?yaw:0)+(zoomed ? sweep(inspectTime,.25,.0378) : time*.155-.44);
      const roll=zoomed ? 0 : .34+sweep(time,.38,.0285);
      const project=projection(cx,cy,scale,phi,angle,roll);
      ctx.clearRect(0,0,width,height);
      const halo=ctx.createRadialGradient(cx,cy,0,cx,cy,scale*1.62);
      halo.addColorStop(0,'hsla('+palette[0]+',88%,55%,'+(night?.17:.115)+')');
      halo.addColorStop(1,'hsla('+palette[0]+',88%,55%,0)');ctx.fillStyle=halo;ctx.fillRect(0,0,width,height);
      ctx.strokeStyle=night?'#94d6ff':'#376575';
      ctx.lineWidth=.65;
      for(let k=0;k<3;k++){
        ctx.globalAlpha=k===0?.28:.15;
        ctx.beginPath();ctx.ellipse(cx,cy,scale*(1.21+k*.11),scale*(1.21-k*.32),.3-k*.38,0,turn);ctx.stroke();
      }
      for(let j=0;j<120;j++){
        const a=turn*j/120+time*.025,r=scale*1.21;
        ctx.globalAlpha=j%10?.24:.68;
        ctx.beginPath();ctx.moveTo(cx+r*cos(a),cy+r*sin(a));
        const d=r+(j%10?3:9);ctx.lineTo(cx+d*cos(a),cy+d*sin(a));ctx.stroke();
      }
      ctx.fillStyle=night?'#c2eaff':'#064c72';
      for(const [x,y,d,a] of stars){
        const px=x*width+10*cos(a+time*.15),py=y*height+10*sin(a+time*.15);
        const near=lens*exp(-((px-mx)**2+(py-my)**2)/2400);
        ctx.globalAlpha=Math.min(1,.13+d*.31+.12*cos(a+time)+near);
        ctx.beginPath();ctx.arc(px+(px-mx)*near*.4,py+(py-my)*near*.4,.3+d**4*1.16+near,0,turn);ctx.fill();
      }
      if(model.fold){
        let a=-PI/2;
        weights(p).forEach((x,j)=>{
          ctx.globalAlpha=.96;ctx.strokeStyle=stateColors[j];ctx.lineWidth=scale*.032;
          ctx.beginPath();ctx.arc(cx,cy,scale*1.21,a,a+turn*x);ctx.stroke();
          a+=turn*x;
        });
      }
      if(!model.twists){
        fieldGeometry(project,ease);
        return;
      }
      const slices=[],tracks=[],rollCos=cos(inspectTime*.54),rollSin=sin(inspectTime*.54);
      let prev;
      for(let j=0;j<surface.length;j++){
        const [x,y,z,rx,dy,rz,active]=surface[j];
        // Roll each straightened strand about its own axis, preserving its turn count.
        const dx=zoomed?rx*rollCos+rz*rollSin:rx;
        const dz=zoomed?rz*rollCos-rx*rollSin:rz;
        const left=project(x-dx,y-dy,z-dz),right=project(x+dx,y+dy,z+dz);
        const depth=(left[2]+right[2])/2;
        const k=Math.floor(j/(steps+1)),l=j%(steps+1);
        const band=[left,right,depth];tracks.push(band);
        const stride=steps>1200?(model.twists[k]?12:Math.floor(steps/180)):1;
        if(l%stride===0||l===steps){
          if(l)slices.push([prev,band,(prev[2]+depth)*.5,k,l,active]);
          prev=band;
        }
      }
      slices.sort((a,b)=>a[2]-b[2]);
      const mix=(a,b,q)=>a+(b-a)*q;
      for(const [[a,b],[d,e],z,k,j,active] of slices){
        const h=palette[k%palette.length]+20*sin(turn*j/steps+time*.47);
        const near=lens*exp(-((d[0]-mx)**2+(d[1]-my)**2)/2100);
        const hl=cos(j*turn/steps*3-time*1.1+k*2);
        const light=(night?42:46)+z*16+hl*8+near*19;
        const sat=active*(night?90:84);
        if(steps>1200&&model.twists[k]){
          // At subpixel pitch, draw the helical boundary of every turn as wire.
          const start=k*(steps+1)+j-12;
          ctx.beginPath();
          for(let l=0;l<=12;l++){
            const [x,y]=tracks[start+l][0];
            ctx.lineTo(x,y);
          }
          ctx.strokeStyle='hsl('+h+','+sat+'%,'+light+'%)';
          ctx.lineWidth=2.1;ctx.globalAlpha=.81;ctx.stroke();
          ctx.strokeStyle='white';ctx.globalAlpha=.36;ctx.lineWidth=.48;ctx.stroke();
          continue;
        }
        const color='hsl('+h+','+sat+'%,'+light+'%)';
        ctx.globalAlpha=.88;
        ctx.fillStyle=color;ctx.strokeStyle=color;ctx.lineWidth=.9;
        ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.lineTo(e[0],e[1]);ctx.lineTo(d[0],d[1]);ctx.closePath();ctx.fill();ctx.stroke();
        ctx.globalAlpha=.38;ctx.strokeStyle=night?'#080c31':'#24164e';ctx.lineWidth=1;
        ctx.beginPath();
        for(let l=1;l<13;l++){
          const f=l/13;ctx.moveTo(mix(a[0],b[0],f),mix(a[1],b[1],f));ctx.lineTo(mix(d[0],e[0],f),mix(d[1],e[1],f));
        }
        ctx.stroke();
        ctx.strokeStyle='white';ctx.globalAlpha=Math.min(1,.44+z*.26+near*.5);ctx.lineWidth=.8;
        ctx.beginPath();
        for(const f of [0,.07,.24,.5,.85,1]){
          ctx.moveTo(mix(a[0],b[0],f),mix(a[1],b[1],f));ctx.lineTo(mix(d[0],e[0],f),mix(d[1],e[1],f));
        }
        ctx.stroke();
      }
      ctx.globalCompositeOperation=night?'lighter':'source-over';
      for(let k=0;k<surface.length/(steps+1);k++){
        for(let j=0;j<34;j++){
          const f=(time*.078+j*.618+k*.37)%1;
          const [a,b,z]=tracks[k*(steps+1)+Math.floor(f*steps)];
          if(z<-.34)continue;
          const q=j%2?-.07:.99;
          const x=mix(a[0],b[0],q),y=mix(a[1],b[1],q);
          ctx.globalAlpha=.69+.3*cos(j+time*1.5);
          if(j%6===0){
            const g=ctx.createRadialGradient(x,y,0,x,y,17);
            g.addColorStop(0,'hsl('+palette[k]+',100%,70%)');g.addColorStop(1,'hsla('+palette[k]+',100%,70%,0)');
            ctx.fillStyle=g;ctx.fillRect(x-17,y-17,34,34);
          }
          ctx.fillStyle='white';ctx.beginPath();ctx.arc(x,y,j%6?.95:2.1,0,turn);ctx.fill();
        }
      }
      ctx.globalAlpha=1;ctx.globalCompositeOperation='source-over';
      if(model.fold||index===4)fieldGeometry(project,ease);
    }
    function tick(now){
      frame=0;if(!visible||!width||index<0)return;
      const dt=Math.min(.075,(now-last)/1000);
      if(dt<.027&&!paused&&!drag){wake();return}
      last=now;
      if(!paused&&!over){
        time+=dt;
        if(zoomed)inspectTime+=dt;
        if(particles[index].symbol==='ρ*'&&held===null)waveTime+=dt;
      }
      blend=paused?1:Math.min(1,blend+dt*2.45);
      lens=paused?0:lens+(Number(over)-lens)*(1-exp(-dt*9));
      draw();
      if(!paused&&(!over||blend<1||lens<.999))wake();
    }
    function wake(){if(!frame)frame=requestAnimationFrame(tick)}
    const resize=new ResizeObserver(()=>{
      width=host.clientWidth;height=host.clientHeight;
      scale=Math.min(width*.387,height*.387);
      const ratio=Math.min(devicePixelRatio,1.75);
      canvas.width=width*ratio;canvas.height=height*ratio;
      ctx.setTransform(ratio,0,0,ratio,0,0);wake();
    });
    const io=new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;wake()});
    io.observe(host);resize.observe(host);
    canvas.onpointerenter=canvas.onpointermove=e=>{
      mx=e.offsetX;my=e.offsetY;over=true;
      if(drag){yaw=drag.yaw+(mx-drag.x)*.011;pitch=drag.pitch+(my-drag.y)*.011}
      wake();
    };
    canvas.onpointerdown=e=>{canvas.setPointerCapture(e.pointerId);drag={yaw,pitch,x:e.offsetX,y:e.offsetY}};
    canvas.onpointerup=canvas.onpointercancel=e=>{drag=null;over=e.pointerType==='mouse'&&canvas.matches(':hover');wake()};
    canvas.onpointerleave=()=>{over=false;wake()};
    function resetView(){drag=null;yaw=pitch=0;wake()}
    canvas.ondblclick=resetView;
    canvas.onkeydown=e=>{
      if(!['ArrowLeft','ArrowRight','ArrowUp','ArrowDown','Home'].includes(e.key))return;
      e.preventDefault();
      if(e.key==='Home')return resetView();
      else if(e.key==='ArrowLeft'||e.key==='ArrowRight')yaw+=e.key==='ArrowLeft'?-.22:.22;
      else pitch+=e.key==='ArrowUp'?-.22:.22;
      wake();
    };
    return {wake,set,zoom,resetView,stop(){cancelAnimationFrame(frame);resize.disconnect();io.disconnect()}};
  }
  return {render,animate};
}
