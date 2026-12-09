# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum identifying Cayley-table fillings at prime-square orders

## Original statement

    Let $a(n)$ be the minimum number of specified cells in an identifying partial Cayley table for groups of order $n$. For every prime $p$ and nonnegative integer $k$ satisfying
    
    $$
    2^k < p,\qquad \binom{3k}{2} < p^2,
    $$
    
    does $k+1\le a(p^2)$ hold? What are the exact values of $a(49)$, $a(121)$, and $a(289)$?

## Source or original work

    Andrey M. Chernev and Nikolay A. Chernev, On the Smallest Cayley Table Fill That Uniquely Determines a Group, arXiv:2611.25532v1 (19 November 2026). DOI 10.48550/arXiv.2611.25532. §6, final paragraph, first research direction, “computation of the minimal filling for higher orders” (printed and PDF p. 7). The two hypotheses and the three orders specify the prime-square follow-up recorded by TrureTuring. Table 1 in §5 on the same page gives values through order 23. See §2, Definitions 2–3 (p. 2), and §4, steps 1 and 3–4 (p. 6), for the Cayley-table and relabeling conventions.

## Definitions and assumptions

    Let $L=\{0,1,\ldots,n-1\}$. A filling assigns at most one entry $z\in L$ to each ordered pair $(x,y)\in L\times L$. Each specified pair counts as one cell. A group $G$ realizes the filling if there is a bijection $e\colon L\to G$ such that $e(x)e(y)=e(z)$ for every specified entry $z$ at $(x,y)$. The same bijection labels rows, columns and entries within a realization. Each group may use its own bijection, and the identity can carry any label. A filling is identifying if at least one group realizes it and any two groups realizing it are isomorphic.
