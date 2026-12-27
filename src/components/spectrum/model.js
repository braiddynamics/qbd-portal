// Numerical inputs come from the Spectrum records and the matching sections of the local text.
export const spectrumModel=(()=>{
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
  // NuFIT 6.0 (2024), IC24 with SK atmospheric data, best-fit values.
  // Δm²3l means Δm²31 for NO and Δm²32 for IO. Offsets are relative to
  // the lightest state, with no assumed absolute mass.
  function oscillation(inverted=false){
    const a=.308,b=inverted?.550:.470,c=inverted?.02231:.02215;
    const delta=(inverted?274:212)*PI/180;
    const cross=2*sqrt(a*(1-a)*b*(1-b)*c)*cos(delta);
    const electron=[(1-a)*(1-c),a*(1-c),c];
    const muon=[a*(1-b)+(1-a)*b*c+cross,(1-a)*(1-b)+a*b*c-cross,b*(1-c)];
    const tau=electron.map((x,i)=>1-x-muon[i]);
    const offsets=inverted?[.002484-.0000749,.002484,0]:[0,.0000749,.002513];
    return {weights:[electron,muon,tau],offsets};
  }
  function model(p){
    const triple=/^\((-?\d+), (-?\d+), (-?\d+)\)$/.exec(p.writheConfig);
    if(triple){
      const twists=triple.slice(1).map(Number);
      const w=Math.abs(twists[0]);
      const count=twists.reduce((n,x)=>n+x*x,0)-(p.row===1?w:0);
      const rule=['2w² − w','w²','3w²'][p.row-1];
      return {twists,w,count,read:'W = '+p.writheConfig+'　 N₃ = '+count.toLocaleString('en-US'),
        note:'§7.4.6 · With w = '+w+', the benchmark gives N₃ = '+rule+' = '+count.toLocaleString('en-US')+
          (p.row===1?'. The two active ribbons share '+w+' units.':'.')+
          ' Each signed unit adds one full turn relative to the projected radial frame. Gray marks zero twist. The common closed braid is a drawing choice. The vector specifies framing, not a unique path through space.'};
    }
    if(p.row===4&&p.col<=3)return {fold:true,twists:[1,1,1],read:'β₊ ↔ β₋　 ·　 W₊ + W₋ = 0',
      note:'§9.6.1 · Three equal +1 framings meet their −1 partners at the gold fold. This is one neutral example with a nonzero fold cost. The model gives no generation-specific twist counts here, so the three flavors share this geometry.'};
    const fields={
      'β₃':['3 ribbons　 ·　 B₃','§6.2 · The three strands make one collective full twist, a closed representative of (σ₁σ₂)³. The colored edges track the strands. No particle-specific framing is assigned.'],
      'β₅':['5 ribbons　 ·　 3 × 2 = 6 links','§§9.2–9.4 · Three color strands and two weak strands form a five-strand bundle. Six cross-sector links fade together to illustrate fragmentation. The timing and embedding are illustrative.'],
      g:['su(3)　 ·　 3 × 2 + 2 = 8','§8.3 · Each of three pairs carries two quadratures of exchange. The two central rings encode the independent traceless diagonal directions. These are the eight directions of the algebra, not eight simultaneous particles.'],
      'γ':['U(1)　 ·　 Q = T³ + Y','§§8.5.4, 8.7.7 · A phase marker circulates on the four-edge channel. The inner hand follows its angle on the unit circle. One revolution is a display convention.'],
      W:['SU(2)ᴸ　 ·　 W⁺ ↔ W⁻','§8.4 · The three-edge bridge carries opposite transitions between two doublet components. The two paths show the charged raising and lowering operations.'],
      Z:['sin² θᵂ = '+mixing.toFixed(4),'§8.5.5 · With k = 3, μ = 0.40, ρ = 0.029 and ΔV = 2, r = exp(−μρΔV)/k. The triangle and quadrilateral have radii proportional to cos θ and sin θ, where sin² θ = r/(1+r). Opposite traversal marks the relative minus sign in Z.'],
      H:['ρ₃* ≈ 0.0290　 ·　 v ∝ √ρ₃*','§8.7.1 · The knot represents matter. In its frame, the graph moves through the braid. The Higgs field corresponds to the collective density of three-cycles in the graph. This weave illustrates geometric drag. The path and speed are illustrative, and the density is the ensemble benchmark.'],
      'ρ*':['C(ρ*) = D₀(ρ*)　 ·　 ρ* ≈ '+rho.toFixed(5),'§§3.2, 5.2 · Three branches leave the root. Each subsequent internal site has two children. The dashed edge marks the initial return from site 4 to the root. Gold triangles are active directed cycles. A red flash marks an edge being deleted. The equilibrium density above belongs to the mean-field equation.']
    };
    const [read,note]=fields[p.symbol];
    return {read,note,twists:p.symbol==='β₃'?[0,0,0]:p.symbol==='β₅'?[0,0,0,0,0]:null};
  }
  // The frame is the radial vector projected normal to the centerline, with
  // its second axis given by the right-handed cross product T × N.
  function frame(m,k,t){
    const n=m.twists.length,a=t*tau,b=a+tau*k/n;
    const f=m.fold?Math.abs(cos(a/2)):1;
    const df=m.fold?-.5*sin(a/2)*Math.sign(cos(a/2)):0;
    const radius=.715+.267*f*cos(b),z=.267*f*sin(b);
    const dr=.267*(df*cos(b)-f*sin(b));
    const dz=.267*(df*sin(b)+f*cos(b));
    const norm=Math.hypot(radius,dz),len=Math.hypot(norm,dr);
    const angle=tau*m.twists[k]*(m.fold?1-f:t);
    const span=(n===5?.093:.137)*f;
    const x=span*cos(angle)*norm/len;
    const y=span*(sin(angle)*dz-cos(angle)*dr*radius/len)/norm;
    const h=span*(-sin(angle)*radius-cos(angle)*dr*dz/len)/norm;
    return [radius*cos(a),radius*sin(a),z,x*cos(a)-y*sin(a),x*sin(a)+y*cos(a),h,m.twists[k]||!m.w?1:.05];
  }
  return {model,frame,mixing,rho,flux,oscillation};
})();
