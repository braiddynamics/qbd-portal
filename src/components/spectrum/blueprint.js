import {spectrumModel} from './model';
import {spectrumScenes} from './scenes';
import {range} from './range';
const svg = (w,h,name,content)=>`<svg viewBox="0 0 ${w} ${h}" role="img" aria-label="${name}" xmlns="http://www.w3.org/2000/svg">${content}</svg>`;
// Orthographic schematics. Use the model's invariants rather than a camera view.
export function spectrumBlueprint(p,model,shares,colors,plateId=''){
  const paper='#091522',cyan='#56e1f3',mint='#66efbd',gold='#ffbd62',red='#ff8096',
    white='#dfedf8',gray='#95afc7',guide='#46708a',violet='#bcafff';
  const a=[],tau=Math.PI*2;
  const path=(d,c=guide,w=1,dash='')=>a.push(`<path d="${d}" fill="none" stroke="${c}" stroke-width="${w}" stroke-dasharray="${dash||'none'}"/>`);
  const line=(x,y,X,Y,...style)=>path('M'+x+' '+y+'L'+X+' '+Y,...style);
  const dot=(x,y,c,r=5,fill=paper)=>a.push(`<circle cx="${x}" cy="${y}" r="${r}" stroke="${c}" stroke-width="1.6" fill="${fill}"/>`);
  const txt=(x,y,value,c=white,size=14,anchor='middle')=>a.push(`<text x="${x}" y="${y}" text-anchor="${anchor}" font-size="${size}" fill="${c}">${value}</text>`);
  const arrow=(x,y,dx,dy,c)=>a.push(`<path transform="translate(${x} ${y}) rotate(${Math.atan2(dy,dx)*360/tau})" d="M6 0L-5 -4L-3 0L-5 4Z" fill="${c}"/>`);
  function cycle(n,r,c,sign=1,angle=-Math.PI/2,x=200,y=202){
    const pts=range(n).map(i=>[x+r*Math.cos(angle+sign*tau*i/n),y+r*Math.sin(angle+sign*tau*i/n)]);
    pts.forEach(([x,y],i)=>{
      const [u,v]=pts[(i+1)%n];
      line(x,y,u,v,c,2.2);
      arrow(.42*x+.58*u,.42*y+.58*v,u-x,v-y,c);
    });
    for(const pt of pts)dot(...pt,c);
    return pts;
  }
  // A full turn has two edge crossings. Draw a clearance under the overpass.
  function twist(x,y,h,r,sign,c,turns=1){
    if(!sign){
      for(let j=0;j<=8;j++)line(x-r,y+j*h/8,x+r,y+j*h/8,guide,1);
      for(const k of [-1,1])line(x+k*r,y,x+k*r,y+h,gray,2);
      return;
    }
    const gap=turns>1?22:0,step=(h-gap)/(2*turns);
    for(let j=0;j<2*turns;j++){
      const top=y+j*step+(j>=turns?gap:0),end=top+step,mid=(top+end)/2;
      for(const k of [-sign,sign]){
        const d=`M${x-k*r} ${top} C${x-k*r} ${mid} ${x+k*r} ${mid} ${x+k*r} ${end}`;
        if(k===sign)path(d,paper,Math.min(8,step*.57));
        path(d,k===sign?c:gray,k===sign&&model.w?3.3:2.4);
      }
    }
    if(gap){
      for(const offset of [-4,4]){
        const mid=y+h/2+offset;
        line(x-r-4,mid+5,x+r+4,mid-5,c,2);
      }
    }
    for(const v of [y,y+h])line(x-r,v,x+r,v,c,1);
  }
  let title,footer,symbolInk=cyan;
  a.push(`<defs><pattern id="draftGrid" width="20" height="20" patternUnits="userSpaceOnUse"><path d="M0 20V0H20" fill="none" stroke="#193447" stroke-width=".7"/><circle r="1.1" fill="#507285"/></pattern></defs><rect width="400" height="400" fill="${paper}"/><rect x="16" y="48" width="368" height="304" fill="url(#draftGrid)"/>`);
  for(const y of [47,353])line(16,y,384,y);
  for(const x of [17,383])for(const y of [48,352])path(`M${x} ${y+(y===48?10:-10)}V${y}h${x===17?10:-10}`,gray,1.3);
  if(model.w){
    title='RIBBON FRAMING';
    // One literal turn at unit winding, then a logarithmic sample of complete turns.
    const turns=1+Math.round(1.75*Math.log10(model.w));
    const ink=[cyan,gold,mint][p.row-1];
    symbolInk=ink;
    const radius=25-2*(turns-1);
    const xs=[94,200,306];
    const ys=[103,285];
    for(const y of ys)line(33,y,352,y,guide,1,'3 5');
    line(45,103,45,285,gray);
    arrow(45,109,0,-1,gray);arrow(45,279,0,1,gray);
    for(const [j,x] of xs.entries()){
      const w=model.twists[j],c=w?ink:gray;
      txt(x,80,'R'+['₁','₂','₃'][j],c,17);
      line(x,89,x,298,guide,1,'4 5');
      twist(x,103,182,w?radius:25,Math.sign(w),c,turns);
      txt(x,325,w>0?'+'+w:w===0?'0':'−'+Math.abs(w),c,23);
    }
    if(p.row===1){
      const linkY=turns>1?183:194;
      const left=xs[0]+radius,right=xs[1]-radius;
      line(left,linkY,right,linkY,gold,1.6,'4 3');
      for(const x of [left,right])dot(x,linkY,gold,3);
    }
    footer=turns===1?'1 full turn per active ribbon':'Log scale   /   double break = omitted turns';
  }else if(model.fold){
    title='FOLDED BRAID';
    for(const x of [78,146,214]){
      line(x,64,x,336,guide,1,'4 4');
      twist(x,74,78,17,1,cyan);
      twist(x,248,78,17,-1,mint);
      for(const k of [-1,1]){
        line(x+k*17,152,146,200,cyan,1.6);
        line(146,200,x+k*17,248,mint,1.6);
      }
    }
    dot(146,200,gold,6,gold);
    line(156,200,216,200,gold,1,'3 3');txt(221,205,'F',gold,15,'start');
    txt(311,86,'β₊   +1',cyan,15);txt(311,323,'β₋   −1',mint,15);
    line(252,63,252,336,guide,1,'2 5');
    txt(313,131,'|Uαᵢ|²',white,14);
    let offset=0;
    shares.forEach((v,j)=>{
      a.push(`<circle cx="313" cy="178" r="31" fill="none" stroke="${colors[j]}" stroke-width="7" pathLength="1" stroke-dasharray="${v} ${1-v}" stroke-dashoffset="${-offset}" transform="rotate(-90 313 178)"/>`);
      offset+=v;
      txt(313,235+20*j,['ν₁','ν₂','ν₃'][j]+' '+(100*v).toFixed(1)+'%',colors[j],13);
    });
    footer='F = fold vertex   /   W₊ + W₋ = 0';
  }else if(p.symbol==='β₃'){
    title='BRAID WORD';
    const lanes=[107,200,293],order=[0,1,2],tones=[cyan,mint,violet];
    lanes.forEach((x,j)=>{line(x,83,x,317,guide,1,'4 4');txt(x,73,'R'+(j+1),tones[j])});
    for(let i=0;i<6;i++){
      const j=i%2,y=83+39*i;
      txt(46,y+25,j?'σ₂':'σ₁',gray);
      for(const k of [0,1,2].filter(k=>k!==j).concat(j)){
        const x=lanes[k],u=lanes[k===j?k+1:k===j+1?k-1:k];
        const d=`M${x} ${y} C${x} ${y+18} ${u} ${y+21} ${u} ${y+39}`;
        if(k===j)path(d,paper,10);
        path(d,tones[order[k]],3.6);
      }
      [order[j],order[j+1]]=[order[j+1],order[j]];
    }
    lanes.forEach((x,j)=>txt(x,339,'R'+(order[j]+1),tones[order[j]]));
    footer='(σ₁σ₂)³   /   full twist';
  }else if(p.symbol==='β₅'){
    title='PENTA-RIBBON';
    const inks=[cyan,'#58adff','#958bff',gold,'#ff864e'];
    const lanes=[102,144,186,228,270],order=[0,1,2,3,4];
    txt(104,74,'COLOR  SU(3)',cyan,16);
    txt(296,74,'WEAK  SU(2)',gold,16);
    line(22,207,378,207,gray,1.4,'5 5');
    // One full bundle turn, as in frame(): (σ₁ σ₃ σ₂ σ₄)⁵.
    // Exchange neighboring lanes while retaining each ribbon's identity.
    for(let step=0;step<10;step++){
      const x=55+step*29, upper=[step%2,step%2+2];
      const draw=(lane,to)=>{
        const y=lanes[lane],v=lanes[to],color=inks[order[lane]];
        // Match tangents through the inner lanes, rounding the two return arcs.
        const dy=(v-y)/3;
        const start=lane===0||lane===4||step===0?y:y+dy;
        const end=to===0||to===4||step===9?v:v-dy;
        const d=`M${x} ${y} C${x+10} ${start} ${x+19} ${end} ${x+29} ${v}`;
        if(lane<to)a.push(`<path d="${d}" fill="none" stroke="${paper}" stroke-width="15" pathLength="100" stroke-dasharray="60 40" stroke-dashoffset="-20"/>`);
        path(d,color,8);
        path(d,paper,3);
      };
      const outer=step%2?0:4;
      draw(outer,outer);
      for(const k of upper){
        draw(k+1,k);
        draw(k,k+1);
        [order[k],order[k+1]]=[order[k+1],order[k]];
      }
    }
    for(const [i,y] of lanes.entries()){
      for(const right of [false,true]){
        const id=right?order[i]:i;
        dot(right?345:55,y,inks[id],6);
        txt(right?368:32,y+5,'R'+(id+1),inks[id],15);
      }
    }
    line(26,293,374,293,guide);
    txt(36,316,'ADJACENT EXCHANGES',gray,12,'start');
    txt(36,339,'σ₁   σ₂   σ₃   σ₄',white,17,'start');
    txt(247,316,'SECTOR LINKS',gray,12);
    txt(247,339,'3 × 2 = 6',white,16);
    for(const i of [0,1,2])for(const j of [0,1]){
      const x=315+20*i,y=318+17*j;
      dot(x,y,inks[i],6);
      dot(x,y,inks[j+3],2,inks[j+3]);
    }
    footer='(σ₁ σ₃ σ₂ σ₄)⁵   /   full bundle turn';
  }else if(p.symbol==='γ'){
    title='PHASE TRANSPORT';
    cycle(4,129,cyan,1,-Math.PI/4);
    path('M64 202H336 M200 68V336',guide,1,'4 5');
    dot(200,202,mint,64,'none');line(200,202,249,161,mint,2);
    dot(200,202,mint,3);arrow(248,162,49,-41,mint);
    path('M231 202A31 31 0 0 0 224 182',gold,1.5);
    txt(244,197,'φ',gold,16);txt(200,86,'U(1)',cyan,16);
    footer='4-cycle   /   Q = T³ + Y';
  }else if(p.symbol==='Z'){
    title='NEUTRAL MIXING';
    const s=spectrumModel.mixing;
    for(const [n,r,c,k] of [[3,150*Math.sqrt(1-s),red,1],[4,150*Math.sqrt(s),cyan,-1]]){
      dot(200,198,guide,r,'none');cycle(n,r,c,k,n===3?-Math.PI/2:-Math.PI/4,200,198);
    }
    txt(112,332,'cos θ  ·  W³',red);txt(288,332,'−sin θ  ·  B',cyan);
    footer='sin² θ = '+s.toFixed(4)+'   /   radius ∝ amplitude';
  }else if(p.symbol==='W'){
    title='CHARGED BRIDGE';
    const [,right,left]=cycle(3,146,red,1,-Math.PI/2,200,216);
    path(`M${right} Q200 73 ${left}`,cyan,2);arrow(200,181,-1,0,cyan);
    path(`M${left} Q200 137 ${right}`,gold,2);arrow(200,213,1,0,gold);
    for(const pt of [right,left])dot(...pt,red);
    txt(200,164,'W⁺',cyan,17);txt(200,240,'W⁻',gold,17);
    txt(200,325,'SU(2)ᴸ',gray,16);
    footer='3-cycle   /   opposite transitions';
  }else if(p.symbol==='g'){
    title='COLOR EXCHANGE';
    const pts=[[200,88],[80,296],[320,296]];
    pts.forEach(([x,y],j)=>{
      const [u,v]=pts[(j+1)%3];
      for(const k of [-1,1]){
        const a=(x+u)/2+k*(v-y)*.09,b=(y+v)/2-k*(u-x)*.09;
        path(`M${x} ${y} Q${a} ${b} ${u} ${v}`,cyan,1.7);
        arrow((x+2*a+u)/4,(y+2*b+v)/4,k*(u-x),k*(v-y),cyan);
      }
    });
    pts.forEach(([x,y],j)=>{dot(x,y,[red,mint,cyan][j],7);txt(x,y+(j?29:-18),'R'+(j+1))});
    for(const [x,label,c] of [[176,'H₁',gold],[224,'H₂',violet]]){
      dot(x,232,c,19);txt(x,237,label,c);
    }
    footer='6 exchange + 2 diagonal generators';
  }else if(p.symbol==='ρ*'){
    title='BETHE TREE  /  ROOT DETAIL';
    const {cycle}=spectrumScenes;
    const tree=spectrumScenes.tree.filter(n=>n.depth<=3);
    const pts=tree.map(({parent,depth},i)=>{
      // Flatten alternating elevation splits into the plane for the root detail.
      const az=depth===3?tree[parent].az+(i%2?1:-1)*13*Math.PI/180:tree[i].az;
      const r=[0,55,108,149][depth];
      return [200+r*Math.cos(az),194+.96*r*Math.sin(az)];
    });
    function link(i,j,closing=false){
      const [x,y]=pts[i],[u,v]=pts[j],hot=cycle.includes(i)&&cycle.includes(j);
      const color=hot?gold:cyan;
      line(x,y,u,v,color,hot?2.6:1.3,closing?'5 5':'');
      arrow(.45*x+.55*u,.45*y+.55*v,u-x,v-y,color);
    }
    tree.forEach(({parent},i)=>{if(i)link(parent,i)});
    link(cycle[2],0,true);
    pts.forEach(([x,y],i)=>{
      const d=tree[i].depth,hot=cycle.includes(i);
      dot(x,y,hot?white:d===2?gold:cyan,[9,7,5,4][d],hot?gold:paper);
    });
    txt(223,198,'root',white,13,'start');
    footer='Seed at tick 0   /   first 4 levels';
  }else{
    title='GEOMETRIC RESERVOIR';
    txt(200,78,'Graph motion in the braid frame',gray);
    line(73,96,327,96,white);arrow(327,96,1,0,white);
    const rails=[cyan,gold,red];
    for(const dir of [-1,1]){
      const end=200+dir*88;
      for(let j=0;j<5;j++){
        const y=126+36*j;
        for(let k=0;k<3;k++){
          const x=end+dir*k*37;
          if(k<2)line(x,y,x+dir*37,y,guide);
          if(j<4){
            line(x,y,x,y+36,guide);
            if(k<2)line(x,y,x+dir*37,y+36,guide);
          }
        }
      }
      for(let j=0;j<5;j++)for(let k=0;k<3;k++)dot(end+dir*k*37,126+36*j,cyan,3);
    }
    const lanes=[162,198,234],order=[0,1,2];
    for(let j=0;j<4;j++){
      const pos=j%2,x=112+44*j;
      for(const i of [0,1,2].filter(i=>i!==pos).concat(pos)){
        const u=lanes[i],v=lanes[i===pos?i+1:i===pos+1?i-1:i];
        const d=`M${x} ${u} C${x+20} ${u} ${x+24} ${v} ${x+44} ${v}`;
        if(i===pos)path(d,paper,10);
        path(d,rails[order[i]],3.5);
      }
      [order[pos],order[pos+1]]=[order[pos+1],order[pos]];
    }
    for(const i of [0,1,2]){
      line(38,lanes[i],112,lanes[i],rails[i],2);
      line(288,lanes[i],362,lanes[i],rails[order[i]],2);
    }
    cycle(3,23,gold,1,-Math.PI/2,79,315);
    txt(126,312,'3-cycle density',white,14,'start');
    txt(126,334,'ρ₃* ≈ 0.0290',gold,15,'start');
    footer='Matter braid   /   v ∝ √ρ₃*';
  }
  if(plateId){
    const drawing=a.join('').replaceAll('draftGrid',plateId);
    return `<svg viewBox="10 43 380 315" aria-hidden="true" font-family="Consolas,monospace" stroke-linejoin="round">${drawing}</svg>`;
  }
  txt(20,31,title,white,14,'start');txt(380,31,p.symbol,symbolInk,19,'end');
  txt(200,381,footer,gray,14);
  return svg(400,400,p.name+' · '+title+' · '+model.read,
    '<g font-family="Consolas,monospace" stroke-linejoin="round">'+a.join('')+'</g>');
}
