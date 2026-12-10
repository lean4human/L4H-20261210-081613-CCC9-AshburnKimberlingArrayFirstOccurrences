# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ashburn’s Conjecture 15 on first occurrences in Kimberling’s array

## Original statement

    Let $\varphi=(1+\sqrt{5})/2$. For each positive integer $i$, let
    $$
    R_i=\{\lfloor k\varphi^i\rfloor : k=1,2,3,\dots\}
    $$
    be row $i$ of Kimberling’s array. For each positive integer $N$, let $a(N)$ be the number of rows $R_i$ that contain $N$. Let $(L_n)_{n\ge 0}$ be the Lucas sequence, with $L_0=2$, $L_1=1$ and $L_{n+2}=L_{n+1}+L_n$ for $n\ge 0$.
    
    Prove that for every integer $v\ge 2$, the least positive integer $N$ with $a(N)=v$ is $L_{4v-5}$. Equivalently, $a(L_{4v-5})=v$, and $a(N)\ne v$ for every integer $1\le N<L_{4v-5}$.

## Source or original work

    Alex Ashburn, On three conjectures of Kimberling concerning the array ⌊kφⁿ⌋, arXiv:2610.05776v1 (5 October 2026). §5, Conjecture 15, printed and PDF p. 7. See §1, p. 1, for the definitions and §4, Proposition 10, p. 4, for attainment.

## Definitions and assumptions

    The row index $i$, multiplier $k$ and array entry $N$ are positive integers. The integer $v$ is at least $2$. In Lean, the count uses rows $1\le i\le N$, since every row containing $N$ satisfies this bound.
