import { loadSculta } from "sculta-3d"
import { writeFileSync, readFileSync } from "node:fs"
import assert from "node:assert/strict"

const cast = [
  // name, outer coat, lining, silk, hair, highlights, eyes, head position and tilt
  ["Martin Luther","302c3d","852d39","534457","522f2b","874537","487680", [1,1,149],[-3,-6,13]],
  ["John Calvin","202942","335477","414660","5c3225","9f5531","579792", [-2,3,154],[8,5,-15]],
  ["John Knox","253537","22635c","475652","ada298","e0d3bd","53768a", [1,1,155],[-7,-5,16]],
  ["Michael Servetus","782737","de884e","ad4340","562125","a83e29","c78b30", [4,2,150],[5,-10,21]],
  ["Erasmus of Rotterdam","392738","784352","644052","b4a18b","e8ceb0","86704c", [-4,4,151],[7,8,-22]],
  ["James White","272c43","922744","424963","bfb5ae","f8f0e3","527589",[0,1,151],[-3,-3,11]],
  ["Leighton Flowers","294768","24605d","416388","523631","996448","537979",[0,2,150],[4,5,-12]],
  ["Augustine of Hippo","732d46","dda456","f3d7af","413337","84746b","b9874a",[0,1,151],[-3,-6,12]],
  ["Pelagius","235357","bb7339","e5c290","693d2d","ae6946","5d836e",[1,1,151],[4,6,-13]]
]
const ink="201928", boot="352534", leather="633732", gold="dca35c", light="ffe49e",
  skin="ffd4b3", blush="ed997e", ivory="fff0cf", paper="eed3a3", white="fffaf0"
