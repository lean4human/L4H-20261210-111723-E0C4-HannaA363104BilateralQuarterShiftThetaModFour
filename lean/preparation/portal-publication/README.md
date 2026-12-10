# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo-4 theta conjecture for OEIS A363104

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb Z[[x]]$ be the generating series of OEIS A363104, specified by
    $$
    4=\sum_{j\in\mathbb Z}(-1)^j x^j\bigl(4A(x)+x^{j-1}\bigr)^{j+1},
    $$
    with the coefficientwise interpretation given below. Set $\theta_3(x)=\sum_{k\in\mathbb Z}x^{k^2}=1+2\sum_{k\ge 1}x^{k^2}$.
    
    Hanna conjectured that $A(x)\equiv\theta_3(x)\pmod 4$ coefficientwise. In terms of the integer coefficients, for every $n\ge 0$,
    $$
    \begin{aligned}
    a(n)&\equiv 2\pmod 4 &&\Longleftrightarrow n\text{ is a nonzero square},\\
    a(n)&\equiv 0\pmod 4 &&\Longleftrightarrow n\text{ is not a square}.
    \end{aligned}
    $$

## Source or original work

    Paul D. Hanna, OEIS A363104 (entry dated May 21, 2023). The conjecture is in COMMENTS. The series is specified by NAME and FORMULA (1), with its indexing and normalization in OFFSET and EXAMPLE.

## Definitions and assumptions

    The series has $a(0)=1$. In the bilateral expression the Laurent monomials $x^{-1}$ and $-x^{-1}$ from $j=0$ and $j=-1$ cancel. After cancellation, use the following formal power series terms.
    $$
    B_j(A)=
    \begin{cases}
    4A(x) & j=0,\\
    0 & j=-1,\\
    (-1)^j x^j\bigl(4A(x)+x^{j-1}\bigr)^{j+1} & j\ge 1,\\
    \dfrac{(-1)^j x^{j^2+j-1}}{\bigl(1+4A(x)x^{1-j}\bigr)^{-j-1}} & j\le -2 .
    \end{cases}
    $$
    The last denominator has constant term $1$, so its inverse is taken in $\mathbb Z[[x]]$. For each degree $N\ge 0$ the defining equation requires $[x^N]4=[x^N]\sum_{j=-N-2}^{N} B_j(A)$, since terms outside this window have zero coefficient in that degree. The index $0$ is a square, and its coefficient is $1$ modulo $4$.
