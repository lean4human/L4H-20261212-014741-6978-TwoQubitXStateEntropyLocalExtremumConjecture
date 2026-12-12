# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The local-extremum conjecture for two-qubit X-state entropies

## Original statement

    Prove or refute Yurischev’s conjecture. For every choice of the five real parameters satisfying the assumptions, the conditional entropy $f_1$ and the entropy after measurement $f_2$ each have at most one local extremum in $(0,1)$. This is a single bound on the number of points that are local minima or local maxima, applied separately to each function.
    
    A point $x\in(0,1)$ is a local minimum of $f$ if some $\delta>0$ satisfies $f(x)\le f(y)$ for every $y\in(0,1)$ with $|y-x|<\delta$. For a local maximum, reverse the inequality to $f(y)\le f(x)$. This uses the non-strict meaning of local extremum.

## Source or original work

    M. A. Yurischev, Extremal properties of conditional entropy and quantum discord for XXZ, symmetric quantum states, Quantum Information Processing 16, article 249 (2017). In the third arXiv version, the first two numbered equations of the appendix are on PDF page 21 and the conjecture after Figure 15 is on PDF page 22.

## Definitions and assumptions

    Let $p_1,p_2,p_3,p_4,p_5\in\mathbb{R}$ and define the following quantities for $x\in[0,1]$.
    
    $$
    \begin{aligned}
    w &= \frac{|p_3+p_4|+|p_3-p_4|}{4},\\
    r_1(x) &= (p_1+p_5x)^2+4w^2(1-x^2),\\
    r_2(x) &= (p_1-p_5x)^2+4w^2(1-x^2),\\
    t_1(x) &= \frac{1+p_2x}{2}, & t_2(x) &= \frac{1-p_2x}{2},\\
    q_1(x) &= \frac{1+p_2x+\sqrt{r_1(x)}}{4}, &
    q_2(x) &= \frac{1+p_2x-\sqrt{r_1(x)}}{4},\\
    q_3(x) &= \frac{1-p_2x+\sqrt{r_2(x)}}{4}, &
    q_4(x) &= \frac{1-p_2x-\sqrt{r_2(x)}}{4}.
    \end{aligned}
    $$
    
    Assume that $t_1(x),t_2(x),q_1(x),q_2(x),q_3(x),q_4(x)$ are all nonnegative for every $x\in[0,1]$. The two weights $t_i(x)$ sum to one, and the four weights $q_i(x)$ also sum to one. Use Shannon entropy in bits, $h_n(a_1,\ldots,a_n)=-\sum_{i=1}^{n}a_i\log_2 a_i$ for $n=2,4$, with $0\log_2 0=0$. Define
    
    $$
    \begin{aligned}
    f_2(x)&=h_4(q_1(x),q_2(x),q_3(x),q_4(x)),\\
    f_1(x)&=f_2(x)-h_2(t_1(x),t_2(x)).
    \end{aligned}
    $$
