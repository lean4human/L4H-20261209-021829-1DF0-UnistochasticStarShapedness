# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Star-shapedness of unistochastic matrices about the flat matrix

## Original statement

    Let $d>3$ be an integer and let $W_d$ be the $d\times d$ matrix with every entry equal to $1/d$. Write $\mathcal U_d$ for the real bistochastic matrices $B$ of order $d$ for which there exists a complex unitary $U$ with $B_{jk}=|U_{jk}|^2$ for every $j,k$.
    
    Is $\mathcal U_d$ star-shaped about $W_d$ in every such dimension? Equivalently, for every $B\in \mathcal U_d$ and every real $\lambda\in[0,1]$, does
    $$
    B'(\lambda)=(1-\lambda)B+\lambda W_d\in \mathcal U_d
    $$
    hold?

## Source or original work

    Grzegorz Rajchel-Mieldzioć, Kamil Korzekwa, Zbigniew Puchała, Karol Życzkowski, Algebraic and geometric structures inside the Birkhoff polytope, arXiv:2101.11288v1 (2021). Journal version DOI 10.1063/5.0046581. § V, p. 13, paragraph beginning “Our investigations brought us one step closer”. Interpolation follows Eq. (39), p. 7.

## Definitions and assumptions

    The target ranges over all natural dimensions $d$ with $3<d$ and every real $\lambda\in[0,1]$, including both endpoints. The Lean index type is $\mathrm{Fin}\,d$. Entrywise squared moduli of a square complex unitary automatically satisfy the nonnegativity and unit row and column sums in Definition 1.
