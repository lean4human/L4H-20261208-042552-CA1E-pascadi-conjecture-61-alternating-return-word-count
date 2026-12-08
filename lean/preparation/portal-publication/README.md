# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s Conjecture 6.1 on alternating return words in PSL₂

## Original statement

    For $R=\mathbb Z/c\mathbb Z$, write
    $$T=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad S=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.$$
    Let $N_q(c;a_1,a_2;H_1,H_2)$ count the ordered integer tuples $(h_1,\ldots,h_q)$ with $|h_i|\le H_1$ at odd positions and $|h_i|\le H_2$ at even positions such that
    $$ T^{a_1h_1}S\,T^{a_2h_2}S\cdots T^{a_1h_{q-1}}S\,T^{a_2h_q}S=I\quad\text{in }\mathrm{PSL}_2(R). $$
    Here $T^x$ for $x\in R$ is the translation matrix with upper-right entry $x$. The group $\mathrm{PSL}_2(R)$ is the quotient of $\mathrm{SL}_2(R)$ by its full center. The displayed identity therefore means that the matrix product in $\mathrm{SL}_2(R)$ equals $\gamma I$ for some $\gamma\in R$ with $\gamma^2=1$. The intervals include their integer endpoints, and distinct integer tuples count separately even when their reductions coincide.
    
    Is it true that for every positive even $q$, every fixed $B\ge1$ and each $\varepsilon>0$, there exists a constant $C(q,B,\varepsilon)>0$, uniform in $c,a_1,a_2,H_1,H_2$ under the stated hypotheses, such that
    $$ N_q(c;a_1,a_2;H_1,H_2)
    \le C(q,B,\varepsilon)c^\varepsilon
    \left(H_2^{(q-2)/2}+\frac{(H_1H_2)^{q/2}}{c^3}\right)?$$

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (21 June 2026), §6, Conjecture 6.1 and equations (6.1)–(6.2). First posed as Conjecture 6.2 in arXiv:2511.08445v1 (11 November 2025).

## Definitions and assumptions

    Let $q$ be a positive even integer, $B\ge1$ a fixed real number, and $\varepsilon>0$. The modulus $c$ ranges over all positive integers, $a_1,a_2$ over the units of $R=\mathbb Z/c\mathbb Z$, and $H_1,H_2$ over real numbers with $1\le H_1\le H_2\le Bc$.
