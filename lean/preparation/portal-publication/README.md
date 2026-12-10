# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Discriminant contact in the Kaup–Boussinesq reduction

## Original statement

    What happens when a solution reaches $\Delta=0$? Determine how the phase trajectory continues locally and which side of $\Delta=0$ its projection occupies on either side of the contact time. Include every finite contact in the original cotangent coordinates and every finite one-sided endpoint $T$ at which a solution in $\Delta\ge 0$ has base limit $(w_*,w_*^2/4)$. Determine whether such an endpoint admits a finite and unique local continuation for the same Hamiltonian system on the same two integral levels. No phase limit is assumed at a one-sided endpoint.
    
    The proposed classification uses the data $r=-w(T)/2$, $a=p_w(T)+w(T)p_z(T)/2$ and $b=p_z(T)$. Show that each wall phase point gives a local solution, unique as a germ, and that every endpoint above admits such a continuation with both levels preserved. Show that $\Delta(s)/(s-T)^k\to L\ne 0$ as $s\to T$ through $s\ne T$, with the following mutually exclusive and exhaustive cases.
    $$
    (k,L)=
    \begin{cases}
    (1,-4a) & a\ne 0,\\
    (2,-c''(r)) & a=0,\ c''(r)\ne 0,\\
    (3,b\,c'''(r)/6) & a=0,\ c''(r)=0,\ b\ne 0,\\
    (4,(c'''(r))^2/144) & a=0,\ c''(r)=0,\ b=0.
    \end{cases}
    $$
    Odd orders cross the curve. At order two both sides have the sign of $-c''(r)$. At order four both sides lie in the real-eigenvalue region. Every contact is isolated.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv:2611.39065v1, 2026. Section 4.4, PDF page 33, Problem 21, second sentence. Definitions in Sections 4.1 and 4.2, PDF pages 27–29.

## Definitions and assumptions

    Use the case $N=n=2$, $d=0$, $m(\lambda)=1$ of Section 4.4. Let $c\in\mathbb R[\lambda]$ be any monic polynomial of degree six with six distinct real roots. In canonical coordinates $(w,z,p_w,p_z)$ on $T^*\mathbb R^2$, put
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad c(M)=g_1 M+g_2 I,\qquad \Delta=w^2-4z.
    $$
    The potentials $g_1,g_2$ are the coefficients of the remainder of $c(\lambda)$ on division by $\lambda^2+w\lambda+z$. The Hamiltonian and its commuting first integral are
    $$
    h=p_w p_z+\tfrac12 w p_z^2+g_1,\qquad
    f=\tfrac12\bigl(-p_w^2-2wp_wp_z+(z-w^2)p_z^2\bigr)-g_2.
    $$
    The initial real-eigenvalue region is $\Delta\ge 0$. Its interior has ordered separation coordinates $\lambda_{1,2}=(-w\pm\sqrt{\Delta})/2$. Use the Hamiltonian time of $h$ as in Section 4.2.
