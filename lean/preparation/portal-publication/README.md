# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gulati–Nechita–Park’s lifting question for PPT bosonic extension witnesses

## Original statement

    For every local dimension $n\ge 1$, every level $r\ge 2$, and every $M\in K_n^{(r-1)}$, does there exist a real symmetric entrywise nonnegative matrix $N$ with $\operatorname{diag}(N)=\operatorname{diag}(M)$ such that
    $$
    X_{N,M-\mathring N}^{\mathrm{LDUI}},
    \quad X_{N,M-\mathring N}^{\mathrm{CLDUI}}
    \ \in\ \bigl(\mathrm{PPTBExt}_n^{(r)}\bigr)^\circ?
    $$
    Moreover, under the same quantifiers, can $N$ be chosen with $\mathring N=\max(M)\mathring J$, where $\max(M)$ is the largest entry of $M$? The Lean target records the simultaneous affirmative claims for the existence question and the specified choice.

## Source or original work

    Aabhas Gulati, Ion Nechita, and Sang-Jun Park, Positive maps and extendibility hierarchies from copositive matrices, arXiv version four, November 2025, Section Eight, Question 8.7, page 42.

## Definitions and assumptions

    Let $n\ge 1$ and $r\ge 2$ be integers, and write $[n]=\{0,\ldots,n-1\}$. The Parrilo cone $K_n^{(r-1)}$ consists of real symmetric matrices $M$ for which the real polynomial
    $$
    \left(\sum_{i\in[n]} x_i^2\right)^{r-1}
    \sum_{i,j\in[n]} M_{ij}x_i^2x_j^2
    $$
    is a finite sum of polynomial squares.
    
    Write $\mathring A=A-\operatorname{diag}(A)$ and let $J$ be the all-ones matrix. The diagonal convention for a matrix pair $(N,B)$ is $\operatorname{diag}(N)=\operatorname{diag}(B)$. Here $B=M-\mathring N$, so this is $\operatorname{diag}(N)=\operatorname{diag}(M)$. The two operators from the pair are
    $$
    X_{N,B}^{\mathrm{LDUI}}
      =\sum_{i,j}N_{ij}|ij\rangle\langle ij|
        +\sum_{i\ne j}B_{ij}|ij\rangle\langle ji|,
    \qquad
    X_{N,B}^{\mathrm{CLDUI}}
      =\sum_{i,j}N_{ij}|ij\rangle\langle ij|
        +\sum_{i\ne j}B_{ij}|ii\rangle\langle jj|.
    $$
    
    In the question, the printed abbreviation $\mathrm{PPTExt}$ is read as the star cone $\mathrm{PPTBExt}$ defined in Definition 8.1. A bipartite positive semidefinite operator $\rho$ belongs to $\mathrm{PPTBExt}_n^{(r)}$ if there is a positive semidefinite operator $E$ supported on $\mathbb C^n\otimes\operatorname{Sym}^{r}(\mathbb C^n)$ within the full tensor product on sites $0,\ldots,r$. For each $a=1,\ldots,r$, the marginal obtained by tracing out all but sites $0,a$, in that order, must be $\rho$. The partial transpose of $E$ on every nonempty proper subset of the sites, in the computational basis, must be positive semidefinite. This is a cone with no trace normalization. Its dual consists of Hermitian $W$ such that $\operatorname{Tr}(W\rho)\ge 0$ for every $\rho$ in the cone. Transposing the second factor interchanges the two displayed operators. Transposing all leaves of an extension shows that the star cone is invariant under transposing the second factor of its marginals. The projector onto the symmetric leaf subspace is real, so the support is preserved. Positivity after every partial transpose is preserved because the cuts are composed by symmetric difference, with the empty and full transposes positive as well. Tracing out the other leaves then gives the required marginal. Hence the dual cone is invariant too.

## Source attribution

Authors: Aabhas Gulati, Ion Nechita, Sang-Jun Park

Location: Section Eight, subsection on the DPS hierarchy, Question 8.7 on page 42 of the fourth arXiv version, including the follow-up sentence in the numbered question.

Gulati, Nechita, and Park posed these two questions. The polynomial hierarchy is due to Pablo A. Parrilo, and the star extension hierarchy builds on Andrew C. Doherty, Pablo A. Parrilo, and Federico M. Spedalieri. The source treats level one in Theorem 5.6.

Previous manuscript commit: `fe240b936064f7a5597f4a0f613864049e1e0ccc`

## 中文题面

对每个局部维数 $n\ge 1$、每个层数 $r\ge 2$ 和每个 $M\in K_n^{(r-1)}$，是否存在实对称、逐项非负的矩阵 $N$，满足 $\operatorname{diag}(N)=\operatorname{diag}(M)$，使得
$$
X_{N,M-\mathring N}^{\mathrm{LDUI}},
\quad X_{N,M-\mathring N}^{\mathrm{CLDUI}}
\ \in\ \bigl(\mathrm{PPTBExt}_n^{(r)}\bigr)^\circ?
$$
进一步，在同一量词范围内，是否可以选取满足 $\mathring N=\max(M)\mathring J$ 的 $N$？这里 $\max(M)$ 是 $M$ 所有元素的最大值。Lean 目标同时表述存在性问题和指定选法问题的肯定命题。
