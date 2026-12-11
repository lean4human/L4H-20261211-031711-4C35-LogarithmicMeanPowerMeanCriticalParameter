# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Critical power-mean parameter for the logarithmic mean

## Original statement

    For positive real numbers \(a,b\), let \(L\) be the logarithmic mean and \(B_p\) the power mean, also called the binomial mean.
    $$
    L(a,b)=
    \begin{cases}
    \dfrac{a-b}{\log a-\log b},&a\ne b,\\
    a,&a=b,
    \end{cases}
    \qquad
    B_p(a,b)=
    \begin{cases}
    \left(\dfrac{a^p+b^p}{2}\right)^{1/p},&p\ne0,\\
    \sqrt{ab},&p=0.
    \end{cases}
    $$
    For symmetric homogeneous means \(M,N\), write \(M\preccurlyeq N\) when \(t\mapsto M(e^{2t},1)/N(e^{2t},1)\) is positive definite on \(\mathbb R\). For \(0<p<\tfrac{1}{2}\), the ratio in the direction \(L\preccurlyeq B_p\) is
    $$
    F_p(t)=
    \begin{cases}
    \dfrac{\sinh t}{t\,(\cosh(pt))^{1/p}},&t\ne0,\\
    1,&t=0.
    \end{cases}
    $$
    Here positive definiteness means that \([F_p(x_j-x_i)]_{i,j=1}^{n}\), considered as a complex matrix, is positive semidefinite for every \(n\in\mathbb N\) and every \(x_1,\ldots,x_n\in\mathbb R\).
    
    Determine which real \(p\) with \(0<p<\tfrac{1}{2}\) satisfy \(L\preccurlyeq B_p\). Prove that none do. In finite-matrix terms, for each such \(p\) there exist a finite size and real sample points for which the matrix above fails to be positive semidefinite.

## Source or original work

    Shigeru Furuichi and Mehdi Eghbali Amlashi, On bounds of logarithmic mean and mean inequality chain, arXiv 2203.01134, version 2, Section 3, Remark 3.8, part (i), page 13.

## Definitions and assumptions

    All powers in the real ratio are taken with the positive base \(\cosh(pt)\). The value at zero is the continuous value. In the equivalent norm formulation from Section 3, the inequality ranges over every finite matrix size, all positive semidefinite complex matrices \(S,T\), all complex matrices \(X\) of that size, and every unitarily invariant norm. The authors already exclude \(0<p\le\tfrac{1}{3}\) and prove the forward comparison for \(p\ge\tfrac{1}{2}\).
