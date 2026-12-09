# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yoshida’s Open Problem 5 on closure of rapidly decreasing sequences under the Sᵣ operator

## Original statement

    Let $f(x)=\sum_{k=0}^{\infty}a_kx^k$ have a rapidly decreasing sequence of real coefficients. For a positive integer $r$, write
    
    $$
    S_r[f(x)]=\sum_{k=0}^{\infty} b_k x^k,
    \qquad b_k=a_k^2-a_{k-r}a_{k+r}.
    $$
    
    Is $(b_k)_{k\ge 0}$ rapidly decreasing for every such input and every $r\ge 1$?

## Source or original work

    Rintaro Yoshida, On some questions of Fisk and Brändén, arXiv:1005.4218v1 (23 May 2010). §6, Open Problem 5, printed and PDF p. 11. Definition 29 is on p. 10. See Definition 8 on p. 3 and equation (3) on p. 4 for the operator convention.

## Definitions and assumptions

    Extend any coefficient sequence $(c_k)_{k\ge 0}$ by $c_j=0$ for $j<0$. As in Definition 29, the sequence is rapidly decreasing if $c_k>0$ for every $k\ge 0$ and there exists a single real $\alpha$ such that
    
    $$
    \alpha\ge\max\!\left\{2,\frac{\sqrt{2}}{2}\left(1+\sqrt{1+c_1}\right)\right\},
    \qquad
    c_k^2\ge\alpha^2c_{k-1}c_{k+1}\quad(k\ge 1).
    $$
    
    The Lean target also explicitly asserts that the class of rapidly decreasing input sequences is nonempty.
