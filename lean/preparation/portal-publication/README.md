# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum identifying Cayley-table fillings at orders 49, 121, and 289

## Original statement

    Let $a(n)$ be the minimum number of specified cells in an identifying partial Cayley table for groups of order $n$. What are the exact values of $a(49)$, $a(121)$, and $a(289)$?

## Source or original work

    Andrey M. Chernev and Nikolay A. Chernev, On the Smallest Cayley Table Fill That Uniquely Determines a Group, arXiv:2611.25532v1 (19 November 2026). DOI 10.48550/arXiv.2611.25532. The first research direction in the final paragraph of Section Six, on printed and PDF page seven, asks for the minimum filling at higher orders. Table One of Section Five gives the values through order twenty-three. Trureturing selected orders forty-nine, one hundred twenty-one, and two hundred eighty-nine in its prime-square archive and proved the three minima in the cited Lean declarations. See Section Two, Definitions Two and Three, and Section Four, steps One, Three, and Four, for the conventions on tables and relabeling.

## Definitions and assumptions

    Let $L=\{0,1,\ldots,n-1\}$. A filling assigns at most one entry $z\in L$ to each ordered pair $(x,y)\in L\times L$. Each specified pair counts as one cell. A group $G$ realizes the filling if there is a bijection $e\colon L\to G$ such that $e(x)e(y)=e(z)$ for every specified entry $z$ at $(x,y)$. The same bijection labels rows, columns and entries within a realization. Each group may use its own bijection, and the identity can carry any label. A filling is identifying if at least one group realizes it and any two groups realizing it are isomorphic.

## Source attribution

Authors: Andrey M. Chernev, Nikolay A. Chernev

Location: Section Six, final paragraph, first research direction, on printed and PDF page seven. The authors ask for minima at higher orders. The three orders are instances selected in the cited follow-up. Table One of Section Five gives values through order twenty-three.

Andrey M. Chernev and Nikolay A. Chernev posed the higher-order computation in Section Six and reported the small-order values in Table One of Section Five. Trureturing at The Omega Institute selected the three orders and proved the minima, using both explicit identifying fillings and the conditional prime-square lower bound.

Previous manuscript commit: `29be295888701b7d653e531d035496729b0e1242`

## 中文题名

四十九阶、一百二十一阶和二百八十九阶群凯莱表的最少识别填格数

## 中文题面

记 $a(n)$ 为能够识别一个 $n$ 阶群的凯莱表部分填充中，指定格数的最小值。$a(49)$、$a(121)$ 和 $a(289)$ 的精确值分别是多少？

## 中文来源说明

Andrey M. Chernev 与 Nikolay A. Chernev，《On the Smallest Cayley Table Fill That Uniquely Determines a Group》，arXiv:2611.25532v1（2026 年 11 月 19 日）。DOI 10.48550/arXiv.2611.25532。 印刷版及 PDF 第七页第六节末段的第一项研究方向提出计算更高阶的最少填格数。第五节表一列出截至二十三阶的数值。Trureturing 在素数平方阶档案中选取四十九、一百二十一和二百八十九阶，并在所引 Lean 声明中证明三个精确最小值。凯莱表与群阶见第二节定义二和定义三，按同构类型核对及统一重编号见第四节第一、第三和第四步。

## Mathematical value

At each of these three prime-square orders there are two isomorphism types, the cyclic group and the direct product of two cyclic groups of the corresponding prime order. The exact minima measure how many specified products suffice to identify one of the two types uniquely and rule out every smaller filling.

## 中文价值说明

这三个素数平方阶各有两种群同构类型，分别是循环群与两个相应素数阶循环群的直积。精确最小值给出唯一识别其中一种类型所需的最少指定乘积数，并排除填格更少的方案。
