# Foundational Closure for Positive Exact-One: Global Selection, Universal Search, Arithmetic Complexity and Relativization

*Björn Tonn — PNP-001, 6 December 2026*

## Abstract

We determine the foundational status of the *global selection principle* that sits behind the constructive closure of Positive Exact-One. A selection is a map that assigns a witness to every satisfiable instance. The main results are:

1. **Existence is free.** A global selection function exists in ZF without choice. It is a bounded search, and it is provably total in $I\Delta_0+\exp$. None of the following is needed to obtain it: algebraic compensation, stabilisation, observational quotients or reconstruction (Theorem 2.2, L).
2. **Uniformity is the whole problem.** A polynomial-time selection exists if and only if P = NP (Theorem 2.3).
3. **One explicit candidate.** There is one explicit, problem-independent procedure $\mathsf L$, built by universal search, and an explicit family of $\Pi^0_1$ sentences $\psi_c$, such that $\mathrm P=\mathrm{NP}\iff\exists c\,\psi_c$ (Theorem 3.1).

The second and third points fix the arithmetic form of P vs NP: P = NP is $\Sigma^0_2$ of the special shape $\exists c\,\psi_c$ with $\psi_c\in\Pi^0_1$. From this we prove:

- **Level refutability.** For every recursively axiomatised, $\Sigma_1$-sound theory $T\supseteq\mathsf Q$, $\mathrm P\ne\mathrm{NP}$ holds if and only if $T\vdash\neg\psi_c$ for every $c$ (Theorem 4.2, L).
- **Independence of one level means P = NP.** If some single level $\psi_c$ is independent of such a $T$, then P = NP (Corollary 4.3, L).
- **P = NP is provable from true $\Pi_1$ sentences if true.** If P = NP, then it is provable in $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)$. Hence unprovability of P = NP in that theory implies P ≠ NP (Corollary 4.5).
- **Failed proofs imply no independence.** Unprovability of either side in ZFC is consistent with both truth values (Proposition 4.6).

In bounded arithmetic we prove a theorem that is conditional only on Buss's witnessing theorem. If $S^1_2$ proves the totality of a "witness or sound refutation" relation for Exact-One, then P = NP (Theorem 5.1).

Finally, we prove that every abstract equivalence in this paper and in the constructive closure relativises. By the Baker–Gill–Solovay oracles, these equivalences alone settle neither direction (Theorem 6.2). The non-relativising content that remains possible lies only in problem-specific structure, namely a polynomial solver for blocked residuals; this is the step that uses the non-relativising NP-completeness of Exact-One (Proposition 6.3).

**No proof of P = NP or of P ≠ NP is claimed, and no independence result for P vs NP is claimed.** Formally verified statements are marked (L). Results that rely on external theorems are marked *conditional on* the cited theorem.

---

## 1. Setting

- **Instances.** An instance $F$ of Positive Exact-One is a list of clauses $E(x_a,x_b,x_c)$. Its bit length is $|F|$ and it has $n\le|F|$ variables.
- **Witnesses.** Witnesses are assignments $w\in\{0,1\}^n$, encoded as numbers $<2^{n}$.
- **Verification.** The relation $\mathrm{Sat}(F,w)$ is decidable in time $O(|F|)$.
- **NP-completeness.** The problem is NP-complete [Sch78].
- **Closure theorem.** The constructive closure theorem [Tonn-CC, Thms 9.2–9.3] reduces every instance, by certified steps with explicit lifts, to a *blocked residual*. The cost is $O(m^4n^3+m^3n^4)$. It also shows that polynomial closure data exist if and only if P = NP.

Arithmetic conventions:
- **Theories.** $\mathsf Q$ is Robinson arithmetic and PA is Peano arithmetic. $I\Delta_0+\exp$ is bounded induction with totality of $2^x$. $S^1_2$ is Buss's bounded arithmetic [Bus86†].
- **Formula classes.** $\Sigma^0_k$ and $\Pi^0_k$ are the arithmetic hierarchy classes.
- **True $\Pi_1$ sentences.** $\mathrm{Th}_{\Pi_1}(\mathbb N)$ is the set of true $\Pi^0_1$ sentences.
- **Soundness and completeness.** A theory $T$ is *$\Sigma_1$-sound* if every $\Sigma^0_1$ sentence it proves is true. Every $T\supseteq\mathsf Q$ is *$\Sigma_1$-complete*: it proves every true $\Sigma^0_1$ sentence.

