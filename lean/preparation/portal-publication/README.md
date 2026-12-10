# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s row-edge conjecture for the extended Stirling triangle in OEIS A358612

## Original statement

    Let $w(n)$ be the number of ones in the binary expansion of $n$ (OEIS A000120), and let $P(n)$ be OEIS A284005. For the rational extended Stirling array $T$ of OEIS A358612, prove that for every integer $n\ge 0$, the last entry of row $n$ satisfies $$T(n,w(n)+2)=\frac{P(n)}{(1+w(n))!}.$$ The quotient on the right is OEIS A341392.

## Source or original work

    Mikhail Kurkov, The On-Line Encyclopedia of Integer Sequences, A358612, “Irregular triangle … of extended … Stirling numbers of the second kind.” OEIS A358612, revision 52, FORMULA (%F), first identity in “Conjectured formulas”. The initial values and recurrences are given in FORMULA and the scalar PARI program in PROG.

## Definitions and assumptions

    The rows of $T$ are indexed by $n\ge 0$ and the columns by $k\ge 1$. The initial values are $T(n,1)=1$ for every $n\ge 0$, $T(0,2)=1$, and $T(0,k)=0$ for $k\ge 3$. For $k\ge 2$, the defining recurrences are
    
    $$T(2h+1,k)=kT(h,k)+T(h,k-1)\qquad(h\ge 0),$$
    
    $$T(2h,k)=kT(h,k)+T(h,k-1)-\frac{T(2h,k-1)+T(h,k-1)}{k-1}\qquad(h\ge 1).$$
    
    All array arithmetic is over $\mathbb{Q}$. The binary weight has $w(0)=0$. The product sequence has $P(0)=1$ and $P(1)=2$, with $P(n)=(1+w(n))P(\lfloor n/2\rfloor)$ for $n>1$.
