# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1 on positive reciprocal q-gamma Turánian coefficients

## Original statement

    For $0<q<1$, let $(a;q)_\infty=\prod_{j=0}^{\infty}(1-aq^j)$ and define the reciprocal $q$-gamma function by
    $$
    R_q(t)=\frac{(q^t;q)_\infty}{(q;q)_\infty(1-q)^{1-t}}.
    $$
    This gives $R_q(t)=0$ at $t=0,-1,-2,\ldots$. For a doubly positive sequence $g=(g_n)_{n\ge0}$, put
    $$
    g(t;x)=\sum_{n=0}^{\infty}g_nR_q(t+n)x^n.
    $$
    The generalized Turánian of this series is
    $$
    \Delta_g(\alpha,\beta;x)=g(\mu+\alpha;x)g(\mu+\beta;x)-g(\mu;x)g(\mu+\alpha+\beta;x).
    $$
    Its coefficient of degree $m$ is
    $$
    \delta_m=\sum_{k=0}^{m} g_k g_{m-k}\bigl(
    R_q(\mu+\alpha+k)R_q(\mu+\beta+m-k)
    -R_q(\mu+k)R_q(\mu+\alpha+\beta+m-k)
    \bigr).
    $$
    For every permitted $q$, sequence $g$, and real parameters $\mu,\alpha,\beta$, does $\delta_m>0$ hold for every integer $m\ge0$?

## Source or original work

    S. I. Kalmykov and D. B. Karp, Inequalities for series in q-shifted factorials and q-gamma functions, arXiv:1702.03788v1, 13 February 2017. §3, p. 12, Conjecture 1 and its preceding paragraph. The last sentence of Theorem 3 on p. 11 states the coefficient conclusion being extended. J. Math. Anal. Appl. 460 (2018), 332–351, DOI 10.1016/j.jmaa.2017.11.041. The reciprocal product and the doubly positive sequence condition are on pp. 4 and 3, respectively. The paragraph preceding the conjecture identifies α ∈ N and α ≤ β + 1 as the proof restrictions. Theorem 3 gives a separate pointwise assertion on 0 < x < Rg. The final sentence of Conjecture 1 concerns log-concavity in the parameter.

## Definitions and assumptions

    The base $q$ is real with $0<q<1$. A doubly positive real sequence is nonnegative and nonzero, satisfies $g_k^2\ge g_{k-1}g_{k+1}$ for each integer $k\ge1$, and has no internal zeros, meaning $g_j>0$ whenever $i<j<k$ and both $g_i$ and $g_k$ are positive.
    
    The shifts satisfy $\alpha>0$, $\beta>0$ and $\mu\ge\max(-\beta,-1)$.
