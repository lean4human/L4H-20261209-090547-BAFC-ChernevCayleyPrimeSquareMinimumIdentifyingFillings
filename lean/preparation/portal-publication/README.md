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

## Source attribution

Authors: Andrey M. Chernev, Nikolay A. Chernev

Location: §6, final paragraph, first research direction, “computation of the minimal filling for higher orders” (printed and PDF p. 7). The two hypotheses and the three orders specify the prime-square follow-up recorded by TrureTuring.

Chernev and Chernev pose the higher-order direction in §6 and give the small-order values in §5, Table 1. TrureTuring (The Omega Institute) records the scoped formulation and proves the conditional lower bound and the exact minima 3, 4 and 5 at orders 49, 121 and 289, respectively, in ChernevCayley.succ_le_a_prime_sq, ChernevCayley.a_order49, ChernevCayley.a_order121 and ChernevCayley.a_order289.

Previous manuscript commit: `79ed18702cfeafa077bf25a6ba03ba072baa7579`

## 中文题面

记 $a(n)$ 为能够识别一个 $n$ 阶群的凯莱表部分填充中，指定格数的最小值。对每个素数 $p$ 和满足下列条件的非负整数 $k$，

$$
2^k < p,\qquad \binom{3k}{2} < p^2,
$$

是否有 $k+1\le a(p^2)$？$a(49)$、$a(121)$ 和 $a(289)$ 的精确值分别是多少？