---

## 2. The global selection principle

**Definition 2.1.**
- A *global selection* for Exact-One is a function $s$ from instances to $\{0,1\}^*\cup\{\bot\}$ such that $\mathrm{Sat}(F,s(F))$ holds whenever $F$ is satisfiable.
- It is *uniform of cost $t$* if it is computable in time $t(|F|)$.
- It is *polynomial* if $t$ is a polynomial.

**Theorem 2.2 (existence without choice; unconditional; L).** Let $\mathrm{Sat}\subseteq I\times\mathbb N$ be decidable, and let $B$ be computable with $\mathrm{Sat}(F,w)\Rightarrow w<B(F)$. Then the bounded search
$$\mathrm{sel}(F)=\text{the least }w<B(F)\text{ with }\mathrm{Sat}(F,w),\ \text{or }\bot,$$
is a computable global selection. For Exact-One, with $B(F)=2^{n}$:
- $\mathrm{sel}$ is primitive recursive;
- its graph is $\Delta_0$-definable with the parameter $2^{n}$;
- it is provably total in $I\Delta_0+\exp$;
- it runs in time $O(2^{n}|F|)$.

*Proof.*
1. *Soundness.* $\mathrm{sel}(F)=w$ means that the search stopped at a $w$ with $\mathrm{Sat}(F,w)$.
2. *Completeness.* If $\mathrm{Sat}(F,w_0)$, then $w_0<B(F)$ is in the search range, so the search returns some witness.
3. *Definability.* The graph "$w<B(F)\wedge\mathrm{Sat}(F,w)\wedge\forall v<w\,\neg\mathrm{Sat}(F,v)$, or $w=\bot\wedge\forall v<B(F)\neg\mathrm{Sat}(F,v)$" is $\Delta_0$ in $F$ and $B(F)$.
4. *Totality.* $\Delta_0$ induction over $w<2^n$ gives totality once $2^n$ exists, and $\exp$ provides it.
5. *Lean.* Items 1–2 are verified in Lean (`sel_sound`, `sel_complete`). The function `sel` is a computable definition that uses no axiom. $\square$

**Consequence.** The global selection principle is provable in a fragment of PA far below PA, so it needs no choice principle and no additional proof-theoretic principle. In particular, exact compensation, finite stabilisation, observational quotients and witness reconstruction are not needed for its *existence*. What they contribute is *cost*. The constructive closure realises the selection in polynomial time exactly on the classes where its terminal parameters are logarithmic [Tonn-CC, Thm 9.3].

**Theorem 2.3 (uniformity; unconditional).** Exact-One has a polynomial global selection if and only if P = NP.

*Proof.*
- ($\Rightarrow$) Run $s$ and verify its output. This decides Exact-One in polynomial time, and Exact-One is NP-complete.
- ($\Leftarrow$) The prefix language $\{(F,u):\exists w\supseteq u\ \mathrm{Sat}(F,w)\}$ is in NP, hence in P. Extending $u$ bit by bit gives a witness after $n$ calls. $\square$

So the jointly established mechanisms imply a uniform selection principle exactly when they are completed by a polynomial residual solver. That completion is equivalent to P = NP [Tonn-CC, Thm 9.3]. Taken together, the mechanisms therefore neither imply the uniform principle nor rule it out.

---

## 3. A single universal selector

Fix an enumeration $p_1,p_2,\dots$ of all programs.

**Definition 3.1 (universal selector $\mathsf L$).** On input $F$, for phases $k=1,2,\dots$:
- for each $i\le k$, simulate $p_i(F)$ for $2^{k-i}$ steps;
- if $p_i$ halts with an output $w$ and $\mathrm{Sat}(F,w)$ holds, output $w$ and stop.

