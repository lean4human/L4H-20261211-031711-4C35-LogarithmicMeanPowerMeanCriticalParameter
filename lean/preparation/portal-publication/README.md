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

## Source attribution

Authors: Shigeru Furuichi, Mehdi Eghbali Amlashi

Location: Section 3, Remark 3.8, part (i), page 13 of the second arXiv version of On bounds of logarithmic mean and mean inequality chain.

Furuichi and Eghbali Amlashi posed the forward comparison and recorded the previously excluded range. The pinned Trureturing dossier gives a written solution for the whole requested interval by applying an imaginary-axis bound.

Previous manuscript commit: `8c56f2fed0df53b39f5307f6939c2659a2769e3c`

## 中文题面

设 \(a,b\) 为正实数。记 \(L\) 为对数平均，\(B_p\) 为幂平均，亦称二项平均。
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
对称齐次平均 \(M,N\) 满足 \(M\preccurlyeq N\)，是指 \(t\mapsto M(e^{2t},1)/N(e^{2t},1)\) 在 \(\mathbb R\) 上正定。在 \(0<p<\tfrac{1}{2}\) 时，正向比较 \(L\preccurlyeq B_p\) 对应的比值为
$$
F_p(t)=
\begin{cases}
\dfrac{\sinh t}{t\,(\cosh(pt))^{1/p}},&t\ne0,\\
1,&t=0.
\end{cases}
$$
这里的正定性是指对每个 \(n\in\mathbb N\) 及任意实数 \(x_1,\ldots,x_n\)，复矩阵 \([F_p(x_j-x_i)]_{i,j=1}^{n}\) 都是半正定的。

判定 \(0<p<\tfrac{1}{2}\) 内哪些实参数满足 \(L\preccurlyeq B_p\)。证明这个参数集合为空。等价地，对每个这样的 \(p\)，存在某个有限阶数和一组实采样点，使上述矩阵不是半正定的。
