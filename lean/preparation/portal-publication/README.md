# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bartoli–Borello–Marino Question 4.4 on rank-two saturating systems in degree five for odd q

## Original statement

    Question 4.4 asks whether, for some parameters, there is a rank-$\rho$ saturating system in $V(\rho t,q^m)$ of minimum $\mathbb{F}_q$-dimension whose projective linear set is inequivalent to those of Theorem 2.1 and Remark 2.2.
    
    For the parameter family $\rho=t=2$ and $m=5$, show that for every odd prime power $q$ there exists an $F$-subspace $U\le E^4$ of dimension $7$ with the following properties.
    
    - Every vector of $E^4$ lies in the $E$-span of at most two vectors from $U$, and some vector lies in no $E$-span of a single vector from $U$.
    - Every $F$-subspace of $E^4$ with the two-vector covering property has $F$-dimension at least $7$.
    - For every $s\in\{1,2,3,4\}$, no invertible semilinear transformation of $E^4$ carries $L_U$ onto $L_{M_s}$.

## Source or original work

    Daniele Bartoli, Martino Borello, and Giuseppe Marino, Saturating linear sets of minimal rank, arXiv:2306.17081v2 (21 September 2023).

## Definitions and assumptions

    Let $q$ be an odd prime power, $F=\mathbb{F}_q$ and $E=\mathbb{F}_{q^5}$. For an $F$-subspace $W\le E^4$, let $L_W=\{[w]:w\in W\setminus\{0\}\}$ in $\mathrm{PG}(3,q^5)$, where $[w]$ denotes the $E$-line spanned by $w$. The comparison subspaces are
    
    $$M_s=\{(x,x^{q^s},a,b):x\in E,\ a,b\in F\},\qquad s\in\{1,2,3,4\}.$$
    
    Theorem 2.1 uses $s=1$. Remark 2.2 allows $\gcd(s,5)=1$, which gives these same four powers since the $q$-Frobenius on $E$ has period $5$. The semilinear maps may use any field automorphism of $E$.
