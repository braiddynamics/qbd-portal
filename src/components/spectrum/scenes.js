import vacuumRuns from './vacuum-replay.json';
// Shared topology and two different spatial layouts for the k=3 tree.
export const spectrumScenes=(()=>{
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
  // Decode exactly the directed graph at each tick. Projection coordinates
  // stay at the original tree sites even when tree edges disappear.
  const runs={};
  for(const [size,run] of Object.entries(vacuumRuns)){
    const frames=[];
    for(const snapshot of run.frames){
      const last=frames.at(-1);
      const edges=new Set(snapshot.edges.map(([i,j])=>i*size+j));
      const active=new Set(),faces=new Set();
      for(const triangle of snapshot.cycles){
        faces.add(triangle.join(','));
        triangle.forEach((i,k)=>active.add(i*size+triangle[(k+1)%3]));
      }
      const removed=last?[...last.edges].filter(e=>!edges.has(e)):[];
      frames.push({...snapshot,edges,removed,active,faces});
    }
    runs[size]=frames;
  }
  // Weight the last two real snapshots to illustrate the rounded mean-field target.
  const rate=.75,interval=.62/rate,seedTime=1.35/rate,fade=.48/rate,end=runs[382].length-1;
  const target=.03706,highShare=382*target-14;
  const closingStart=seedTime+(end-2)*interval;
  const period=closingStart+interval/highShare;
  function playback(time){
    const t=time%period;
    const position=(t-seedTime)/interval;
    const tick=min(end,max(0,Math.floor(position)+1));
    return {tick,fraction:tick===0?t/seedTime:clamp(position-tick+1),
      reset:smooth((t-period+fade)/fade)};
  }
  function vacuum(project,time,scale,edge,glow,ctx,night,ease,size=382,held=null){
    const {tick,fraction,reset}=held===null?playback(time):{tick:held,fraction:.75,reset:0};
    const state=runs[size][tick],last=runs[size][tick-1];
    const pts=tree.slice(0,size).map(n=>project(...n.point));
    const unit=max(.61,scale/205),stack=[],heat=new Float32Array(size);
    const gold=night?39:26;
    const alpha=1-reset;
    const entering=tick===0?smooth(fraction*3):smooth(fraction*3.8);
    const flash=1-smooth((fraction-.22)/.72);
    const decode=id=>[Math.floor(id/size),id%size];
    for(const id of state.removed){
      if(entering===1)break;
      const [i,j]=decode(id);
      edge(pts[i],pts[j],349,(1-entering)*.69,1.7*unit);
    }
    for(const id of state.edges){
      const [i,j]=decode(id),a=pts[i],b=pts[j],z=(a[2]+b[2])/2;
      const level=max(tree[i].depth,tree[j].depth);
      const treeEdge=tree[j].parent===i,hot=state.active.has(id);
      const fresh=last?!last.edges.has(id):!treeEdge;
      const f=(fresh?entering:1)*alpha;
      const w=unit*(treeEdge?3.1-.27*level:1.22);
      stack.push([z,()=>{
        const h=treeEdge?175+level*4:222;
        edge(a,b,h,f*clamp((treeEdge?.95:.58)-.066*level+.2*z),w);
        if(hot){
          const lit=last?.active.has(id)?.55:.57+.43*flash;
          edge(a,b,gold+flash*7,lit*f,unit*(level<=2?2.9:1.6));
          if(!treeEdge&&fresh&&fraction<.6)glow(between(a,b,clamp(fraction/.6)),gold,unit*2.7,f*(1-fraction/.6));
          if(level<=2){
            const q=between(a,b,.57),theta=Math.atan2(b[1]-a[1],b[0]-a[0]);
            for(const sign of [-1,1]){
              const dir=theta+sign*.52;
              edge(q,[q[0]-5*unit*cos(dir),q[1]-5*unit*sin(dir)],gold,f,1.5*unit);
            }
          }
        }
      }]);
    }
    for(const triangle of state.cycles){
      const [a,b,c]=triangle.map(i=>pts[i]);
      const fresh=!last?.faces.has(triangle.join(','));
      const strength=(fresh?entering*(.58+.42*flash):.52)*alpha;
      for(const i of triangle)heat[i]=max(heat[i],strength);
      stack.push([(a[2]+b[2]+c[2])/3,()=>{
        ctx.fillStyle=night?'#ffba45':'#ff8c14';
        ctx.globalAlpha=ease*strength*(fresh?.27:.16);
        ctx.beginPath();ctx.moveTo(a[0],a[1]);ctx.lineTo(b[0],b[1]);ctx.lineTo(c[0],c[1]);ctx.closePath();ctx.fill();
        if(tick===0){
          const pos=fraction*3,k=Math.floor(pos);
          glow(between(pts[triangle[k]],pts[triangle[(k+1)%3]],pos-k),gold,unit*4,strength);
        }
      }]);
    }
    pts.forEach((p,i)=>{
      const depth=tree[i].depth,h=heat[i];
      const radius=unit*[8.4,6,4.9,4.1,3.6,3.1,2.45,1.96][depth]*(1+.17*p[2]);
      stack.push([p[2]+.07,()=>{
        const hue=h>0?gold:175+depth*4;
        if(h>.32||depth<3)glow(p,hue,radius*(.7+h*.45),alpha*(.44+.52*h));
        const opacity=ease*alpha*clamp(.99+.22*p[2]-.04*depth+.35*h);
        const warmth=smooth(h/.28);
        ctx.globalAlpha=opacity;
        ctx.beginPath();ctx.arc(p[0],p[1],radius*(1+h*.22),0,tau);
        const base=night?'#5ce4f4':'#087994';
        ctx.fillStyle=depth>4?base:night?'#0b2031':'#f6fbfa';
        ctx.fill();
        if(warmth){
          ctx.globalAlpha=opacity*warmth;
          ctx.fillStyle=night?'#ffc063':'#ea821d';
          ctx.fill();
        }
        if(depth<=4||h>.5){
          ctx.globalAlpha=opacity*(depth<=4?1:smooth((h-.5)*4));
          ctx.lineWidth=unit*(depth<=2?1.9:1.2);
          ctx.strokeStyle=h>.5?'#fff1c4':h>.14?'#d68024':base;ctx.stroke();
        }
      }]);
    });
    stack.sort((a,b)=>a[0]-b[0]).forEach(x=>x[1]());
  }
  // Arc-length table for an open trefoil with two horizontal leads.
  // All three rails continue out into rows of the moving substrate.
  const path=[],step=.174;
  let length=0;
  function append(p){
    const prev=path[path.length-1];
    if(prev)length+=hypot(...p.map((x,i)=>x-prev.p[i]));
    path.push({p,s:length});
  }
  const lead=.16;
  append([-2,-.085,0]);
  for(let i=0;i<=840;i++){
    const t=i/840,a=t*tau;
    append([.272*(sin(a)+2*sin(2*a))+lead*(smooth((t-.91)/.09)+smooth(t/.09)-1),
      .272*(cos(a)-2*cos(2*a))+.187,.345*sin(3*a)*smooth(min(t,1-t)/.055)]);
  }
  append([2,-.085,0]);
  function sample(s){
    let l=0,r=path.length-1;
    while(r-l>1){
      const mid=(r+l)>>1;
      if(path[mid].s<s)l=mid;else r=mid;
    }
    return between(path[l].p,path[r].p,(s-path[l].s)/(path[r].s-path[l].s));
  }
  const frames=Array.from({length:501},(_,i)=>{
    const s=length*i/500,p=sample(s),a=sample(s-.004),b=sample(s+.004);
    const dx=b[0]-a[0],dy=b[1]-a[1],dz=b[2]-a[2],h=hypot(dx,dy),len=hypot(h,dz);
    return {s,p,n:[-dy/h,dx/h,0],v:[-dx*dz/(h*len),-dy*dz/(h*len),h/len]};
  });
  function higgs(project,time,scale,edge,glow,ctx,night,ease){
    const unit=scale/210,flow=time*.205,queue=[],rows=[],tones=[192,39,329];
    const fade=p=>smooth((1.38-hypot(...p))/.36);
    const wave=(x,y)=>.073*sin(x*4+time*.52+y*2)+.041*sin(y*7-time*.6);
    const mesh=(x,y)=>[x,y-.085,wave(x,y)-.17*exp(-2*(x*x+y*y))];
    // The phase on the far side includes the extra distance through the braid.
    const delta=length-4-Math.round((length-4)/step)*step;
    for(let row=-8;row<=9;row++){
      const y=step*row,arr=[];
      for(let j=-10;j<=10;j++){
        const a=step*j+((flow-2+step*20)%step);
        const x=a-delta*smooth((a+.5));
        const u=x-flow;
        const p=mesh(x,y);
        p[1]+=.048*sin(6*u+row*1.76+time*.31);
        p[0]+=.035*sin(row*2.4+u*5);
        // Adjacent rows bend toward the three rails as the weave tightens.
        p[1]-=y*.24*exp(-3*y*y-9*(abs(x)-.79)**2);
        p[2]+=.12*sin(y*7+time*.6)*exp(-3*x*x);
        const dist=hypot(x,y),f=fade(p)*(.3+.7*smooth(dist/.94))*(abs(row)>1?1:1-smooth((abs(x)-.2)/.42));
        arr.push({p,q:project(...p),f});
      }
      rows.push(arr);
    }
    function wire(A,B,alpha=.64){
      const f=min(A.f,B.f);
      if(f<=0)return;
      const h=night?194:203;
      queue.push([(A.q[2]+B.q[2])*.5,()=>edge(A.q,B.q,h,alpha*f,1.12*unit)]);
    }
    for(let j=0;j<rows.length;j++)for(let i=0;i<rows[j].length;i++){
      const site=rows[j][i];
      if(!site.f)continue;
      if(i)wire(site,rows[j][i-1]);
      if(j){
        wire(site,rows[j-1][i]);
        const k=i+((j%2)?1:-1);
        if(rows[j-1][k])wire(site,rows[j-1][k],.39);
      }
      queue.push([site.q[2]+.005,()=>glow(site.q,193,2.3*unit,site.f*.8)]);
    }
    const junctions=new Map();
    for(let k=-1;k<=1;k++){
      const tone=tones[k+1];
      let last;
      for(let i=0;i<frames.length;i++){
        const {p,n,v,s}=frames[i],dist=min(s,length-s);
        const form=smooth((dist-.66)/1.19),phase=sin(s*1.6-time*.65)*.61;
        const span=k*lerp(step,.068,form);
        const point=p.map((x,j)=>x+span*(n[j]*cos(phase*form)+v[j]*sin(phase*form)));
        point[2]+=wave(point[0],point[1]+.085)*(1-.68*form)-.17*exp(-2*(point[0]**2+point[1]**2))*(1-form);
        const q=project(...point),f=fade(point);
        const width=.003+.029*form;
        const axis=n.map((x,j)=>width*(x*cos(phase*form)+v[j]*sin(phase*form)));
        const l=project(...point.map((x,j)=>x-axis[j])),r=project(...point.map((x,j)=>x+axis[j]));
        const node={q,l,r,f,s};
        if(last&&f>0){
          const a=last.q,b=q,alpha=min(f,last.f),depth=(a[2]+b[2])/2;
          const L=last.l,R=last.r;
          const hue=lerp(194,tone,smooth(form*1.3))+12*sin(s*1.8-time*.37);
          const pulse=cos((s-flow)*tau/step);
          const light=(night?49:43)+depth*24+9*sin(3*s-time)+pulse*3;
          queue.push([depth,()=>{
            ctx.fillStyle=ctx.strokeStyle='hsl('+hue+',82%,'+light+'%)';
            ctx.globalAlpha=ease*alpha;
            ctx.lineWidth=.92;
            ctx.beginPath();ctx.moveTo(L[0],L[1]);ctx.lineTo(R[0],R[1]);ctx.lineTo(r[0],r[1]);ctx.lineTo(l[0],l[1]);ctx.closePath();
            ctx.fill();ctx.stroke();
            if(form>.1){
              for(const t of [0,.18,.4,.6,.8,1]){
                ctx.strokeStyle=t===1||t===.8?'#081134':'white';
                ctx.globalAlpha=ease*alpha*form*(t===0?.84:t===1?.65:.32);
                ctx.lineWidth=unit*(t===1?1.7:.85);
                ctx.beginPath();
                ctx.moveTo(lerp(L[0],R[0],t),lerp(L[1],R[1],t));
                ctx.lineTo(lerp(l[0],r[0],t),lerp(l[1],r[1],t));ctx.stroke();
              }
            }
          }]);
          const u=(s-flow)/step;
          if(Math.floor(u)>Math.floor((last.s-flow)/step)){
            const m=between(b,a,(u-Math.floor(u))*step/(s-last.s));
            if(form<.94){
              const id=Math.floor(u),site={q:m,f};
              if(junctions.has(id))wire(site,junctions.get(id),.88*(1-form));
              if(junctions.has(id+1))wire(site,junctions.get(id+1),.48*(1-form));
              junctions.set(id,site);
              const j=8+k,base=Math.round((point[0]+step*10)/step);
              for(const r of [j-1,j+1]){
                const choices=rows[r].slice(max(0,base-2),base+2);
                const nearest=choices.sort((a,b)=>abs(a.p[0]-point[0])-abs(b.p[0]-point[0]))[0];
                if(nearest){
                  wire({q:m,f},nearest,.95*(1-form));
                  const other=rows[r][rows[r].indexOf(nearest)+1];
                  if(other)wire({q:m,f},other,.55*(1-form));
                }
              }
            }
            const bright=Math.floor(u)%7===0;
            queue.push([depth+.034,()=>glow(m,hue,unit*(bright?3.4:form>.9?1:2.5),alpha*(bright?1:.82))]);
          }
        }
        last=node;
      }
    }
    ctx.lineCap='round';
    queue.sort((a,b)=>a[0]-b[0]).forEach(x=>x[1]());
    ctx.lineCap='butt';
  }
  return {tree,cycle,runs,end,target,period,playback,interval,seedTime,vacuum,higgs};
})();
