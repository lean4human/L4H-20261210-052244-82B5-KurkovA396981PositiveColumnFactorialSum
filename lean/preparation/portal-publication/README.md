# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s OEIS A396981 Conjecture 1 on the positive-column factorial sum

## Original statement

    Show that at least one array satisfies the defining equations and that for every such array $A$, every $n\in\mathbb N$ and every $k\ge 1$,
    $$
    A(n,k+f(k)+1)=\sum_{j=0}^{n} A(j,k)\frac{(n+f(k))!}{(f(k)+j)!}.
    $$
    The sum includes both $j=0$ and $j=n$. Factorials are taken in $\mathbb N$ and the equality is evaluated in $\mathbb Q$, with the factorials cast to $\mathbb Q$ before division.

## Source or original work

    Mikhail Kurkov, The On-Line Encyclopedia of Integer Sequences, A396981 (2026). A396981 revision 45 of 19 June 2026, %N for the array definition and %F Conjecture 1 for the identity after “we have”. The column index is positive by the offset of A002024. OEIS Foundation, CC BY-SA 4.0.

## Definitions and assumptions

    Let $\mathbb N=\{0,1,2,\ldots\}$. For every positive integer $q$, let $f(q)=\mathrm{A002024}(q)$ be the unique positive integer $s$ with
    $$
    \frac{s(s-1)}2<q\le\frac{s(s+1)}2.
    $$
    An array $A\colon\mathbb N\times\mathbb N\to\mathbb N$ satisfies the defining equations if $A(0,q)=1$ for every $q\ge 0$, $A(n,0)=0$ for every $n\ge 1$, and for every $n,q\ge 1$,
    $$
    A(n,q)=A(n,q-f(q))+(n+f(q)-1)A(n-1,q).
    $$