For $c\in\mathbb N$, let $\psi_c$ be the sentence
$$\forall F\ \bigl[\exists w<2^{n}\,\mathrm{Sat}(F,w)\ \rightarrow\ \mathsf L(F)\text{ halts with a verified witness within }(|F|+2)^c\text{ steps}\bigr].$$

**Theorem 3.1 (universal search; unconditional).** P = NP if and only if $\psi_c$ holds for some $c$. Moreover:
- $\psi_c\Rightarrow\psi_{c'}$ for $c\le c'$ (L);
- each $\psi_c$ is a $\Pi^0_1$ sentence;
- PA proves $\psi_c\rightarrow\bigl(D_c$ decides Exact-One in time $O((|F|+2)^{c})\bigr)$, where $D_c$ runs $\mathsf L$ for $(|F|+2)^c$ steps and accepts iff a verified witness appeared.

*Proof.*
1. *($\Rightarrow$), simulation bound.* Assume P = NP. By Theorem 2.3 some $p_i$ outputs a witness on every satisfiable $F$ within $t(|F|)$ steps, with $t$ a polynomial. In phase $k_0=i+\lceil\log_2t(|F|)\rceil$, program $p_i$ receives $\ge t(|F|)$ steps. Each phase $k\le k_0$ costs at most $\sum_{i'\le k}\bigl(2^{k-i'}+O(|F|)\bigr)\cdot\sigma$, where $\sigma$ is the polynomial overhead of universal simulation. The total is $O\bigl(2^{i}\,t(|F|)\,(|F|+k_0^2)\,\sigma\bigr)$, which is a polynomial in $|F|$ with a constant factor $2^i$.
2. *($\Rightarrow$), choice of $c$.* Since $(|F|+2)^c\ge2^c$, a sufficiently large $c$ absorbs both the constant and the polynomial for all $|F|$.
3. *($\Leftarrow$).* $\psi_c$ makes $D_c$ correct. Acceptance is verified, so $D_c$ never accepts an unsatisfiable $F$. On a satisfiable $F$, $\psi_c$ guarantees acceptance. $D_c$ runs in polynomial time, so Exact-One is in P and P = NP.
4. *Arithmetic form.* The matrix of $\psi_c$ is a primitive recursive predicate of $F$: a bounded quantifier over $w<2^n$ and a bounded simulation. Hence $\psi_c\in\Pi^0_1$.
5. *Monotonicity.* This is `level_mono`.
6. *Formalisation in PA.* The argument in item 3 is finitary, so it formalises in PA. $\square$

Theorem 3.1 is the uniform closure principle in its sharpest form:
- the algorithm is fixed;
- only the exponent is existentially quantified;
- every candidate polynomial witness procedure, including a completed constructive closure, is dominated by $\mathsf L$ up to a polynomial.

---

## 4. Arithmetic strength

**Lemma 4.1.** Over PA:
- "P = NP" is equivalent to $\exists c\,\psi_c$, a $\Sigma^0_2$ sentence;
- "P ≠ NP" is equivalent to $\forall c\,\neg\psi_c$, a $\Pi^0_2$ sentence whose instances $\neg\psi_c$ are $\Sigma^0_1$.

*Proof.* Theorem 3.1 and its formalisation in PA. $\square$

**Theorem 4.2 (level refutability; unconditional; L for the logical core).** Let $T\supseteq\mathsf Q$ be recursively axiomatised and $\Sigma_1$-sound. Then
$$\mathrm P\ne\mathrm{NP}\iff\text{for every }c:\ T\vdash\neg\psi_c.$$

*Proof.*
- ($\Rightarrow$) If P ≠ NP, then $\neg\psi_c$ is a true $\Sigma^0_1$ sentence for every $c$. It is witnessed by a concrete satisfiable $F_c$ on which $\mathsf L$ exceeds its budget. $\Sigma_1$-completeness gives $T\vdash\neg\psi_c$.
- ($\Leftarrow$) If $T\vdash\neg\psi_c$ for all $c$, then $\Sigma_1$-soundness makes every $\neg\psi_c$ true. So no $\psi_c$ holds, and P ≠ NP by Theorem 3.1.
- *Lean.* The logical core is `levels_refutable_iff`, with abstract provability and counterexample predicates. $\square$

