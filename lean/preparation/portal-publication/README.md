# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a positive integer with at least two distinct prime divisors equal its prime-power sum?

## Original statement

    For each positive integer $n$ and each prime divisor $p$ of $n$, take the largest power of $p$ that is at most $n$. Define the prime-power sum $f(n)$ by
    $$
    f(n)=\sum_{\substack{p\mid n\\p\ \text{prime}}}p^{\lfloor\log_p n\rfloor}.
    $$
    Does there exist a positive integer $n$ with at least two distinct prime divisors such that $f(n)=n$?

## Source or original work

    Paul Erdős. On two unconventional number theoretic functions and on some related problems. Calcutta Mathematical Society, Diamond-cum-Platinum Jubilee Commemoration Volume, Part I (1984), pp. 113–121. Printed p. 115 (PDF p. 3), after Theorem 2, the second existential question, beginning “In fact, are there integers n”. The author archive dates the work to 1984. The printed heading gives 1983.

## Definitions and assumptions

    Each prime divisor contributes one term. The exponent is the unique integer $k\ge 0$ with $p^k\le n<p^{k+1}$. The empty sum is zero, so $f(1)=0$.
