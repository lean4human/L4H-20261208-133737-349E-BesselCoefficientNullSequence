# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Acosta Babb’s Conjecture 2 on order-zero Bessel–Fourier coefficients

## Original statement

    Let $(a_m)_{m\geq1}$ be a sequence of nonnegative real numbers with $a_m\to0$. Does there exist a real-valued $f\in L^1([0,1],x\,dx)$ whose order-zero Bessel–Fourier coefficients satisfy both
    
    $$
    a_m\leq\frac{f_m}{\sqrt{j_m}}\quad(m=1,2,\ldots),\qquad \lim_{m\to\infty}\frac{f_m}{\sqrt{j_m}}=0.
    $$

## Source or original work

    Ryan L. Acosta Babb, A partial converse to the Riemann–Lebesgue lemma for Bessel–Fourier series of order zero, arXiv:2410.17681v1 (23 October 2024). §6, p. 19, Conjecture 2.

## Definitions and assumptions

    The sequence is indexed by the positive integers. Let $J_0$ and $J_1$ be the Bessel functions of the first kind of orders $0$ and $1$, and let $j_m$ be the $m$-th positive zero of $J_0$ in increasing order. The coefficient convention is
    
    $$
    f_m=\frac{2}{J_1(j_m)^2}\int_0^1 f(x)J_0(j_m x)\,x\,dx.
    $$
