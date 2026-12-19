# A minimal invariant circle without a continuous tangent

## Statement and construction

**Theorem.** There exists a smooth area-preserving diffeomorphism of
\(\mathbb T\times\mathbb R\), isotopic to the identity, with a lift \(F\)
satisfying \(\inf\partial_y F_1>0\), having an invariant essential Lipschitz
graph which is not \(C^1\) and on which every orbit is dense. Its rotation
number on the graph is irrational.

We use \(\mathbb T=\mathbb R/\mathbb Z\) and the area form \(dx\wedge dy\).
Smooth means differentiable to all orders. Write \(x\) for horizontal projection, with
real lifts on arcs. The uniform twist bound gives the required
diffeomorphisms of the full vertical lines onto \(\mathbb R\) by integration
and the inverse function theorem.

The approximations have a single periodic orbit on a separatrix circle.
During a long passage past one of its saddles, an exponentially small
change of transverse coordinate changes the exit phase by order one.
We use a smooth perturbation in a fixed part of the old circle to prescribe
the return on a new circle. The return moves points very little but has
arbitrarily large expansion on one side of its fixed point. The small
displacement will give minimality in the limit. The large expansion will
preserve a definite gap between two chord slopes at arbitrarily small
scales.

### Periodic data

Call an invariant graph \(C\) of a smooth area-preserving map \(f\)
*periodic data* of period \(q\) if the following hold.

* The map is an exact diffeomorphism, meaning \(f^*(y\,dx)-y\,dx\) is
  exact, and is isotopic to the identity. Its restriction to \(C\)
  preserves orientation.
* There is a single periodic orbit on \(C\), of period \(q\). Its points
  cut \(C\) into \(q\) open arcs called gaps. On each gap \(T=f^q\)
  moves every point strictly to the right in the increasing horizontal
  parametrization of the gap.
* Each gap extends smoothly as a graph up to both ends. At every periodic
  point \(T\) has eigenvalues \(a>1\) and \(a^{-1}\).
  The right tangent is the expanding direction and the left tangent the
  contracting direction. The right slope exceeds the left slope.

For \(q=1\) the two ends represent the same point. Define \(B(C)\) as
the maximal horizontal length of a gap and \(D(C)\) as the maximal
forward horizontal displacement under \(T\) measured inside a gap, zero
at endpoints.

**Replacement lemma.** Fix periodic data, one marked periodic point,
and \(\delta>0\). New periodic data \((\widehat f,\widehat C,M)\) can be
constructed with \(M\) arbitrarily large such that
\[
 B(\widehat C)\le D(C)+\delta,\qquad D(\widehat C)<\delta.
\]
At some new periodic point the two slopes are within \(\delta\) of the
respective slopes at the marked point. The graph function can be made
arbitrarily close to the old one in the uniform norm. The map can be
made arbitrarily close in any prescribed finite smooth norm, changing
it only in a compact subset of any prescribed neighborhood of \(C\).

The proof occupies the next sections.

## Local facts

### Smooth saddle coordinates

We record details also for use with a smoothly convergent sequence
of local maps. At a fixed point with distinct positive multipliers
\(a,a^{-1}\), the local stable and unstable branches are smooth and
vary continuously in every fixed smooth norm on a common small
neighborhood under such convergence to a hyperbolic map.

For a proof translate the points to zero and use eigenvector coordinates
with the expanding axis first. Write the map as
\((a X+R(X,Y), bY+S(X,Y))\) with \(b=a^{-1}\) and remainders
vanishing through first order. For small \(Y_0=h\), solve on bounded
sequences indexed by \(j\ge0\)
\[
 X_j=-\sum_{k\ge j}a^{j-1-k}R(X_k,Y_k),\qquad
 Y_j=b^jh+\sum_{0\le k<j} b^{j-1-k} S(X_k,Y_k).
\]
On a sufficiently small closed sup-norm ball the right side maps the
ball to itself and contracts by a factor less than \(1/2\), since the
geometric sums are bounded and the derivatives of the remainders are
small. It preserves the subspace tending to zero. The fixed point is
the unique orbit remaining in the ball with that initial \(Y\)
coordinate, as follows by summing the recurrences. The coordinatewise
remainder maps are smooth on the open ball by uniform Taylor estimates.
Differentiating the fixed point equation gives a linear equation with
inverse bounded by 2 by the geometric series. Indeed subtracting the
two fixed point equations first gives Lipschitz dependence on \(h\),
then division by the increment and Taylor's formula give this derivative.
Repeating gives smooth dependence and convergence of all derivatives
for smoothly convergent maps, since the contraction and bounds are
uniform. This proves the stable assertion. Apply it to the inverse for
the unstable assertion. The tangents follow by differentiation at zero.

