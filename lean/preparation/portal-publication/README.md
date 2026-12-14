# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Linear-weight PMMS barriers with large padding

## Original statement

    Fix a positive integer upper bound $B$ on the ratio of goods to agents. Do there exist positive integers $C,M_0,T$ and a rational $q$ with $0<q<1$ such that, for every $n\ge 3$ and $r\ge 0$ with $m=n+6+r$, $m\le Bn$, $m\ge M_0$ and $r\ge T\sqrt m$, there is a single additive valuation profile $w$ on $n$ agents and $m$ goods with all of the following properties?
    
    - Every entry $w_{ig}$ is a positive integer at most $Cm$.
    - Each agent strictly ranks all goods by singleton value. Any two agents induce different orders, so some pair of goods is ranked in opposite order by those agents.
    - The matrix $w$ has row rank $n$ over $\mathbb R$.
    - Its optimal pairwise maximin share (PMMS) score satisfies $\rho(w)\le q$.
    
    The constants $C,q,M_0,T$ may depend on $B$ and are shared by all admissible triples $(n,m,r)$. The profile may depend on the triple.
    
    > Fourth, decide whether distinct full-rank strict rankings admit a uniform barrier below one with $O(m)$ weights when $m/n$ is bounded and $r=\omega(\sqrt m)$

## Source or original work

    Haoyu Wu, Zhe Hou and Jin Song Dong, Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share, arXiv:2612.14349v1, §6, fourth question, first branch, PDF pages 7–8.

## Definitions and assumptions

    In Theorem 5 of the source, $n$ counts agents and $m$ counts all goods. The surplus-six profile has $n+6$ goods, and $r=m-n-6$ counts the additional padding goods. The size conditions express a uniform eventual bound in the joint regime $m\to\infty$, $m/n\le B$, and $r/\sqrt m\to\infty$. An integer $C$ and a rational $q$ suffice since increasing either bound preserves the witness while $q$ can still be chosen below one.
    
    Each complete allocation $A$ assigns every good to exactly one agent and allows empty bundles. For a bundle $S$, let $v_i(S)=\sum_{g\in S} w_{ig}$. Then $\mu_i^2(S)=\max_{U\subseteq S}\min\{v_i(U),v_i(S\setminus U)\}$. The score of $A$ is the minimum of $1$ and the ratios $v_i(A_i)/\mu_i^2(A_i\cup A_j)$ over ordered pairs $i\ne j$ with positive benchmark. The optimal score $\rho(w)$ is the maximum of this score over complete allocations. For $q<1$, the required bound says every complete allocation has an ordered pair with a positive benchmark and $v_i(A_i)\le q\,\mu_i^2(A_i\cup A_j)$.
