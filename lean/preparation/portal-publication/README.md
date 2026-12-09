# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classical Markov monogamy inequalities for finite alphabets (Conjecture 1)

## Original statement

    Let $n\ge 1$ and consider a classical Markov chain $X_n\to\cdots\to X_1\to Y_1\to\cdots\to Y_n$ in which every variable takes values in a finite alphabet. For every bijection $f:\{1,\ldots,n\}\to\{1,\ldots,n\}$, prove that
    $$\sum_{i=1}^n I(X_i:Y_i)\ge \sum_{i=1}^n I(X_i:Y_{f(i)}).$$
    Here $I(U:V)=H(U)+H(V)-H(U,V)$ is Shannon mutual information for the pair marginal of the common chain law. The Lean target also includes $n=0$, with both sums empty.

## Source or original work

    Matheus Capela, Lucas C. Céleri, Rafael Chaves and Kavan Modi, Quantum Markov monogamy inequalities, Physical Review A 106, 022218 (2022), DOI 10.1103/PhysRevA.106.022218. Cited text: arXiv:2108.11533v4. Section II, PDF p. 2, Conjecture 1 and equation (6). Equation (2) gives the Markov condition, and the paragraph after equation (6) reports checks through n = 4.

## Definitions and assumptions

    Use one nonnegative initial probability mass $p$ of total mass one and one sequence of nonnegative transition matrices $k_t$ whose rows sum to one for every $t+1<2n$. The matrices may vary by step and connect different finite alphabets. For positive $n$, number the positions from $0$ to $2n-1$, so that $X_i$ is at position $n-i$ and $Y_j$ is at position $n+j-1$. For $s\le t$, let $K_{s,t}$ be the product of the transitions from $s$ to $t$, with $K_{s,s}$ the identity. The marginal at $s$ is $p_s(x)=\sum_z p(z)K_{0,s}(z,x)$, and the pair law at $s,t$ is $q_{s,t}(x,y)=p_s(x)K_{s,t}(x,y)$. Lean computes mutual information as the Kullback–Leibler divergence of that joint mass from the product of its marginals, using natural logarithms.
