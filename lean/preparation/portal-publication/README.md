# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do regular polygons maximize the diameter-two distance product?

## Original statement

    For each integer $n\ge 3$ and each labelled tuple $z=(z_0,\ldots,z_{n-1})$ in the complex plane, define the ordered distance product by
    $$
    \Delta(z)=\prod_{i=0}^{n-1}\prod_{\substack{0\le j<n\\j\ne i}}|z_i-z_j|
    =\prod_{0\le i<j<n}|z_i-z_j|^2.
    $$
    
    Let $p^{(n)}$ be the vertices of a regular $n$-gon of diameter two, with
    $$
    p^{(n)}_k=r_n\exp(2\pi\mathrm{i}k/n),\qquad 0\le k<n,\qquad
    r_n=\begin{cases}
    1 & \text{if }n\text{ is even},\\
    1/\cos(\pi/(2n)) & \text{if }n\text{ is odd}.
    \end{cases}
    $$
    The longest chord of a regular $n$-gon of radius $r$ has length $2r\sin(\pi\lfloor n/2\rfloor/n)$, giving the radii above. The ordered product at these vertices is $\Delta(p^{(n)})=n^n r_n^{n(n-1)}$.
    
    For every integer $n\ge 3$, does this regular polygon attain the maximum of $\Delta$ over all admissible tuples? Equivalently, does $\Delta(z)\le \Delta(p^{(n)})$ hold for every such $n$ and every admissible $z$?

## Source or original work

    Paul Erdős, Fritz Herzog and George Piranian, Metric properties of polynomials, Journal d’Analyse Mathématique 6 (1958), pp. 125–148, Problem 13, second question on p. 143. Erdős Problems 1045.

## Definitions and assumptions

    A tuple is admissible if $|z_i-z_j|\le 2$ for all indices $i,j\in\{0,\ldots,n-1\}$. Repeated points are allowed and yield $\Delta(z)=0$. The regular tuple is admissible and has positive product, so allowing repetitions gives the same maximum as requiring distinct points.
