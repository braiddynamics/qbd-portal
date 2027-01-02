# §24.1.5.2 — Radial Comparison Enclosures
from fractions import Fraction
from math import nextafter, inf

class I:
    def __init__(self,a,b=None):
        self.l,self.h = float(a),float(a if b is None else b)
        assert -inf < self.l <= self.h < inf
    def __add__(self,y):
        y=iv(y)
        return I(nextafter(self.l+y.l,-inf),nextafter(self.h+y.h,inf))
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,y):
        return self+(-iv(y))
    def __rsub__(self,y):
        return iv(y)+(-self)
    def __mul__(self,y):
        y=iv(y)
        a,b,c,d=self.l*y.l,self.h*y.l,self.l*y.h,self.h*y.h
        return I(nextafter(min(a,b,c,d),-inf),nextafter(max(a,b,c,d),inf))
    __rmul__=__mul__
    def __truediv__(self,y):
        y=iv(y)
        assert y.l>0
        return self*I(nextafter(1./y.h,-inf),nextafter(1./y.l,inf))
    def __repr__(self):
        return f'[{self.l},{self.h}]'

def iv(y):
    return y if isinstance(y,I) else I(y)

def partial(n, q):
    return sum(Fraction((-1)**j, (2*j+1)*q**(2*j+1)) for j in range(n+1))


pi_box = I(3.141592653589793, 3.1415926535897936)
assert pi_box.l < 16*partial(13, 5) - 4*partial(4, 239)
assert pi_box.h > 16*partial(12, 5) - 4*partial(5, 239)
P = 4*pi_box
C=I(29979245800)
# Trial polynomials in squared fractional radius, in ascending power order.
trials = {2:[1,-.68114047,.43044641,-.21549356,.13364838,-.07228183,.01777889],
          2.5:[1,-.87708550,.68077416,-.45501152,.30166177,-.15118162,.03532515]}

def slope(r,u,b):
    return -(1+u)*r*(b+P*u*u)/(2*(1-2*r*r*b))

def integrate(y,n):
    u=I(y)*10**15*168000/(C*C)
    b=P*u/3
    rows=[]
    step=1./n
    assert n & (n-1)==0
    lo=0
    for i in range(2*n):
        a=i*step
        end=a+step
        r=I(a,end)
        # Bootstrap u by a strict inward enclosure. b is the weighted mean.
        U=I(u.l-5*step,u.h+step)
        B=I(min(b.l,(P*U/3).l),max(b.h,(P*U/3).h))
        s=slope(r,U,B)
        assert U.l < (u+I(0,step)*s).l and (u+I(0,step)*s).h < U.h
        U=u+I(0,step)*s
        B=I(min(b.l,(P*U/3).l),max(b.h,(P*U/3).h))
        if i:
            w=1-I(a)*a*a/(I(end)*end*end)
            B=b+I(0,w.h)*(P*U/3-b)
        s=slope(r,U,B)
        rows.append((r,U,B))
        # Integrate m'=4 pi r^2 u with u(a+t) enclosed by u(a)+t*s.
        A=I(a)
        m=A*A*A*b+P*step*((A*A+A*step+I(step)*step/3)*u+
                         step*(A*A/2+2*A*step/3+I(step)*step/4)*s)
        if i:
            # Taylor remainder bounded throughout the cell away from the origin.
            db=(P*U-3*B)/r
            f=1-2*r*r*B
            df=-4*r*B-2*r*r*db
            H=B+P*U*U
            ds=-((1+U+r*s)*H+(1+U)*r*(db+2*P*U*s))/(2*f)-s*df/f
            u=u+step*(slope(A,u,b)+step*ds/2)
        else:
            u=u+step*s
        b=m/(I(end)*end*end)
        assert s.h<0 or (i==0 and U.l>0 and B.l>0)
        if u.l>0:
            lo=end
        if u.h<0:
            return rows,I(lo,end)
    raise AssertionError("no surface")

def ratio(row,R,surface_f,coef):
    r,u,b=row
    t=(r/R)*(r/R)
    B=D=E=I(0)
    # Horner update for B and its first two derivatives.
    for c in reversed(coef):
        E,D,B=E*t+2*D,D*t+B,B*t+c
    assert B.l>0
    f=1-2*r*r*b
    z=f*surface_f/((1+u)*(1+u)*(1+u)*(1+u))
    G=R*R*(b+P*u*u)/f
    H=R*R*(P*u-b)/f
    d=z*((3*u-2)*G+2*u*H)
    return -(2*u*z*(10*D+4*t*E)+d*(3*B+2*t*D))/B-z*(t*G*G+4*G-2*P*R*R*u*u/f)

def check(y,n):
    rows,R=integrate(y,n)
    # Include every interval that could contain the zero-pressure surface.
    fs=[1-2*R*R*b for r,u,b in rows if r.h>=R.l]
    f=I(min(x.l for x in fs),max(x.h for x in fs))
    assert f.l>0
    vals=[ratio(row,R,f,trials[y]) for row in rows]
    low,high=min(v.l for v in vals),max(v.h for v in vals)
    print(f"{y:3.1f} {n:5} {R.l:.14f} {R.h:.14f} {low: .10f} {high: .10f}")
    return low,high

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    bounds = {
        (8192, 2): (.02731, .03627), (8192, 2.5): (-.03407, -.02312),
        (16384, 2): (.02955, .03402), (16384, 2.5): (-.03132, -.02586),
    }
    print("§24.1.5.2 Radial Comparison Enclosures")
    print("rho     n R_left           R_right          ratio_min     ratio_max")
    for (n, y), (lower, upper) in bounds.items():
        low, high = check(y, n)
        assert nextafter(lower, inf) < low <= high < nextafter(upper, -inf)
    print("status: pass")