On either axis the contracting direction of iteration can be made
exactly linear. For the induced scalar contraction \(d(s)=bs+O(s^2)\),
the limit of \(b^{-j}d^j(s)\) is smooth on a small interval and has
derivative one at zero. Indeed choose \(b<c<\sqrt b\) and
\(\sup|d'|<c\). The derivatives of \(d^j\) through any fixed order,
and its values, are \(O(c^j)\). For derivatives of order at least two
this follows inductively from a recurrence bounded by \(c\) times
the previous bound plus \(O(c^{2j})\), by the chain rule. Successive
differences of the rescaled functions are \(O((c^2/b)^j)\) in each
fixed norm. The limit conjugates \(d\) to multiplication by \(b\).

Take the marked point as origin. Parametrize the unstable branch
positively towards the right and the stable branch positively towards
the left in these linear coordinates. The two vectors in this order
are positively oriented by the slope assumption. Rescale so their
determinant is one. Extend the axes to a chart by adding their
parametrizations in a local lift. For its area density \(\rho\) one has
\(\rho(0,0)=1\). Write \(\rho-1=u A+v B\) by integrating derivatives
along radial segments. The vector field
\[
 Y=\left(\int_0^u v B(w,v)\,dw,\ \int_0^v u A(u,z)\,dz\right)
\]
vanishes on both axes and has divergence \(\rho-1\). The local time
dependent field \(-Y/(1+\tau(\rho-1))\), \(0\le\tau\le1\), fixes both
axes and its time-one map pulls \(\rho\,du\wedge dv\) back to
\(du\wedge dv\). This follows by differentiating the density times
the flow Jacobian. Composing the original chart with this flow gives
area coordinates fixing both axis parametrizations.

In these coordinates
\[
 T(u,v)=\big(a u(1+uv\,\alpha(u,v)),\
             a^{-1}v(1+uv\,\beta(u,v))\big) .                    \tag{1}
\]
Indeed invariance gives the factors \(u,v\), and the remaining factors
after division by \(a,a^{-1}\) equal one on both axes by linearity there
and the determinant condition. Smooth division by \(uv\) follows by
integrating the mixed derivative. The adjacent graph branches coincide
locally with the indicated axes by the characterization using bounded
iterates.

### A long transit

Put \(\varepsilon=a^{-n}\). Starting at
\((u_0,v_0)=(\varepsilon \xi,\eta)\) write
\[
  u_i=a^{i-n}\xi_i,\qquad v_i=a^{-i}\eta_i,\qquad 0\le i\le n .
\]
For \(\xi,\eta\) in a fixed sufficiently small closed square, uniformly
in \(i\) and in each fixed \(C^k\) norm,
\[
  (\xi_i,\eta_i)=(\xi,\eta)+O_k(n\varepsilon).                   \tag{2}
\]
Indeed each scaled update is the identity plus \(\varepsilon\) times
a function bounded in all fixed norms on a slightly larger square,
by (1) and \(u_i v_i=\varepsilon\xi_i\eta_i\). The total drift keeps
points there for large \(n\). First derivative products are bounded
by \((1+C\varepsilon)^n\) and differ from the identity by
\(O(n\varepsilon)\). At order \(k\ge2\) the chain rule gives the same
one-step linear bound times the previous \(k\)-th derivative plus
\(O_k(\varepsilon)\) using the lower-order bounds. This proves (2).

## Return through a gap

Let \(I_0\) be the gap with right endpoint the marked point. In the
cyclic ordering of gaps, \(f\) acts by a shift relatively prime to
\(q\), since it permutes the periodic points in one cycle. Take
\(0\le r<q\) so that \(f^{-r} I_0\) is the gap immediately to its right.
In other words, for a shift by \(p\) places, \(-rp\equiv1\pmod q\).
Thus \(\gcd(q,r)=1\), with \(r=0\) for \(q=1\).
The map \(f^{-r}\) takes the left endpoint of \(I_0\) to the marked
point.

Use area coordinates \(U(t,I)\) on a neighborhood of a finite part of
\(I_0\) so that \(U(t,0)\) parametrizes the gap increasingly and
\[
             U(t+1,I)=T U(t,I).                                \tag{3}
\]
Here \(t\) runs over any fixed bounded interval needed below, say
\([-10,10]\), by taking the transverse interval sufficiently small.
The zero section extends by (3) to all real \(t\).

First choose a local increasing parametrization near
\(t=0\), and prescribe it by \(T\) near 1. Join the two horizontal
parametrizations by an increasing smooth function by interpolating
positive derivatives with the required integral, shrinking the end
intervals first. Extend the chart at 0 transversely
with positive Jacobian and prescribe its translate at 1 by \(T\).
Join these chart germs along the chosen curve by interpolation with
a vertical extension using smooth cutoffs in \(t\). Along the curve the
transverse derivatives are convex combinations with positive determinant
against the fixed tangent. Replacing the transverse variable by the
integral of the density from zero gives area coordinates compatible
at the seam since \(T\) preserves area. Extend by (3). Compactness,
local injectivity and the embedded zero section give an embedded chart
on the required finite rectangle after shrinking its width.

Choose an integer \(N>10\) sufficiently large. In the saddle coordinates
write
\[
  T^N U(t,0)=(0,V(t)),\qquad
  f^{-r}T^{-N}U(s,0)=(W(s),0).
\]
For \(-2\le t,s\le3\), \(V,W\) are small and positive,
\(V'<0<W'\), and \(V(t+1)=a^{-1}V(t)\), \(W(s+1)=a W(s)\)
where both sides are used. We may increase \(N\) before fixing it.
The functions tend uniformly to zero since the compact arcs approach
their endpoints. Their derivatives scale with the same powers once in
the linear axes. The nonvanishing derivatives follow from the graph
parametrizations and invertibility.

Set \(M=(2N+n)q+r\), with \(n\) tending to infinity through even integers.
The initial \(Nq\) iterates enter the saddle chart. There are \(n\)
iterates of \(T\) in that chart, followed by \(Nq+r\) iterates of \(f\)
from the exit. This explains the inverse iterate in the definition of \(W\).
We solve
\[
 f^M U(t,\varepsilon P_n(t,s))=U(s,\varepsilon J_n(t,s)).          \tag{4}
\]
The solutions used here exist on the rectangle just specified, are
smooth, and converge in all fixed smooth norms to
\[
        P_*=-V'(t)W(s),\qquad J_*=V(t)W'(s).                     \tag{5}
\]
Indeed at entry, by area preservation,
\(T^N U(t,\varepsilon P)\) has scaled coordinates
\((\xi,\eta)=(-P/V'(t),V(t))+O(\varepsilon)\).
At exit \(f^{-r}T^{-N}U(s,\varepsilon J)\) has scaled coordinates
\((W(s),J/W'(s))+O(\varepsilon)\), with the second coordinate divided
by \(\varepsilon\). All errors hold smoothly on bounded neighborhoods
of the sought values by Taylor expansion. Matching by (2) gives two
equations whose limiting linear part in \(P,J\) is invertible uniformly
over the rectangle. The implicit function theorem, or contraction after
multiplying by the inverse of that linear part, gives existence,
uniqueness near (5), and the asserted convergence by differentiation.
In particular \(\partial_s P_n>0\). Also, simultaneously translating
\(t,s\) by one leaves \(P_n,J_n\) unchanged where defined, by (3),
commutation of powers, the same periodicity in (5), and local uniqueness.

Thus \((t,P_n(t,s))\mapsto(s,J_n(t,s))\) defines a smooth return
map \(R_n\) on a strip about the diagonal relation with the phase taken
modulo one. We work with its local lifts. It is area preserving by (4)
since both charts scale area by the same factor, and
\(\partial_t J_n=-\partial_s P_n\). Its derivative in the direction
of increasing input momentum has strictly positive horizontal
component. The same facts hold in the limit.

### The action identity

For an increasing smooth bijection \(g:[0,1]\to[0,1]\) with positive
derivative up to the endpoints and \(g(0)=0,\ g(1)=1\), set
\[
 p(t)=P_n(t,g(t)),\qquad j(s)=J_n(g^{-1}(s),s).
\]
Both functions have equal values at their respective endpoints.
We claim
\[
                    \int_0^1 (p-j)\,dt=0.                      \tag{6}
\]
Take \(\theta=y\,dx\), and choose \(S\) with \(f^*\theta-\theta=dS\).
Write \(S_k=\sum_{i=0}^{k-1}S\circ f^i\), so
\[
 S_M\circ T-S_M=S_q\circ f^M-S_q.
\]
On the coordinate rectangle \(U^*\theta=I\,dt+dH\) since the difference
is closed there. By (3),
\(H(t+1,I)-H(t,I)=S_q(U(t,I))+\mathrm{const}\)
on the overlap. Integrate \((f^M)^*\theta-\theta=dS_M\) along
\(z(t)=U(t,\varepsilon p(t))\). The endpoints are related by \(T\)
and the image curve is \(U(s,\varepsilon j(s))\) with \(s=g(t)\).
The two endpoint contributions from \(H\) therefore differ by
\(S_q(f^M z(0))-S_q(z(0))\), exactly the right hand side of the
integrated identity. What remains is
\(\varepsilon\int_0^1(j-p)=0\), proving (6).

## Prescribing the return

Fix \(A>1\) as large as desired and a small number \(\sigma>0\).
We now choose \(g=g_n\) with
\[
  0<g(t)-t<\sigma\quad(0<t<1),\quad
  g'(0)=A,\quad g'(1)=A^{-1},
\]
such that \(k=p-j\) is smooth on the phase circle. The choices will
converge smoothly on the closed interval and have a strictly positive
limiting derivative. In particular \(k\) will be bounded in every fixed
smooth norm as \(n\) increases, for the fixed choices of \(A,\sigma\).

Consider \(R_n\) followed by a vertical translation of momentum by
\[
 \ell_n(s)=P_n(0,0)-J_n(0,0)+c_n s
\]
near zero. The resulting local map fixes \((0,P_n(0,0))\).
The determinant is one. Its trace equals the trace of the unmodified
derivative plus \(c_n\) times the strictly positive upper right entry.
Choose \(c_n\) to obtain trace \(A+A^{-1}\). This prescription converges
smoothly in the sense that the resulting maps converge in each fixed
smooth norm on a common neighborhood, by (5). Both eigendirections are
nonvertical since the upper right entry is positive.

Take the induced horizontal map on the local unstable branch to the
right of 0 as a germ of \(g\) at 0, and the horizontal map on the local
stable branch to the left of 0, translated by one, as a germ at 1.
The saddle construction above gives smoothly converging germs on fixed
small intervals, with the derivatives specified above. Both germs move
points strictly right in the interior. Near each end they give
\(p(s)-j(s)=\ell_n(s)\) in the coordinate centered at that end.
Indeed the branch momentum at \(t\) must be \(P_n(t,g(t))\) by
the defining twist relation, and applying the translated map to the
previous point gives that same momentum at \(s\). We restrict to small
enough neighborhoods that both the predecessor and successor are in
the local branch when using this equality. Periodicity of \(P_n,J_n\)
under simultaneous unit shift handles the left side of the seam.

For an explicit extension let \(d_n\) denote the prescribed germ of
\(g-\mathrm{id}\) at each end. Use end intervals of length
\(2h<1/4\) on which the germs are positive in the interior, smaller
than \(\sigma\), and increasing at the left end and decreasing at the
right end, with their respective strict derivative signs throughout.
Choose \(h\) small enough that the left germ is below \(2Ah\) there
and the right one below \(2h\). On the left interpolate with the
constant \(2Ah\) by a smooth nondecreasing cutoff from \(h\) to \(2h\).
On the right interpolate from the constant \(d_n(1-h)/2\) to the
right germ by a smooth nondecreasing cutoff between \(1-2h\) and
\(1-h\). In both cases the cutoff derivative contributes a nonnegative
term to the derivative of the displacement. Join the two constants by
a fixed smooth step rescaled on \([2h,1-2h]\), flat at the ends.
Its contribution to the displacement derivative has size \(O(Ah)\).
Taking \(h\) smaller if necessary gives positive derivative of \(g\),
uniform also in the limit, and displacement less than \(\sigma\).
This gives the claimed extension. The inverse functions converge in
each fixed norm by differentiation, so the asserted bounds on \(k\)
follow, including at the seam.

### Realizing the translation by the physical map

By (6), \(k\) has a smooth one-periodic primitive \(K\) chosen with
\(K(0)=0\). Take a smooth function \(\chi\) supported compactly in
\((-4,-1)\) with \(\sum_{d\in\mathbb Z}\chi(t-d)=1\), obtained by
dividing a bump positive on an interval of length greater than one
by the sum of its translates. Put
\[
      l(t)=(\chi(t)K(t))',\qquad
      \sum_{d\in\mathbb Z} l(t-d)=k(t).
\]
On a narrower strip in the chart \(U\) implement the translation
\(I\mapsto I+\varepsilon l(t)\) by the time-one flow \(H_n\)
of the Hamiltonian \(-\varepsilon\chi(t)K(t)\) times a smooth cutoff
in \(I\), equal to one near zero and supported in the chart. We use
\(\dot t=\partial_I H,\ \dot I=-\partial_t H\) for a Hamiltonian \(H\).
The cutoff is fixed, and for large \(n\) the translated points in the
narrower strip stay inside its plateau. Extend by the identity.
This diffeomorphism is area preserving, exact and isotopic to the
identity. For exactness, differentiating the pullback of \(y\,dx\)
along a Hamiltonian flow gives the pullback of
\(d(y\dot x-H)\). The time-one map tends to the identity in every
fixed smooth norm, by the bounds on \(k,K\) and differentiation of
the flow equation on the fixed compact support.

Set \(\widehat f=H_n\circ f\). The support of the change to \(f\) is
contained in the inverse image under \(f\) of the support of \(H_n\),
so may be confined to any prescribed neighborhood of \(C\).
For \(z(t)=U(t,\varepsilon p(t))\), \(0\le t\le1\), we have exactly
\[
 \widehat f^M z(t)=z(g(t)),\qquad \widehat f^q z(0)=z(1).          \tag{7}
\]
We justify the itinerary including the cutoff. Choose the support strip
thin enough that its intersection with \(C\) lies in
\(U((-4,-1),0)\). Small neighborhoods of the marked saddle and its
first \(q-1\) forward images avoid this strip. Choose \(N\) above large
enough that (2) keeps the entire central passage and its intermediate
images in those neighborhoods. The first \(Nq\) iterates of the
unperturbed arcs tend to the corresponding iterates of \(U([0,1],0)\).
They avoid the support because the only visits to \(I_0\) occur at
multiples of \(q\), with nonnegative parameter. From the other end use
(4) backwards for \(Nq+r\) steps. The old limiting arcs there are
\(f^{-i}U([0,1],0)\). They avoid the support except possibly at
\(i=dq\) with \(1\le d\le5\). These are finite lists of compact arcs,
so these exclusions hold for the actual unperturbed orbits for large
\(n\). During the last \(5q\) steps, at index \(M-dq\), one has chart
parameter \(s-d\) with \(s=g(t)\), by (3). Starting at \(d=5\) the
momentum is \(\varepsilon j(s)\). Intermediate steps between these
chart visits avoid the support also after earlier translations, by
the same compact separation and the \(O(\varepsilon)\) size of those
translations. The chart updates by (3) keep \(I\) fixed between
translations. Thus all translations stay in the cutoff plateau and
the sum added is \(\varepsilon k(s)\), giving (7). The second identity
uses (3) and the equality \(p(0)=p(1)\).

## Verifying the new periodic data

Write \(z_i(t)=\widehat f^i z(t)\) for \(0\le i<M\).
By (7) their endpoints join according to
\(z_i(1)=z_{i+q\bmod M}(0)\). The permutation is a single cycle
since \(\gcd(M,q)=1\). We show that the resulting closed curve is
an increasing graph traversed once.

For each fixed nonnegative \(i\), the smooth limit of \(z_i\) as
\(n\) increases is the arc \(f^i U(t,0)\). For fixed positive \(j\),
\(z_{M-j}(t)=\widehat f^{-j} z(g(t))\) converges smoothly to
\(f^{-j} U(g_*(t),0)\), where \(g_*\) is the limiting interval map.
Both limits are graphical with strictly positive horizontal derivatives.
Indeed all finite iterates on the open old gaps are diffeomorphisms in
the horizontal coordinate by invariance of smooth graph arcs and
invertibility of the ambient derivative.

For the middle, let \(\Psi\) be the area chart from (1) into the
annulus. For \(0\le b<q\), the horizontal component of \(f^b\Psi\)
has strictly positive \(u\) derivative and strictly negative \(v\)
derivative near zero. This holds at zero since the two oriented axes
map to the respective right and left graph directions, and then
on a common neighborhood. Use this neighborhood when choosing \(N\).
At index \((N+i)q+b\) for \(0\le i<n\), the point is
\(f^b\Psi(u_i,v_i)\) with
\[
  u_i=a^{i-n}\big(W(g(t))+o(1)\big),\qquad
  v_i=a^{-i}\big(V(t)+o(1)\big),                                \tag{8}
\]
where the errors go to zero in \(C^1([0,1])\) uniformly in \(i\).
This follows from (2), the matching equations and the smooth bounds
on \(g\). In particular \(u_i'>0\) and \(v_i'<0\) for large \(n\)
because \(W',g'\) have positive lower bounds and \(V'\) is bounded
strictly below zero. This proves the positive horizontal derivatives
everywhere, using the two fixed finite tails for the remaining indices.

The sum of the increasing horizontal lengths of the arcs is an integer.
It tends to one. Indeed, in (8) the length at index \((N+i)q+b\) is
bounded by \(C(a^{i-n}+a^{-i})\). Thus after removing fixed numbers
of arcs at each end the total remainder is arbitrarily small uniformly
for large \(n\), by geometric summation as the numbers removed tend to
infinity. The limiting lengths from the two tails sum to the lengths of
\[
                  f^j U([0,1],0),\qquad j\in\mathbb Z .
\]
These arcs tile the old graph except for its periodic points, with
disjoint interiors. For \(j\) a multiple of \(q\) this follows from
(3) and convergence of iterates to the gap endpoints, and the other
residue classes tile the other gaps. Thus the total limiting length is
one, proving the assertion. The same estimates give uniform convergence
of the new graph functions to the old one. For fixed tails the arcs
approach the old graph, while in the middle the distance to the old
periodic orbit is bounded by a constant times \(a^{i-n}+a^{-i}\).
Uniform continuity of the old graph function converts this distance
estimate into convergence in the vertical coordinate.

Denote the graph by \(\widehat C\). It is invariant by (7), and the
restriction preserves orientation since it is a circle homeomorphism
of degree one. The endpoints form one orbit of period \(M\), since
the graph traverses once with all arc lengths positive. On each open
arc the \(M\)-th iterate acts by \(g\) in the indicated parametrization.
Hence there are no other periodic points. Differentiating at the two
ends of the respective arcs gives eigenvalues \(A,A^{-1}\) in the
right and left directions. These directions are distinct.

At the particular endpoint of index \((N+n/2)q\), use (8) for the
right tangent at parameter zero and for the preceding arc of index
\((N+n/2-1)q\) at parameter one. After multiplying both tangent
vectors by \(a^{n/2}\), their limiting vectors in the saddle chart are
\[
 \big(W'(0)A,V'(0)\big),\qquad
 \big(a^{-1}W'(1)/A,a V'(1)\big)=\big(W'(0)/A,V'(0)\big).
\]
Both base points tend to the marked point. More explicitly, write the
columns of \(D\Psi(0,0)\) as \((h,hR)\) and \((-k,-kL)\), with
\(h,k>0,\ R>L\). Set \(b=hW'(0)>0,\ c=-kV'(0)>0\).
The limiting right and left slopes in physical coordinates are
\[
       \frac{A b R+c L}{A b+c},\qquad
       \frac{b R+A c L}{b+A c}.
\]
Their errors from \(R,L\) are \(c(R-L)/(A b+c)\) and
\(b(R-L)/(b+A c)\), respectively. Taking \(A\) sufficiently large
first makes both errors arbitrarily small. Thus at this
endpoint the slopes meet the tolerance and are strictly ordered for
all sufficiently large \(n\). The order propagates around the periodic
orbit since area is preserved and horizontal directions on the arcs
remain positively oriented with nonzero horizontal component. This
completes the tangent conditions.

Every limiting tail arc has horizontal length at most \(D(C)\), since
its endpoints are related by \(T\) and it lies inside one old gap.
The geometric bound on the middle lengths therefore gives
\(B(\widehat C)\le D(C)+\delta\) for large \(n\). To get the other
estimate, consider the displacement from \(z_i(t)\) to \(z_i(g(t))\)
in its arc. Choose a finite number of indices at each end, independently
of \(A,\sigma\), so that the remaining central arcs have length less
than \(\delta/2\) for all sufficiently large \(n\). This independence
follows directly from the *values* in (8), since \(W,V\) are fixed and
the coordinate projections have bounded derivatives. Equivalently,
the horizontal lengths there are bounded by twice the maximal distance
of the projected points from the saddle projection in a local lift.
For the selected finite tails the limiting displacement is bounded by
a common constant times \(\sigma\). On the initial tail use
\(|g_*(t)-t|\le\sigma\) and the derivatives of the finitely many
\(x f^i U(\cdot,0)\). On the final tail use
\(|g_*(g_*(t))-g_*(t)|\le\sigma\) and the derivatives of
\(x f^{-j} U(\cdot,0)\). These constants depend only on the old data.
Choose \(\sigma\) small enough and then \(n\) large. This yields
\(D(\widehat C)<\delta\). All choices are compatible with any prescribed
finite-order smallness of the map perturbation and uniform smallness of
the graph perturbation. This proves the replacement lemma.

## Passing to a minimal circle

For initial data use a sufficiently short positive time \(\tau\) of
the Hamiltonian
\[
                 \tfrac12 y^2+\cos(2\pi x).
\]
Its upper separatrix graph \(y=2\sin(\pi x)\) on \([0,1]\) gives
period one. The motion is to the right, the saddle multipliers are
\(\exp(\pm 2\pi\tau)\), and the right and left slopes are \(2\pi,-2\pi\).
The flow exists globally by bounded vertical acceleration. Its
time-\(\tau\) lift has derivative uniformly within \(O(\tau)\) of the
identity, and horizontal derivative in the vertical direction
\(\tau+O(\tau^3)\) uniformly. Indeed for the latter derivative
\(w''=4\pi^2\cos(2\pi x(t))w\), \(w(0)=0,\ w'(0)=1\).
Integrating twice gives the estimate, and the full derivative estimate
follows from the bounded coefficients of the first variation equations.
Choose \(\tau\) so small that the operator norm of the derivative
minus the identity is below \(1/4\) and the twist exceeds \(\tau/2\).
Exactness follows as for the Hamiltonian perturbation.

Apply the replacement lemma infinitely often to get pairs
\((f_j,C_j)\), \(j=0,1,\ldots\), carrying the marked point forward
by the lemma. Take positive tolerances \(\delta_j\to0\) with sum
less than \(1\) for the steps \(j\to j+1\). Then
\[
 B(C_j)\longrightarrow0,\qquad
 \text{marked right slope}-\text{marked left slope}\ \ge 4\pi-2 .
\]
Choose summably small uniform graph changes and summably small
changes in map norms through order \(j+1\) at step \(j\). Use compatible
lifts and keep the graphs and perturbations inside \(|y|<4\).
The total derivative change can be taken less than
\(\min(1/4,\tau/4)\). There is a smooth area-preserving limit with lift
\(F\) and a uniformly limiting invariant graph \(C\). Invariance in both
directions follows from uniform convergence on compact sets and
compactness of the graphs, using a subsequence of preimages for
surjectivity. We have \(\partial_y F_1\ge\tau/4\) and
\(\|DF-\mathrm{Id}\|<1/2\). The straight interpolation of the lift
with the identity consists of diffeomorphisms. Indeed a map
\(\mathrm{Id}+h\) with \(\sup\|Dh\|<1/2\) is bijective by contraction
and has smooth inverse. The interpolation commutes with integer
horizontal translations and descends to the desired isotopy.

The limiting graph is Lipschitz. On it the projected circle dynamics
and its inverse have increasing lifts since the graph is essential
and the map is isotopic to the identity. The first component of \(F\)
has vertical derivative bounded below by \(\tau/4\) and bounded
horizontal derivative. For \(x_2>x_1\) and a decrease of the graph
height, monotonicity of the projected lift bounds the decrease by
\(4\sup|\partial_x F_1|(x_2-x_1)/\tau\). For an increase apply the
same argument to \(F^{-1}\), whose vertical derivative in the first
component is at most \(-\tau/4\) by determinant one, and whose
derivative is bounded.

We now specify two additional open conditions retained under convergence.
Use the metric given by uniform differences of graph functions and of
compatible map lifts on the fixed compact strip, using also uniform
control globally for the maps. For each stage they are the following.

1. At stage \(j\ge1\) choose two short horizontal intervals, one on
   each side of the marked vertex with that vertex as a common endpoint,
   of positive lengths less than \(1/j\), on which the right chord slope
   exceeds the left by more than \(5\). This is possible by the marked slope
   bound. That strict inequality at the chosen three fixed coordinates
   is open.
2. For every starting phase there is a finite forward orbit segment of
   the projected graph dynamics which is \(2 B(C_j)\)-dense in the
   horizontal circle, using strict distances. Indeed the forward
   \(q_j\)-step iterates in a gap approach its right endpoint, and
   the endpoints form a single orbit. The statement holds also for an
   endpoint itself. A common finite length works by compactness of the
   phase circle and openness of strict density for a finite list of
   points. With this length fixed the condition is open by uniform
   continuity of each of the finitely many iterates under uniform
   convergence of the projected circle maps. More explicitly the
   maximum over starting and target phases of the minimum distance
   among those iterates is continuous and strictly below \(2B(C_j)\).

At every stage take a radius \(\rho_j>0\) preserving these conditions.
Require the metric change in step \(k\to k+1\), for every \(1\le j\le k\),
to be less than \(2^{j-k-2}\rho_j\). There are finitely many such
bounds per step, all available by the lemma. The total change after
stage \(j\) is at most \(\rho_j/2\), so both conditions hold in the limit.
The first rules out \(C^1\) by uniform continuity of a continuous
derivative. The second gives dense forward orbits for all starting
phases since \(B(C_j)\to0\). Projection identifies the graph
homeomorphically with the phase circle, proving minimality.

Finally the induced orientation-preserving circle homeomorphism has
irrational rotation number. For an increasing degree-one lift \(h\)
the infima and suprema of \(h^k(x)-x\) differ by at most one, by
monotonicity and periodicity. The former are superadditive and the
latter subadditive, so after division by \(k\) they have the same
limit (divide \(k\) into blocks of a fixed length and a remainder).
If the limit were \(p/q\), the function \(h^q(x)-x-p\) would have
a zero, since a strict constant sign would give a uniform nonzero
drift by compactness. Such a zero gives a periodic orbit, contradicting
minimality. This completes the proof.
