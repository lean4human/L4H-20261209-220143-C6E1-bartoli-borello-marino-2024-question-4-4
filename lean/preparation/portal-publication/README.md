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

## Source attribution

Authors: Daniele Bartoli, Martino Borello, Giuseppe Marino

Location: arXiv:2306.17081v2, §4, Question 4.4, p. 13. See Definitions 1.1–1.4, pp. 3–4, Theorem 2.1, pp. 6–7, and Remark 2.2, p. 7.

Daniele Bartoli, Martino Borello, and Giuseppe Marino pose Question 4.4 in the cited preprint. TrureTuring's fixed Lean declaration credits Nyx GPT Pro with the difference-polynomial construction and proof. It supplies an example in extension degree five for every odd base order, with saturation rank two and ambient dimension four.

Previous manuscript commit: `15f90a1ce71c6c6064772e35d26e1e9355041271`

## 中文题面

问题 4.4 问能否选取一组参数，在 $V(\rho t,q^m)$ 中找到一个具有最小 $\mathbb{F}_q$-维数的秩 $\rho$ 饱和系统，使其射影线性集与定理 2.1 和注 2.2 所构造的射影线性集均不等价。

取参数 $\rho=t=2$、$m=5$。证明对每个奇素数幂 $q$，都存在一个 $7$ 维 $F$-子空间 $U\le E^4$，满足以下条件。

- $E^4$ 的每个向量都在 $U$ 中至多两个向量的 $E$-线性张成空间内，并且存在一个向量不在 $U$ 中任何单个向量的 $E$-线性张成空间内。
- $E^4$ 中具有上述两向量覆盖性质的每个 $F$-子空间，其 $F$-维数都至少为 $7$。
- 对每个 $s\in\{1,2,3,4\}$，都不存在将 $L_U$ 映到 $L_{M_s}$ 的可逆半线性变换。
