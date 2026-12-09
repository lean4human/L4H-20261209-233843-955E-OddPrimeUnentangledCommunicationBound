# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bakhshinezhad–Mehboudi–Roch i Carceller–Tavakoli Conjecture 1 on odd-prime communication without shared entanglement

## Original statement

    Let $d$ be an odd prime. Alice and Bob receive inputs $x=(x_0,x_1)$ and $y=(y_0,y_1)$ in $\mathbb{F}_d^2$ and each send one $d$-dimensional quantum message to Charlie. Charlie receives $z\in\{0,\ldots,d\}$ and outputs $c\in\mathbb{F}_d$. The three inputs are independent and uniform. A run succeeds when $c=w_z(x,y)$, where
    $$
    w_z(x,y)=
    \begin{cases}
    x_1+y_1-2z(x_0-y_0), & 0\le z<d,\\
    x_0-y_0, & z=d.
    \end{cases}
    $$
    The winning values are computed in $\mathbb{F}_d$. The average success probability is
    $$
    R_d=\frac{1}{d^4(d+1)}
    \sum_{x,y\in\mathbb{F}_d^2}\sum_{z=0}^{d}
    p\bigl(c=w_z(x,y)\mid x,y,z\bigr).
    $$
    Does every strategy without shared entanglement satisfy $R_d\le 2/(d+1)$, with equality attained by some such strategy in every odd prime dimension?

## Source or original work

    Scalable entanglement certification via quantum communication, arXiv:2401.00796v2 (12 April 2024), §VI, Conjecture 1.

## Definitions and assumptions

    For a fixed strategy, Alice and Bob send density matrices $\alpha_x,\beta_y\in\mathbb{C}^{d\times d}$ of trace one. For each $z$, Charlie uses an arbitrary joint POVM $(M_{c\mid z})_{c\in\mathbb{F}_d}$ on $\mathbb{C}^d\otimes\mathbb{C}^d$, so the effects are positive semidefinite and sum to $I_{d^2}$. The conditional probabilities are
    $$
    p(c\mid x,y,z)=\operatorname{tr}\!\bigl[(\alpha_x\otimes\beta_y)M_{c\mid z}\bigr].
    $$
    Shared classical randomness is allowed. A common index independent of the inputs selects a fixed strategy according to a finite probability distribution, and the resulting score is the weighted mean of the fixed-strategy scores.
