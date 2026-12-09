# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arithmetic complexity of singleton partitions (Bors–Panario–Wang, Question 6.3.1)

## Original statement

    Prove or disprove that
    
    $$\liminf_{m\to\infty}\frac{\mathrm{AC}(T_m)}{(\log m)^2/\log\log m}>0.$$

## Source or original work

    Alexander Bors, Daniel Panario and Qiang Wang, Functional graphs of generalized cyclotomic mappings of finite fields, arXiv:2304.00181v1 (2023). §6.3, Question 6.3.1, p. 189 (printed and PDF). The same question appears in Remark 3.3.6, pp. 50–51. Definition 1.5(1)–(4), pp. 10–11, defines the spanning congruences and arithmetic complexity.

## Definitions and assumptions

    For a positive integer $m$, let $T_m$ be the partition of $\mathbb{Z}/m\mathbb{Z}$ into singletons. An $m$-congruence is a test $x\equiv b\pmod a$ with $a,b\in\mathbb{Z}$, $a\ge 1$ and $a\mid m$. Define $\mathrm{AC}(T_m)$ to be the least nonnegative integer $K$ for which there is a family of $K$ such tests with the following property. For any distinct $x,y\in\{0,\ldots,m-1\}$, some test holds for exactly one of $x,y$. In the lower limit, $m$ ranges over the positive integers and $\log$ is the natural logarithm.