The refutations in Theorem 4.2 need not be uniform in $c$, so the theorem does not give $T\vdash\mathrm P\ne\mathrm{NP}$.

**Corollary 4.3 (independence of a level forces P = NP; unconditional; L).** Let $T\supseteq\mathsf Q$, with no soundness assumption. If $T\nvdash\neg\psi_c$ for some $c$, then $\psi_c$ is true and P = NP. In particular, if some $\psi_c$ is independent of ZFC, then P = NP.

*Proof.* If $\psi_c$ were false, $\neg\psi_c$ would be a true $\Sigma^0_1$ sentence and therefore provable in $T$ (`unrefuted_level_true`). $\square$

**Corollary 4.4.** If P = NP, then $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)\vdash\mathrm P=\mathrm{NP}$.

*Proof.* Some $\psi_c$ is a true $\Pi^0_1$ sentence, and PA proves $\psi_c\rightarrow\mathrm P=\mathrm{NP}$ (Theorem 3.1). $\square$

**Corollary 4.5 (unconditional).** If $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)\nvdash\mathrm P=\mathrm{NP}$, then P ≠ NP. Hence, if P vs NP is independent of $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)$, then P ≠ NP is true.

*Remark.* This combines with the result attributed to Ben-David and Halevi [BDH92†, as surveyed in Aar03†]. That result states that if P ≠ NP were independent of $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)$ in a suitably robust sense, then NP would have algorithms of almost polynomial time $n^{O(\alpha(n))}$ with $\alpha$ extremely slowly growing. Together with Corollary 4.5, such independence would give P ≠ NP and near-polynomial upper bounds at the same time. We use [BDH92] only for this remark.

**Proposition 4.6 (independence does not follow from failed proofs; unconditional).** Assume ZFC is arithmetically sound. Then:
- If P = NP, then ZFC $\nvdash$ P ≠ NP. ZFC may or may not prove P = NP: the true sentence $\psi_c$ need not be provable.
- If P ≠ NP, then ZFC $\nvdash$ P = NP. ZFC may or may not prove P ≠ NP: the refutations of Theorem 4.2 need not be uniform.

Hence $\mathrm{ZFC}\nvdash\mathrm P=\mathrm{NP}$ and $\mathrm{ZFC}\nvdash\mathrm P\ne\mathrm{NP}$ are each consistent with both truth values, as far as the above shows. A failure of any particular proof attempt carries no information about formal independence.

*Proof.* Soundness excludes proofs of false sentences. The remaining possibilities are not excluded by any result above. $\square$

**Genuine independence versus limitations of methods.** Three levels must be kept apart:
1. *Axiomatic independence.* $T$ proves neither sentence. By Corollaries 4.3–4.5, independence of a single level $\psi_c$ forces P = NP. Independence from $\mathrm{PA}+\mathrm{Th}_{\Pi_1}$ forces P ≠ NP.
2. *Independence of a proof system or representation.* An example is a lower bound for a propositional proof system, or for a syntactic representation such as the unsimplified expression model of the closure. Such a bound is a statement about that system. It implies nothing about $T$-provability unless the system p-simulates $T$'s proofs of the relevant sentences.
3. *Failure of a reconstruction procedure.* An example is the stall of a reduction cycle on blocked residuals. This is a property of one algorithm and implies neither (1) nor (2).

---

## 5. Bounded arithmetic

