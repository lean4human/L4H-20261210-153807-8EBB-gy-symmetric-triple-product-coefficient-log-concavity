# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gy’s question on coefficient log-concavity of symmetric polynomial triple-product differences

## Original statement

    Let $x=(x_k)$ be as in the assumptions, and write $X_m=(x_1,\ldots,x_m)$. Let $e_d$ and $h_d$ denote the elementary and complete homogeneous symmetric polynomials of degree $d$, respectively, with $e_0=h_0=1$. For $1\le j\le p\le n$, define
    
    $$
    \begin{aligned}
    E_x^{n,p,j}(q)
    &=e_{n-p}(X_n)e_{p-j}(X_p)e_{n-j}(X_{n-1})\\
    &\quad-e_{n-p}(X_{n-1})e_{p-j}(X_{p-1})e_{n-j}(X_n),\\
    H_x^{n,p,j}(q)
    &=h_{n-p}(X_p)h_{p-j}(X_j)h_{n-j}(X_{j+1})\\
    &\quad-h_{n-p}(X_{p+1})h_{p-j}(X_{j+1})h_{n-j}(X_j).
    \end{aligned}
    $$
    
    A polynomial $f(q)=\sum_{k=0}^{D}a_k q^k$ has a log-concave coefficient sequence if $a_k^2\ge a_{k-1}a_{k+1}$ at every interior index $1\le k<D$, where $D$ is its degree (with the condition vacuous for zero and constant polynomials).
    
    Gy asks whether for every such $x$ and every such choice of $n,p,j$, the coefficient sequences of both $E_x^{n,p,j}(q)$ and $H_x^{n,p,j}(q)$ are log-concave.

## Source or original work

    René Gy, “On Certain Products of Three Stirling Numbers,” Integers 26 (2026), A108, published 24 August 2026, DOI 10.5281/zenodo.22082106. §5, printed p. 16 (PDF p. 16), the unnumbered question beginning “More generally, one may ask whether it holds that if”; the order and the definitions of the two differences are in Conjecture 5.1 on p. 15.

## Definitions and assumptions

    For $f,g\in\mathbb R[q]$, write $f\le_q g$ if every coefficient of $g-f$ is nonnegative. Let $x=(x_k)$ be strongly $q$-log-concave, meaning $x_{i+1}x_r\ge_q x_i x_{r+1}$ for all integers $0\le i\le r$. The paper labels the input sequence by $k\ge1$ and gives the strong inequality with the predecessor index allowed to be zero. Accordingly, the formal target uses $x:\mathbb N\to\mathbb R[q]$, including $x_0$ for this boundary inequality, and starts each symmetric-polynomial prefix at $x_1$. The integers satisfy $1\le j\le p\le n$.
