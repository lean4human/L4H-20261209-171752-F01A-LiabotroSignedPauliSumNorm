# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liabøtrø’s conjecture on the operator norm of signed Pauli sums

## Original statement

    For every positive integer $m$ and every sign assignment $\beta\colon\{1,\ldots,4^m-1\}\to\{0,1\}$, does the following inequality hold?
    
    $$\left\|\sum_{k=1}^{4^m-1}(-1)^{\beta(k)}\bigotimes_{i=1}^{m}\tilde{\sigma}_{c_i(k)}\right\|_{\mathrm{op}}\le (\sqrt{3}+1)^m-1.$$

## Source or original work

    O. Liabøtrø, arXiv:1607.02667v2, §IX.A, p. 10, Eq. (78). Eq. (75) specifies the sum and the signs. The base-four convention is given in §V.B, p. 5, before Eq. (30).

## Definitions and assumptions

    Use the $m$-qubit space $(\mathbb C^2)^{\otimes m}$ with its usual Hilbert space norm. Set $(\tilde{\sigma}_0,\tilde{\sigma}_1,\tilde{\sigma}_2,\tilde{\sigma}_3)=(I_2,X,Y,Z)$, with $X,Y,Z$ the standard Pauli matrices. The digit $c_i(k)=\lfloor k/4^{i-1}\rfloor\bmod 4$ is counted from the right, so the terms run once over all Pauli tensor products other than $I_2^{\otimes m}$. The norm is the operator norm induced by the Euclidean vector norm. In Lean, $\beta$ is defined on all natural numbers and only its values on $1,\ldots,4^m-1$ enter the sum. The Lean target also includes $m=0$, when the sum and the bound are both zero.