**Theorem 5.1 (conditional on Buss's witnessing theorem [Bus86†]).** Let $R(F,w)$ be a polynomial-time relation that is *sound for unsatisfiability*: $R(F,w)\Rightarrow\neg\exists v\,\mathrm{Sat}(F,v)$. Let $t$ be a term. If
$$S^1_2\vdash\forall F\ \exists w\le t(F)\ \bigl[\mathrm{Sat}(F,w)\vee R(F,w)\bigr],$$
then P = NP, with polynomial-time witness construction.

*Proof.*
1. The matrix is polynomial-time, so the formula is $\Sigma^b_1$.
2. By the witnessing theorem there is a polynomial-time $g$ with $\mathrm{Sat}(F,g(F))\vee R(F,g(F))$ for all $F$, in the standard model, because $S^1_2$ is true there.
3. Decide $F$ by testing $\mathrm{Sat}(F,g(F))$. If this fails, $R(F,g(F))$ holds and $F$ is unsatisfiable by soundness. $\square$

**Corollary 5.2.** If P ≠ NP, then for every polynomial-time relation $R$ that is sound for unsatisfiability, $S^1_2$ does not prove "every Exact-One instance has a witness or an $R$-refutation of polynomial length". This holds unconditionally relative to [Bus86†].

This is a genuine independence statement *for the weak theory $S^1_2$*, conditional on P ≠ NP. It is of type (2) or (1) only relative to $S^1_2$, not ZFC. By Cook–Reckhow [CR79†], the existence of a polynomially bounded refutation system for Exact-One is equivalent to NP = coNP. The totality statement of Theorem 5.1 is therefore false outright whenever NP ≠ coNP, regardless of provability.

---

## 6. Relativization and the location of non-relativising content

**Theorem 6.1 (the abstract equivalences relativise; unconditional).** For every oracle $A$, the relativised versions of the following hold, with the same proofs:
- Theorems 2.2, 2.3 (with SAT$^A$-search in place of Exact-One), 3.1, 4.2 and Corollaries 4.3–4.5;
- the composition and closure theorems of [Tonn-CC, Lemma 1.1, Theorem 9.2] and the abstract converse in [Tonn-CC, Thm 9.3].

*Proof.* The proofs use only simulation, dovetailing, verification of witnesses, bounded search and finitary logic. Each step remains valid for oracle machines that are given the same oracle. The composition and closure theorems are stated for arbitrary instance and witness types, with no machine model at all (L). $\square$

**Theorem 6.2 (unconditional, using [BGS75†]).** There are oracles $A,B$ with $\mathrm P^A=\mathrm{NP}^A$ and $\mathrm P^B\ne\mathrm{NP}^B$. Consequently, no derivation all of whose steps relativise, and whose premises are only the statements of Theorem 6.1, can conclude P = NP or P ≠ NP.

*Proof.*
- A relativising derivation of P = NP would yield $\mathrm P^B=\mathrm{NP}^B$.
- A relativising derivation of P ≠ NP would yield $\mathrm P^A\ne\mathrm{NP}^A$.
- The abstract form is `not_uniform_of_counter_oracle`. $\square$

**Proposition 6.3 (where non-relativising content can enter; unconditional).** The concrete constructive route is *not* subject to Theorem 6.2. That route consists of a polynomial solver for the blocked residuals of Exact-One, followed by NP-completeness of Exact-One.

*Proof.*
- NP-completeness of Exact-One rests on the Cook–Levin theorem and Schaefer's reduction [Sch78]. Both inspect the computation tableau, and neither holds relative to all oracles in the form "Exact-One is $\mathrm{NP}^A$-complete".
- A polynomial algorithm for the fixed problem Exact-One, combined with this completeness, therefore does not constitute a relativising derivation.
- The same applies to the algebraic mechanisms of the closure: affine normal form, polar contraction and bounded-rank linearisation are statements about the concrete instance structure. $\square$

*Remark.* Natural proofs [RR97†] and algebrization [AW09†] constrain proofs of *lower bounds*, that is, the direction P ≠ NP. They do not constrain an explicit algorithm. Conversely, an explicit algorithm cannot exist if P ≠ NP.

**Answer to the non-relativising question.** The established equivalences cannot by themselves bypass the algorithm-specific step: Theorems 6.1 and 6.2 show that every abstract consequence of them relativises. The only non-relativising lever they leave is the instance-specific step, a polynomial solver for blocked residuals. By [Tonn-CC, Thm 9.3] and Theorem 3.1, that step is equivalent to P = NP and to the truth of one $\Pi^0_1$ sentence $\psi_c$.

---

## 7. Formal verification

File `PNP_FoundationalClosure.lean` (Lean 4, Mathlib) contains no `sorry`. Its theorems use only `propext`, `Classical.choice` and `Quot.sound`; `unrefuted_level_true` uses no axioms.

- `sel`, `sel_sound`, `sel_complete`: Theorem 2.2.
- `levels_refutable_iff`: the logical core of Theorem 4.2.
- `unrefuted_level_true`: Corollary 4.3. It uses no axioms.
- `level_bound_mono`, `level_mono`: monotonicity in Theorem 3.1.
- `not_uniform_of_counter_oracle`: the logical core of Theorem 6.2.

The composition and closure theorems used in §6 are in `PNP_ClosureComposition.lean`.

Not formalised:
- the machine model and universal simulation (Theorem 3.1);
- arithmetisation in PA, $I\Delta_0+\exp$ and $S^1_2$;
- the external theorems marked †.

No computational experiment can decide any statement here. Each $\psi_c$ is $\Pi^0_1$, so a finite search can only refute it, and a refutation of one level says nothing about larger $c$. For this reason no Rust experiment was run.

---

## 8. Conclusions

**Unconditional.**
1. A global selection exists without choice and is provably total in $I\Delta_0+\exp$ (Theorem 2.2).
2. A polynomial selection exists if and only if P = NP (Theorem 2.3).
3. P = NP holds if and only if $\exists c\,\psi_c$, for one explicit universal selector and explicit $\Pi^0_1$ sentences $\psi_c$ (Theorem 3.1).
4. Level refutability: P ≠ NP holds iff every level is refutable in any $\Sigma_1$-sound $T\supseteq\mathsf Q$ (Theorem 4.2).
5. If a single level is independent, then P = NP (Corollary 4.3).
6. If P vs NP is independent of $\mathrm{PA}+\mathrm{Th}_{\Pi_1}(\mathbb N)$, then P ≠ NP (Corollary 4.5).
7. Failed proofs imply no independence (Proposition 4.6).
8. All abstract equivalences relativise and cannot alone settle P vs NP (Theorems 6.1–6.2).
9. The instance-specific residual solver is the only non-relativising lever (Proposition 6.3).

**Conditional.**
- Theorem 5.1 and Corollary 5.2, on Buss's witnessing theorem.
- The remark after Corollary 4.5, on [BDH92].

**Not established.**
- The truth of any $\psi_c$, equivalently P = NP.
- Its negation.
- Any independence of P vs NP from ZFC, PA or $S^1_2$.

The results above constrain which combinations of truth and provability are possible. They do not decide the question.

---

## References

References marked † were cited from the standard literature and not re-read against the original for this document.

- **[Aar03†]** S. Aaronson. Is P versus NP formally independent? *Bulletin of the EATCS* 81 (2003), 109–136.
- **[AW09†]** S. Aaronson, A. Wigderson. Algebrization: a new barrier in complexity theory. *ACM Trans. Comput. Theory* 1(1) (2009).
- **[BDH92†]** S. Ben-David, S. Halevi. On the independence of P versus NP. Technical Report 714, Technion, 1992.
- **[BGS75†]** T. Baker, J. Gill, R. Solovay. Relativizations of the P =? NP question. *SIAM J. Comput.* 4(4) (1975), 431–442.
- **[Bus86†]** S. R. Buss. *Bounded Arithmetic.* Bibliopolis, Naples, 1986.
- **[CR79†]** S. A. Cook, R. A. Reckhow. The relative efficiency of propositional proof systems. *J. Symbolic Logic* 44(1) (1979), 36–50.
- **[Lev73†]** L. A. Levin. Universal sequential search problems. *Problems of Information Transmission* 9(3) (1973), 265–266.
- **[RR97†]** A. A. Razborov, S. Rudich. Natural proofs. *J. Comput. System Sci.* 55(1) (1997), 24–35.
- **[Sch78]** T. J. Schaefer. The complexity of satisfiability problems. *Proc. 10th ACM STOC* (1978), 216–226.
- **[Tonn-CC]** B. Tonn. Constructive closure for Positive Exact-One. PNP-001, 6 December 2026 (`PNP-001_CONSTRUCTIVE_CLOSURE_EN.md`).