const engine = await loadSculta()
const num = x=>Number(x.toFixed(4))
const vec = p=>'('+p.map(num).join(',')+')'
const move = ([x,d,z])=>' | move'+vec([x,-d,z])
const rot = r=>' | rot'+vec(r)
const point = ([x,d,z])=>vec([x,-d,z])
let parts, frame
function group(pos,angles,draw) {
  const parent=frame
  frame=rot(angles)+move(pos)+frame
  draw()
  frame=parent
}
function add(label,color,expr,smooth=0) {
  const rgb=color.match(/../g).map(h=>parseInt(h,16)/255)
  parts.push(label+'_'+parts.length+' = '+expr+frame+(smooth?' | smooth(angle='+smooth+')':'')+
    ' | mat("c'+color+'", color='+vec(rgb)+', roughness='+(color===gold?0.36:0.78)+')')
}
function oval(name,c,p,r,a=[0,0,0],n=16) {
  add(name,c,'sphere(1,segs='+n+',rings='+Math.max(8,n/2)+') | scale'+vec(r)+rot(a)+move(p),65)
}
function block(name,c,p,r,a=[0,0,0]) {
  add(name,c,'box'+vec(r)+rot(a)+move(p))
}
// Each cross-section is height, lateral and forward offset, then the two radii.
function loft(name,c,rings,n=12,smooth=50) {
  const profiles=rings.map(([z,x,d,w,h=w])=>{
    const xy=Array.from({length:n},(_,i)=>{
      const a=2*Math.PI*i/n
      return vec([x+w*Math.cos(a),-d+h*Math.sin(a)])
    })
    return '('+num(z)+',['+xy.join(',')+'])'
  })
  add(name,c,'loft(['+profiles.join(',')+'])',smooth)
}
function panel(name,c,rows,t=.32,smooth=0) {
  add(name,c,'sheet(['+rows.map(row=>'['+row.map(point).join(',')+']').join(',')+'],t='+t+')',smooth)
}
function cutout(name,c,path,d,t=.35) {
  add(name,c,'extrude2d(['+path.map(vec).join(',')+'],'+num(d-t/2)+','+num(d+t/2)+')'+rot([90,0,0]))
}
function rod(name,c,p,q,r,s=r,n=12) {
  const [x,d,z]=q.map((v,i)=>v-p[i]), len=Math.hypot(x,d,z)
  const tilt=Math.atan2(Math.hypot(x,d),z)*180/Math.PI, yaw=Math.atan2(-d,x)*180/Math.PI
  group(p,[0,0,yaw],()=>group([0,0,0],[0,tilt,0],()=>{
    loft(name,c,[[0,0,0,r],[len,0,0,s]],n,45)
  }))
}
const both=[-1,1]
const lerp=(p,q,f)=>p.map((v,i)=>v+(q[i]-v)*f)
function face(id,hair,shine,iris,skin="ffd4b3") {
  const round=id===0, beard=id===1||id===2, er=id===4, fire=id===3
  const width=round?18.6:17
  loft('portrait',skin,[[-15,0,6,2.3,3.4],[-13,0,4,8,8.6],[-10,0,2,round?14.8:12.6,12.4],
    [-6,0,1,width-.9,14.6],[-1,0,0,width,16],[6,0,-.4,width,15.8],[12,0,-1,14,13],[16,0,-1,8,7],[17,0,-1,2,1.8]],32,76)
  for(const s of both){
    oval('ear',skin,[s*(width-.4),.1,-5],[2.5,1.7,3.9],[0,12*s,0])
    oval('flush',blush,[s*width,1.48,-4.8],[1.28,.45,2.3],[0,12*s,0])
    group([s*7.55,round?14.45:14.2,-3.5],[0,0,s*(round?21:24)],()=>{
      const flip=arr=>arr.map(([x,z])=>[s*x,z])
      const slope=[.1,1.1,1.55,.65,-.55,.75,-.18,1.2,.19][id]
      const top=3+slope
      cutout('lash',ink,flip([[-5.35,2.8],[3.5,top+.7],[6.6,top+1],[5.15,top-.65],[4.5,-1.8],[2.4,-3.65],[-1.8,-3.86],[-4.6,-2.1]]),-.31,1.05)
      cutout('eye',white,flip([[-4.65,1.85],[4.28,top-.45],[3.8,-1.55],[2,-3.12],[-1.8,-3.26],[-4,-1.72]]),.25,.25)
      const gx=-.38*s+[-.4,.45,-.35,-.65,.6,.45,-.5,.55,-.53][id]
      oval('limbal',ink,[gx,.43,-.36],[3.05,.22,3.43])
      oval('iris',iris,[gx,.62,-.47],[2.52,.21,2.91])
      oval('pupil',ink,[gx,.79,.18],[1.58,.16,2.33])
      oval('glint',white,[gx-1.04,.98,1.08],[.87,.12,1.01])
      oval('spark',white,[gx+1.22,.89,-1.62],[.36,.11,.43])
      cutout('lid',ink,flip([[-5.38,2.8],[4.3,top+.85],[6.6,top+1.25],[4,top-.52],[-4.9,1.66]]),1,.22)
      cutout('brow',id===2?'655247':ink,flip([[-5.5,4.9],[2.4,6.3+slope],[5.8,5.6+slope],[2,5.5+slope],[-4.8,3.95]]),-.42,.7)
      for(let k=0;k<3;k++) rod('blush',blush,[s*(1.4+k),-.75,-5.23],[s*(1.95+k),-.61,-4.32],.13)
    })
  }
  loft('nose',skin,[[-8,0,15,1,.85],[-7.4,0,15.5,1.08,1.48],[-5,0,15.25,.32,.52]],6,0)
  if(id>=7) return ancientPortrait(id===7,hair,shine)
  if(id>=5) return modernPortrait(id===5,hair,shine)
  if(!beard){
    const curve=fire||round?.6:er?.23:-.25
    rod('mouth','863f3d',[-1.86,14.52,-10.1+curve],[.3,14.66,-10.15],.105,.19)
    rod('mouth','863f3d',[.3,14.66,-10.15],[1.74,14.61,-10.04+curve],.19,.09)
  }
  oval('hair',hair,[0,-4,fire?3:1.25],[width+1.15,16.05,fire?18.48:17.47],[0,0,0],28)
  for(const s of both) {
    for(let j=0;j<4;j++){
      const x=s*(width-(j-1)*(j-1)*1.53),d=7-j*6.3
      const z=-9-1.8*j+(j%2)*3-(fire?3:0)
      loft('lock',j===2?shine:hair,[[z,x+s*3,d+2,.13],[z+3.5,x+s*.2,d,2.45,3.3],[1,x-s*.8,d,3.35,4.9],[9,x-s*2,d-1,2.1,3.4]],9)
    }
  }
  if(fire) {
    for(let j=-3;j<=3;j++){
      const x=j*4.5,d=16-j*j*.52
      loft('fringe',j===-2||j===2?shine:hair,[[[.2,3,2,-.9,3,4,-1.5][j+3],x+3,d+.9,.12],[7,x-.6,d-.35,3.9,2.4],
        [13,x-2,d-3,4.4,3.6],[17-.21*j*j,x-1.5,d-8,3,3]],10)
    }
    for(const s of both)for(let j=0;j<4;j++){
      const x=s*(9+2*j),d=8-j*5
      loft('curl',j===1?shine:hair,[[6,x,d,4],[13,x,d,5],[17,x+s*3,d+2,3],[19+2*j%3,x+s*(8-j),d+3,.12]],9)
    }
    loft('forelock',hair,[[12,-4,6,6],[19,-3,7,5],[23,3,8,2.5],[24,11,9,.15]],10)
  } else {
    for(let j=-2;j<=2;j++){
      const x=j*5.22
      loft('fringe',hair,[[4+(j%2),x+3,15-j*j,.13],[8,x,14-j*j,4.6,2.8],[12,x-2,9-j*j,3,3]],10)
    }
    const hat=round?'282230':er?'4a2432':id===1?'1e1c2d':'243034'
    group([0,-1,0],[er?-14:-6,round?-8:er?10:4,0],()=>{
      loft('hatband',hat,[[6,0,0,width+1.8,17.4],[9,0,0,width+2.3,18.5],[12,0,0,width+.4,17.2]],32)
      if(id===1){
        loft('bonnet',hat,[[9,0,0,21,19],[14,0,0,24,21],[18,0,0,19,17],[21,0,0,16,14]],8,0)
        for(const s of both) loft('corner',hat,[[12,14*s,0,8,13],[17,13*s,0,7,12],[23,16*s,0,.35,1]],6,0)
      } else if(er){
        loft('bonnet',hat,[[8,0,0,20,18],[13,-1,-2,20.6,18.7],[20,-4,-6,16.5,15],[24,-7,-9,11,10],[25,-9,-11,4,5]],16)
        loft('fold','663143',[[7,0,0,20.4,18.3],[9,0,0,21,18.86],[13,0,-1.2,20.7,18.8]],24)
      } else {
        loft('beret',hat,[[8,0,0,20,18],[10,0,0,24,20],[13,-1,-1,round?26:24,21],[16,-2,-2,24,20],[20,-3,-4,17,15],[21,-3,-5,9,7]],28)
        if(id===2) oval('pin',gold,[14,16.39,12.25],[2.25,1.5,2.25],[0,0,35])
      }
    })
  }
  if(beard){
    const grey=id===2, b=grey?-47:-33
    loft('beard',hair,[[b,grey?5:-3,20,.25],[b+8,1,17,5.1,4.3],[-19,0,12,10,6.6],[-13,0,8,13,8.9],[-10.5,0,7,13,8.5]],16)
    for(const s of both){
      loft('whisker',hair,[[-20,6*s,10,2],[-12,11*s,7,5.2,5.1],[-7,15*s,5,2.7,3],[-4,16*s,5,.4]],9)
      for(let j=0;j<2;j++){
        const x=(4+j*4)*s,z=b+5+j*6+2*s
        loft('strand',j?hair:shine,[[z,x+(grey?4:-2),20-j*3,.12],[Math.min(-18,z+8),x*.74,17-j*2,3.3,2.6],[-16,x,15-j*2,3.8,3.23],[-11,x,13-j*2,2,2]],9)
      }
      loft('moustache',shine,[[-15,11*s,16,.18],[-11,6.7*s,16.2,4.35,2],[-9.4,3.2*s,16.27,3.4,1.8],[-8.3,1.9*s,15.8,1.9,1.55]],10)
    }
    oval('lip',ink,[0,16.8,-11.34],[2.87,.4,.55])
  }
}
function book(c,h=22,w=16) {
  block('pages',paper,[0,0,0],[w,4,h])
  for(const s of both)block('cover',c,[0,s*2.3,0],[w+1,.8,h+1])
  block('spine',c,[-w/2,0,0],[1.6,5.3,h+1])
  for(const s of both) {
    block('inlay',gold,[s*(w/2-1),2.76,0],[.29,.18,h-2])
    block('line',gold,[0,2.76,s*(h/2-1)],[w-2,.18,.29])
    block('binding',gold,[-w/2,0,s*(h/2-3)],[1.9,5.6,.68])
  }
  block('cross',gold,[0,2.84,0],[1,.23,h*.49])
  block('crossbar',gold,[0,2.85,1.83],[w*.42,.24,.96])
  block('silk','ac3340',[w*.26,0,-h*.55],[1.4,.5,5])
}
function modernPortrait(james,hair,shine){
  if(james){
    rod('bridge',ink,[-2,17,-2],[2,17,-2],.47)
    for(const s of both){
      const rim=[[1.7,17,-.7],[8,17,.1],[15.4,15,-.3],[14,15,-6.8],[11,16,-8.1],[5,17,-8.1],[2.6,17,-6.9]]
      const pts=rim.map(([x,d,z])=>[s*x,d,z])
      pts.forEach((p,i)=>rod('rim',ink,p,pts[(i+1)%pts.length],i<2?.54:.32))
      rod('temple',ink,pts[2],[17.4*s,0,-2.3],.48)
      rod('hinge',gold,[15.5*s,14,-.55],[15.9*s,12,-.8],.51)
    }
  }else{
    oval('hair',hair,[0,-3,5],[18.4,16.4,15],[0,0,0],28)
    for(const s of both){
      loft('temple',hair,[[-5,s*16.5,4,.6],[4,s*15.4,5,2.6,4],[12,s*12,3,4.1,7],[16,s*9,0,3,6]])
      for(let j=0;j<3;j++)rod('silver','af9887',[s*16.9,5-j*1.6,j-1],[s*17.5,4-j*2,6+j],.1,.49)
    }
    for(let i=-3;i<=3;i++){
      const x=i*4,d=14-i*i*.65,z=18-i*i*.48-i*.8
      loft('wave',hair,[[7+i%2,x-2,d,.35],[11,x,d-1,4.1,3],[z,x+2,d-4,4.7,5],[z+4,x-3,d-6,.18]],10)
      rod('strand',shine,[x-1,d+1.9,11],[x+2,d+.8,z],.13,.64)
    }
  }
  const w=james?8:10
  loft('beard',hair,[[-(james?22:17),0,11,3,3],[-15,0,9,w,7],[-12,0,7,w+2,8.6],[-10,0,7,w,8]],18)
  for(const s of both){
    if(!james)loft('sideburn',hair,[[-15,7*s,9,2,4],[-11,11*s,8,3,4],[-7,14*s,6,2.3,3],[-3,16*s,5,.65]])
    loft('moustache',shine,[[-12,8*s,14,.47],[-10,5*s,15,4.5,1.6],[-8.5,2.8*s,15.5,3,1.5],[-8,1.7*s,15.6,.5]],12)
    if(james)for(let i=0;i<3;i++) rod('whisker',shine,[s*(1+i*2),15.2,-13],[s*i*2,13.3,-21+i],.83,.15)
    rod('smile',ink,[0,16,-11.3],[s*3.9,15.8,james?-11:-10.45],.35,.12)
  }
}
function speaker(id){
  const [,coat,lining,silk,hair,shine,iris,head,angles]=cast[id], james=id===5
  const shirt=james?white:'c3e1ee', trouser=james?coat:'484353'
  group(head,angles,()=>face(id,hair,shine,iris))
  rod('neck',skin,[0,0,121],head,5.5,4)
  loft('jacket',coat,[[76,0,0,15,10],[94,0,0,14,10],[114,0,0,17,11],[123,0,0,18,8],[128,0,0,7,6]],20)
  panel('shirt',shirt,[[[-8,8,127],[8,8,127]],[[-7,12,116],[7,12,116]],[[-.2,11,96],[.2,11,96]]],.7)
  for(let i=0;i<3;i++) oval('button',i===0?ink:'9cabbc',[0,i===0?10:12.1,96+i*7],[.8,.62,.8])
  if(!james)cutout('neckline',skin,[[-4,128],[0,119],[4,128]],10)
  for(const s of both){
    const x=s*(james?13:16),d=s*(james?-4:5)
    loft('slacks',trouser,[[5,x,d,4.7,5.3],[9,x,d,5.34,6.25],[38,x*.8,d,5.1,6],[43,x*.77,d+2,5.55,6],[72,s*7,0,6.85,8],[85,s*6,0,7,8]],12,30)
    group([x,d,0],[0,0,s*15],()=>{
      loft('shoe',james?boot:leather,[[1,0,5,4.7,10.7],[4,0,5,4.55,10.18],[8,0,1,4,6]],16)
      loft('sole',ink,[[0,0,5,4.8,11],[1.6,0,5,4.8,11]],16)
    })
    panel('collar',shirt,[[[0,10,124],[s*5,4,131]],[[s*5,13,116],[s*9,9,123]]],1)
    panel('lapel',silk,[[[s*6,6,129],[s*13,6,125]],[[s*7,12,120],[s*11,11,119]],[[s*6,12.5,118],[s*14,10,119]],[[0,11.5,96],[s*4,11,100]]],.9)
    block('pocket',silk,[s*10,8,88],[8,.9,2.5],[0,-s*4,0])
    if(james){
      cutout('bow',lining,[[0,120],[s*7,124],[s*7,116],[0,118]],14,2.6)
      for(let i=0;i<3;i++)oval('dot',ivory,[s*(3+i*1.5),15.4,119+i%2*2],[.37,.2,.37])
    }
    const holdsBook=s===(james?-1:1)
    const sh=[17*s,0,121],el=[22*s,1,101],hand=holdsBook?[13*s,17,98]:[32*s,16,james?117:111]
    rod('sleeve',coat,sh,el,6,4.65)
    oval('shoulder',coat,sh,[6,6,5.4])
    oval('elbow',coat,el,[4.8,4.8,4.8])
    rod('sleeve',coat,el,lerp(el,hand,.8),4.75,4.2)
    rod('cuff',shirt,lerp(el,hand,.8),lerp(el,hand,.93),3.86)
    oval('palm',skin,hand,[3.7,3.3,4])
    const [a,b,c]=hand
    for(let f=0;f<4;f++){
      const p=[a,b+2,c+2-f*1.41],q=holdsBook?[a-s*4,b+1,c+2-f*1.41]:james&&f===0?[a-s*4.4,b+2,c+10]:[a+s*(james?-3:6-f*.7),b+2,c+(james?2:4)-f*1.6]
      rod('finger',skin,p,q,1.04,.84)
      oval('tip',skin,q,[.85,.85,.85])
    }
    oval('thumb',skin,[a-2.8*s,b+1,c+2],[1.51,1.9,3],[0,-s*18,0])
    if(holdsBook)group([s*8,15,102],[-6,s*14,0],()=>book(james?'69293c':'205451',22,16))
  }
  if(james)oval('knot','711b35',[0,15,119.8],[2.35,1.62,2.8])
  cutout('silk',james?lining:ivory,[[8,112],[10,115],[12,113],[14,114],[15,111]],10.6)
  block('welt',silk,[11.5,10.7,111],[8,.8,1.4])
}
function ancientPortrait(bishop,hair,shine) {
  oval('curls',hair,[0,-5,2],[18.6,14,17],[0,0,0],24)
  for(let j=0;j<18;j++){
    const a=j*Math.PI/9,front=Math.cos(a)
    for(let k=0;k<2;k++){
      const r=15.7-k*4
      oval('curl',j%4===1?shine:hair,[r*Math.sin(a),r*front-1,3+k*8+front*(bishop?10:5)],[4,4,4.8],[0,j*19,0],10)
    }
  }
  oval('crown',hair,[0,-1,15],[12,11,5],[0,0,0],16)
  const end=bishop?-25:-18
  loft('beard',hair,[[end,0,13,2,2],[end+3,0,12,8,5],[-12,0,8,13,8],[-10,0,7,13,8]],16)
  for(const s of both){
    rod('sideburn',hair,[s*16,5,1],[s*10,10,-13],2.4,4.4)
    for(let j=0;j<3;j++)
      oval('lock',j===1?shine:hair,[(3+j*4)*s,14-j*1.5,end+6+j*2],[3.4,3.3,bishop?6:4],[0,17*s,0],12)
    oval('whisker',shine,[s*5,15,-10],[6,2,2],[0,s*14,0])
  }
  oval('lip',ink,[0,16.9,-11.5],[2.2,.4,.53])
}
function ancient(id) {
  const [,coat,lining,silk,hair,shine,iris,head,angles]=cast[id]
  const bishop=id===7, side=bishop?-1:1, skin=bishop?'b77454':'ffd4b3'
  rod('neck',skin,[0,0,121],head,5,5)
  loft('tunic',silk,[[9,0,0,22,14],[63,0,0,17,11],[98,0,0,13,9],[120,0,0,18,10],[128,0,0,6,6]],20)
  for(const s of both) {
    const x=11*s,d=s*side*4
    rod("ankle",skin,[x,d,4],[x,d,16],2.7,3.3)
    oval('foot',skin,[x,d+3,4],[4,9,3])
    oval('sandal',leather,[x,d+3,1.4],[4.6,10,1.4])
    for(const offset of [2,7])oval('strap',leather,[x,d+offset,5],[4.2,1.4,2.1])
    for(const j of [0,1])rod('stripe',lining,[x+j*s*3,12-j,10],[s*(6+j*2),9-j,110],j?.46:1.35)
    const sh=[s*16,0,119],el=[s*23,1,97],grip=s===side
    const hand=grip?[s*13,18,99]:[s*32,14,bishop?117:112]
    rod('sleeve',coat,sh,el,7,6)
    oval('shoulder',coat,sh,[7,8,7])
    oval('elbow',coat,el,[6,6,6])
    rod('sleeve',silk,el,lerp(el,hand,.93),6,4)
    rod('cuff',lining,lerp(el,hand,.68),lerp(el,hand,.81),5.2)
    oval('palm',skin,hand,[3.9,3,4])
    const [a,b,c]=hand
    for(let f=0;f<4;f++){
      const q=[a+s*(grip?-5:5-f*.8),b+2,c+2-f*1.45+(grip?0:4-f*.7)]
      rod('digit',skin,[a,b+2,c+2-f*1.45],q,1.1,.85)
      oval('tip',skin,q,[.9,.9,.9])
    }
    oval('thumb',skin,[a-s*3,b+1,c+2],[1.65,2,3],[0,-s*26,0])
  }
  const rows=[[129,8,7],[123,21,12],[109,20,13],[87,18,13],[58,20,15],[34,24,17]]
  const folds=Array.from({length:25},(_,i)=>i)
  function cloth(i,j){
    const [z,w,d]=rows[j],a=.08+i*(Math.PI-.08)/12,flute=(i%2?-.6:.6)*j*.51
    return [side*(w+flute)*Math.sin(a),(d+flute)*Math.cos(a)-.5,z+Math.sin(a+.75)*j*3.6]
  }
  panel('pallium',coat,rows.map((_,j)=>folds.map(i=>cloth(i,j))),.85,30)
  for(const t of [0,.24])panel('trim',t?gold:lining,folds.map(i=>[t,t+(t?.045:.19)].map(k=>lerp(cloth(i,5),cloth(i,4),k))),1.21)
  for(const n of [0,1,2]){
    const band=[[-13,10,124],[-7,14,115],[5,15,108],[16,9,100]]
    panel('drape',n===0?lining:n===1?coat:gold,band.map(([x,d,z])=>[0,n===0?12:n===1?9:1].map(k=>[side*(x-k*.37),d+n*.58,z-k-(n===2?7:0)])),.7)
  }
  oval('fibula',gold,[-14*side,12,122],[3.9,1.5,3.9])
  oval('stone',lining,[-14*side,13,122],[2.7,1,2.7])
  if(bishop)group([-9,16,101],[-8,-13,0],()=>book('234854',23,18))
  else group([13,18,99],[0,24,0],()=>{
    rod('papyrus',paper,[0,0,-15],[0,0,18],2.8)
    for(const z of [-7,8])rod('tie',lining,[0,0,z],[0,0,z+2],3.1)
    rod('hollow',leather,[0,0,18],[0,0,18.2],1.7)
  })
  group(head,angles,()=>face(id,hair,shine,iris,skin))
}
function figure(id) {
  if(id>=7)return ancient(id)
  if(id>=5)return speaker(id)
  const [,coat,lining,silk,hair,shine,iris,head,angles]=cast[id]
  const l=id===0, cal=id===1, k=id===2, sv=id===3, er=id===4
  const trim=cal?'968081':k?'a69472':gold
  const hip=[-2,2,-2,-4,3][id], shoulder=[0,0,1,2,-2][id], w=l?13:9.5
  const feet=[[-18,17],[-9,10],[-20,17],[-14,17],[-11,10]][id]
  for(const s of both){
    const front=(s===1?1:-1)*[3,-6,-4,8,-7][id],x=feet[s<0?0:1]
    const knee=[[-13,10],[-2,9],[-15,12],[-12,1],[2,9]][id][s<0?0:1]
    loft('stocking',ink,[[6,x,front,2.38,2.7],[22,x*.6+knee*.4,front,3.5,3.85],
      [39,knee,front+2,2.85,3.42],[45,knee,front+3,3.1,3.55],[67,hip+s*5.3,0,4.52,5.1],[90,hip+s*4.2,0,5.5,6]],12)
    group([x,front,0],[0,0,s*18],()=>{
      loft('shoe',boot,[[0,0,5,3.84,9.7],[2,0,5.56,4,10.43],[4,0,5,4,10],[6,0,1.3,3.37,5.86],[10,0,0,2.92,3.32]],12)
      loft('sole',ink,[[0,0,5.3,3.98,10.12],[1.33,0,5.3,4.1,10.4]],12)
      block('buckle',trim,[0,7,5.62],[3,.83,1.64],[28,0,0])
      loft('cuff',leather,[[8,0,0,3,3.4],[10,0,0,3.45,3.78]],12)
    })
  }
  loft('tunic',sv?silk:coat,[[73,hip,0,w+2,8.45],[77,hip,0,w+2.4,8.9],[87,hip,0,w+.8,8.4],[96,hip,0,w-.5,7]],12)
  const bust=l?16:13
  loft('doublet',silk,[[85,hip,0,w+1.8,9.39],[96,hip,0,w,7],[105,hip*.55,0,w-.5,7],
    [117,shoulder,0,bust,9.3],[123,shoulder,0,15,8],[126,shoulder,0,6,5]],14)
  rod('neck',skin,[shoulder,0,121],head,4.19,3.18)
  loft('collar',ivory,[[119,shoulder,0,7.5,7.6],[125,shoulder,0,8,7.5],[131,shoulder,1,6.1,5.94]],16)
  for(const s of both){
    panel('linen',ivory,[[[shoulder,9,125],[shoulder+4.65*s,8,127]],[[shoulder+s,10.52,sv?112:115],[shoulder+4*s,11.8,sv?117:114]]],.63)
  }
  for(let j=0;j<4;j++)oval('button',gold,[hip*(.9-j*.13),7.47+j*.68,103+3.46*j],[.77,.57,.77])
  loft('belt',leather,[[96,hip,0,w+.64,7.43],[100,hip*.83,0,w+.58,7.59]],16)
  block('clasp',trim,[hip,7.69,98],[4.6,.98,3.44])
  block('enamel',lining,[hip,8.2,98],[2.85,.2,1.94])
  // Fluted panels open at the front and lengthen into swept tails.
  for(const s of both) {
    const opening=sv?.65:.39, end=[54,37,29,61,48][id]
    const rows=[[124,shoulder,0,18.3,10,.68],[116,shoulder,0,bust+1,10.8,.58],[100,hip,0,w+1.7,9.3,.47],
      [88,hip,-.5,w+4,11,.36],[73,hip,-2,w+8,13,opening],
      [end,hip,-7,w+14,18,opening+.13]]
    function cloth(j,i,padding=0){
      const [z,c,d,rx,ry,start]=rows[j], f=i/16, a=start+(Math.PI-start)*f
      const r=padding+(i%2?-.94:1)*Math.max(0,j-2)*.57
      return [c+s*(rx+r)*Math.sin(a),d+(ry+r)*Math.cos(a),z-(j===5?(sv?26:13)*Math.sin(f*1.57)+f*3+(i%2?-.7:0):0)]
    }
    const idx=Array.from({length:17},(_,i)=>i)
    panel('mantle',coat,rows.map((_,j)=>idx.map(i=>cloth(j,i))),.87,32)
    panel('hem',lining,idx.map(i=>[cloth(5,i,.62),lerp(cloth(5,i,.65),cloth(4,i,.65),.12)]),.4)
    panel('border',trim,idx.map(i=>[lerp(cloth(5,i,.99),cloth(4,i,.99),.12),lerp(cloth(5,i,.99),cloth(4,i,.99),.143)]),.18)
    panel('lining',lining,rows.slice(2).map((_,j)=>[cloth(j+2,0,.55),lerp(cloth(j+2,0,.6),cloth(j+2,1,.6),.86)]),.44)
    const lapel=[[[shoulder+s*4,5,129],[shoulder+s*10,2,130]],[[shoulder+s*5.8,9.7,123],[shoulder+s*15,7,124]],
      [[shoulder+s*4.35,11,116],[shoulder+s*11,9.9,117]],[[hip+s*3.2,10,102],[hip+s*6.9,9.6,103]],
      [[hip+s*4.85,11.4,85],[hip+s*6.1,11.3,88]]]
    panel('lapel',er?'bb8860':l?'593846':sv?'4b2836':silk,lapel,1.16)
    panel('piping',trim,lapel.map(([a,b])=>[a,lerp(a,b,.15)].map(([x,d,z])=>[x,d+.76,z])),.29)
    if(er||l)for(let j=0;j<8;j++){
      const a=lapel[1+Math.floor(j/4)],b=lapel[2+Math.floor(j/4)]
      const p=lerp(a[1],b[1],j%4/4)
      oval('fur',er?'c89668':'613e45',p,[2.22,1.75,4.48],[0,(j<4?26:14)*s,0],10)
    }
  }
  const arms=[
    [[[-24,1,103],[-16,11,95]],[[25,1,103],[30,15,116]]],
    [[[-21,0,99],[-5,17,96]],[[20,1,102],[9,19,109]]],
    [[[-24,1,101],[-30,7,84]],[[31,0,115],[35,8,136]]],
    [[[-26,-4,106],[-19,-12,91]],[[24,2,104],[31,14,121]]],
    [[[-23,1,101],[-11,18,98]],[[20,1,103],[16,17,119]]]
  ][id]
  for(const s of both){
    const [el,hand]=arms[s<0?0:1], sh=[shoulder+15.3*s,0,121]
    const wrist=lerp(el,hand,.77)
    rod('sleeve',coat,sh,el,6.8,4.44,9)
    oval('shoulder',coat,sh,[6.98,7.16,5.82],[0,s*17,0],10)
    oval('elbow',coat,el,[4.63,4.69,4.6],[0,0,0],10)
    rod('bell',coat,el,wrist,4.65,sv?5.6:7.56,9)
    rod('facing',lining,lerp(el,hand,.69),lerp(el,hand,.794),sv?5.9:7.88,sv?6.3:8.33,9)
    rod('braid',trim,lerp(el,hand,.68),lerp(el,hand,.71),sv?5.96:7.93,sv?6:8,9)
    rod('ruff',ivory,wrist,lerp(el,hand,.91),4.06,4.42,10)
    oval('palm',skin,hand,[3.69,3.16,4.05],[0,s*12,0])
    const [x,d,z]=hand
    for(let f=0;f<4;f++) oval('finger',skin,[x-.28*s,d+2.29,z+2.18-f*1.44],[2.84,1.41,.98],[0,s*6,0],10)
    oval('thumb',skin,[x-2.52*s,d+1.7,z+1.53],[1.43,1.68,2.77],[0,s*26,0],10)
  }
  if(l){
    group([-9.5,11,119],[0,0,0],()=>{
      oval('badge','477f93',[0,0,0],[3.12,.79,3.12])
      for(let j=0;j<5;j++){
        const a=2*Math.PI*j/5
        oval('rose',ivory,[1.34*Math.sin(a),.72,1.34*Math.cos(a)],[1.27,.43,1.27])
      }
      oval('heart','b52d36',[0,1.13,0],[1.26,.42,1.26])
      block('cross',ink,[0,1.58,0],[.33,.18,1.85])
      block('bar',ink,[0,1.6,.24],[1.38,.17,.32])
    })
    group([30,15,116],[0,13,0],()=>{
      rod('scroll',paper,[0,0,-14],[0,0,17],2.53,2.8,20)
      rod('ribbon','ac243e',[0,0,5],[0,0,8],2.9,2.9)
      oval('wax','c32f3d',[0,2.86,6.4],[2.16,.62,2.16])
      oval('stamp',light,[0,3.4,6.4],[1.1,.23,1.1])
      rod('roll',ivory,[0,0,16.1],[0,0,17.4],3)
      rod('hollow','91604b',[0,0,17.4],[0,0,17.5],1.86)
    })
  }
  if(cal)group([1,14.77,104],[-6,-14,5],()=>book('813238',23,17))
  if(k){
    const sash=[[[-17,7,126],[-11,8,127]],[[-14,11.7,120],[-7,12,120]],[[-6,12.4,109],[1,12.3,109]],[[5,11.5,96],[11,10,96]]]
    panel('sash','22625a',sash,.68)
    for(const offset of [.13,.28,.85]){
      panel('stripe',offset===.28?'982d33':gold,sash.map(([a,b])=>[offset,offset+.06].map(f=>{const [x,d,z]=lerp(a,b,f);return [x,d+.79,z]})),.16)
    }
    oval('brooch',gold,[-10,13,118],[2.86,1.04,2.86])
    oval('stone','377675',[-10,14,118],[1.92,.61,1.92])
    rod('index',skin,[34,9,137],[32,10,146],1.58,1.08)
    oval('tip',skin,[32,10,146],[1.08,1.08,1.19])
    group([-29,4,79],[0,-11,-27],()=>book('58372e',20,14))
  }
  if(sv){
    group([-14,8,91],[0,10,-30],()=>{
      block('strap',leather,[0,0,3.51],[3.36,2.8,10])
      loft('purse',leather,[[-4,0,0,3,1.95],[-2,0,0,5.45,3.28],[4,0,0,4.82,2.77]],9)
      loft('flap','8e4731',[[0,0,2,2.36,1.6],[3,0,1,5.13,2.62],[5,0,0,4.95,2.74]],9)
      oval('stud',gold,[0,3.44,1.13],[1,.54,1])
    })
    group([31,14,121],[0,-12,0],()=>{
      loft('flask','89d2cb',[[0,0,0,1.74],[4,0,0,6],[8,0,0,5.53],[13,0,0,2],[17,0,0,2]],16)
      loft('tonic','258b95',[[.6,0,0,2.82],[4,0,0,6.22],[7,0,0,5.92]],16)
      rod('rim',light,[0,0,16],[0,0,17.55],2.6)
      rod('stopper',leather,[0,0,17.5],[0,0,20],1.79,2.14)
      oval('shine',white,[-2.2,4.82,8.32],[.76,.7,2.15],[18,0,0])
    })
  }
  if(er){
    group([-5,14,99],[20,10,0],()=>book('4d6350',15,21))
    group([16,17,119],[0,26,0],()=>{
      rod('quill',gold,[0,0,-13],[0,0,28],.48,.35)
      cutout('plume','dfb979',[[0,7],[-3,12],[-4,20],[-1,18],[-4,23],[-3,29],[1,36],[4,29],[5,24],[2,21],[5,22],[4,16],[2,12]],0,.71)
      rod('shaft',gold,[0,.5,8],[1,.5,34],.34,.09)
    })
  }
  group(head,angles,()=>face(id,hair,shine,iris))
}
const data=[]
for (const [id,[name]] of cast.entries()){
  parts=['units("cm")']
  frame=''
  figure(id)
  const sc=engine.createSession()
  try{
    sc.eval(parts.join('\n'),{strict:true})
    const glb=Buffer.from(sc.exportSceneBytes('glb'))
    const json=JSON.parse(glb.toString('utf8',20,20+glb.readUInt32LE(12)))
    assert.equal(json.nodes.length,parts.length-1)
    assert(json.nodes.every(n=>n.extras.sculta.watertight && !n.extras.sculta.non_manifold_edges))
    const slug=name.toLowerCase().replaceAll(' ','-')
    writeFileSync('models/'+slug+'.glb',glb)
    data.push({name,bytes:glb.toString('base64')})
    console.log(name,json.nodes.length,json.nodes.reduce((a,n)=>a+n.extras.sculta.tris,0),'triangles')
  } catch(e) {
    console.error(name,e.message)
    for(let i=1;i<parts.length;i++)try{sc.eval(parts[i],{strict:true})}catch(err){console.log(parts[i].slice(0,130),err.message);break}
    process.exit(1)
  } finally {sc.free()}
}
// Display plinths are confined to the viewer.
parts=['units("cm")']
loft('base','594346',[[-5.2,0,0,32],[-4.3,0,0,33],[-2.2,0,0,33],[-1.9,0,0,32]],64)
loft('rim',gold,[[-2.2,0,0,33],[-1.52,0,0,33]],64)
loft('top','92705c',[[-1.56,0,0,31.4],[-.54,0,0,31.4],[0,0,0,30.62]],64)
const stage=engine.createSession()
stage.eval(parts.join('\n'),{strict:true})
const base=Buffer.from(stage.exportSceneBytes('glb')).toString('base64')
stage.free()
writeFileSync('Preview.html',readFileSync('viewer.template','utf8').replace('/*MODELS*/',JSON.stringify(data)).replace('/*BASE*/',JSON.stringify({bytes:base})))
