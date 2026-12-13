// Typst 0.15.2. Compile with --input lang=zh for the Chinese edition.
#let zh = sys.inputs.at("lang", default: "en") == "zh"
#let tr(en, cn) = if zh { cn } else { en }
#let author-name = "久远寺有珠"
#let title-en = "A Negative Answer to Problem 2 of Erdős and Hanani on Cesàro Summability"
#let title-zh = "带符号级数的 Cesàro 可和性：Erdős–Hanani 问题 2 的反例"
#let running-title = tr("Signed series and Cesàro summability", "带符号级数的 Cesàro 可和性")
#let doi = "https://doi.org/10.1307/mmj/1028998613"
#let ink = rgb("#17191c")
#let muted = rgb("#43494f")
#set document(
  title: tr(title-en, title-zh),
  author: author-name,
  keywords: ("Cesàro summability", "signed series", "attainable sets", "40G05"),
  date: datetime(year: 2026, month: 12, day: 13),
)
#set text(
  font: ("Libertinus Serif", "Noto Serif SC", "SimSun"),
  size: if zh {11.2pt} else {11.5pt},
  lang: tr("en", "zh"),
  fill: ink,
)
#set par(justify: true, leading: if zh {0.82em} else {0.67em}, spacing: 0.82em)
#set page(
  paper: "a4", margin: (x: 27mm, top: 23mm, bottom: 23mm),
  header: context if counter(page).get().first() > 1 {
    set text(size: 9pt, fill: muted)
    [#running-title #h(1fr) #author-name]
    v(3pt)
    line(length: 100%, stroke: 0.35pt + rgb("#92999f"))
  },
  footer: context align(center, text(size: 9.5pt, counter(page).display("1"))),
)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => block(above: 1em, below: 0.65em, sticky: true)[
  #set text(size: 14pt, weight: "bold")
  #if it.numbering != none { [#counter(heading).display()#h(0.5em)] }
  #it.body
]
#show math.equation.where(block: true): set block(above: 0.79em, below: 0.79em)
#show link: set text(fill: rgb("#194560"))
#let section(en, cn) = heading(level: 1, tr(en, cn))
#let numbered(body) = {
  set math.equation(numbering: "(1)")
  body
}
#let sc = math.upright("SC")

#align(center)[
  #set par(leading: 0.51em, spacing: 0pt)
  #text(weight: "bold", size: if zh {19pt} else {18.5pt})[
    #tr[A Negative Answer to Problem 2 of \
    Erdős and Hanani on Cesàro Summability][带符号级数的 Cesàro 可和性 \
    Erdős–Hanani 问题 2 的反例]
  ]
  #v(15pt)
  #text(size: 12pt)[#author-name]#h(0.4em)#text(size: 9.5pt, fill: muted)[#tr[(pen name)][（笔名）]]
  #v(7pt)
  #text(size: 10.5pt, fill: muted)[#tr[13 December 2026][2026 年 12 月 13 日]]
]
#v(8pt)
#block(inset: (x: 4mm), above: 0.6em, below: 0.75em)[
  #set text(size: if zh {10.3pt} else {10.6pt})
  #set par(leading: if zh {0.7em} else {0.56em})
  *#tr[Abstract.][摘要]* #tr[Erdős and Hanani gave two sufficient conditions for a real series to have no Cesàro-summable choice of signs. We show that neither condition is necessary. Our example consists of positive integers $a_n ≤ sqrt(n)$ and differs from the constant sequence of ones only on triples beginning at powers of four. For every choice of signs, four Cesàro means near each triple have range greater than $1/8$.][Erdős 与 Hanani 给出了两个充分条件，保证实级数在任意符号选择下均无有限的 Cesàro 和。本文证明这两个条件均非必要。所构造的正整数序列满足 $a_n ≤ sqrt(n)$，仅在以 $4$ 的幂为起点的连续三项上取大于 $1$ 的值。对任意符号选择，每个三项块附近都有四个 Cesàro 平均，其极差大于 $1/8$。]
]
#block(inset: (x: 4mm), above: 0.55em, below: 0.6em)[
  #set text(size: 9.6pt)
  *#tr[Keywords.][关键词]* #tr[Cesàro summability, signed series, attainable sets.][Cesàro 可和性，带符号级数，可达集。]
  #h(1fr) *MSC 2020*#h(0.4em)40G05
]

#section[The question of Erdős and Hanani][Erdős 与 Hanani 的问题]

#tr[Let $a=(a_n)_(n≥1)$ be a sequence of positive real numbers. For signs $epsilon_n in {-1,1}$, put][设 $a=(a_n)_(n≥1)$ 为正实数序列。对任意符号序列 $epsilon_n in {-1,1}$，令]
$ s_m = sum_(i=1)^m epsilon_i a_i, quad
  T_m = sum_(k=1)^m s_k, quad
  sigma_m = T_m / m. $
#tr[The $C_1$-attainable set $sc(a)$ consists of all finite limits of $sigma_m$ as the signs vary. To measure the contribution of the terms surrounding $a_n$, write][当符号序列取遍所有可能时，$sigma_m$ 的一切有限极限组成 $C_1$ 可达集 $sc(a)$。为衡量 $a_n$ 周围各项的总量，记]
$ M_n (r) = sum_(k≥1, thin 0<abs(k-n)<r) a_k, quad r>0 . $

#tr[For positive real terms, Theorem 3 of Erdős and Hanani [1, p. 7, (25)] gives $sc(a)=nothing$ if some $eta>0$ and some function $f$ with $1≤f(n)≤n$ satisfy, for infinitely many $n$,][在各项均为正实数的情形下，Erdős 与 Hanani 的定理 3 [1，第 7 页，式 (25)] 表明，若存在 $eta>0$ 和函数 $1≤f(n)≤n$，使下式对无穷多个 $n$ 成立，则 $sc(a)=nothing$。]
#numbered[$ a_n - M_n (f(n)) > (eta n)/(f(n)) . $]
#tr[Their Corollary 4 [1, p. 9, (35)] gives the same conclusion if some $eta_1,eta_2>0$ satisfy, for infinitely many $n$,][原文推论 4 [1，第 9 页，式 (35)] 给出另一判据。若存在 $eta_1,eta_2>0$，使下式对无穷多个 $n$ 成立，则同样有 $sc(a)=nothing$。]
#numbered[$ a_n > (1+eta_1) M_n ((eta_2 n)/a_n) . $]
#tr[In Problem 2 [1, p. 10], they ask whether these conditions are necessary for real series.][原文第 10 页的问题 2 询问，对实级数而言，这两个条件是否也是必要的。]

#section[The counterexample][反例的构造]

*#tr[Theorem.][定理]* #tr[For each integer $j≥1$, set][对每个整数 $j≥1$，令]
$ a_(4^j) = a_(4^j+1) = a_(4^j+2) = 2^j $
#tr[and put $a_n=1$ elsewhere. Then $1≤a_n≤sqrt(n)$, both criteria fail, and $sc(a)=nothing$.][其余各项均取 $1$。则 $1≤a_n≤sqrt(n)$，上述两个判据均不成立，且 $sc(a)=nothing$。]

_#tr[Proof.][证明。]_ #tr[The triples are disjoint, and $2^j=sqrt(4^j)$ gives the bound. Each term has an adjacent term at least as large as itself. In particular, each member of a triple has an equal neighbor. Hence $M_n (r)≥a_n$ for every $r>1$.][各三项块互不相交，由 $2^j=sqrt(4^j)$ 即得所述界。每一项都有一个不小于它的相邻项，因为块内每项都有相等的邻项，块外各项均为 $1$。所以只要 $r>1$，就有 $M_n (r)≥a_n$。]

#tr[If $f(n)>1$, the left side of (1) is nonpositive. If $f(n)=1$, then (1) requires $a_n/n>eta$, whereas $a_n/n≤1/sqrt(n)→0$. Thus (1) can hold only finitely often. In (2), the radius $eta_2 n/a_n≥eta_2 sqrt(n)$ eventually exceeds one. The right side is then at least $(1+eta_1)a_n$, which rules out (2).][若 $f(n)>1$，式 (1) 左端非正。若 $f(n)=1$，则式 (1) 要求 $a_n/n>eta$，然而 $a_n/n≤1/sqrt(n)→0$。因此，式 (1) 至多对有限多个 $n$ 成立。式 (2) 中的半径 $eta_2 n/a_n≥eta_2 sqrt(n)$ 最终大于 $1$，故其右端最终严格大于 $a_n$，式 (2) 也不成立。]

#pagebreak(weak: true)
#section[Oscillation under every choice of signs][任意符号选择下的振荡]

#tr[Fix the signs. For each $j≥1$, write $N=4^j$, $A=2^j$ and $D=A/2$. The change in the partial sum across the triple is][任取一组符号。对每个 $j≥1$，记 $N=4^j$、$A=2^j$、$D=A/2$。跨过三项块时，部分和的变化量为]
$ J = s_(N+2) - s_(N-1) = A (epsilon_N + epsilon_(N+1) + epsilon_(N+2)) . $
#tr[The sum of three signs is odd, so $abs(J)≥A$. We compare the partial sums in two windows of length $D$, one on each side of the triple. Define][三个符号之和为奇数，故 $abs(J)≥A$。在三项块的两侧各取一个长度为 $D$ 的窗口，分别记其中部分和的平均值为]
$ P = 1/D sum_(r=0)^(D-1) s_(N-1-r), quad
  Q = 1/D sum_(r=0)^(D-1) s_(N+2+r) . $

#tr[For $0≤r<D$, the two partial sums paired at distance $r$ satisfy][对 $0≤r<D$，将两侧距离相同的部分和配对，得到]
#numbered[$ s_(N+2+r) - s_(N-1-r) = J + e_r, quad abs(e_r) ≤ 2r . $]
#tr[Indeed, apart from the triple, the difference contains $r$ unit terms on each side. For $j≥2$ the preceding triple ends at $N/4+2<N-D$, and the next begins at $4N>N+D+1$. For $j=1$ only $r=0$ occurs.][事实上，除了中间的三项，这一差值还包含两侧各 $r$ 个绝对值为 $1$ 的项。若 $j≥2$，前一块止于 $N/4+2<N-D$，后一块始于 $4N>N+D+1$。若 $j=1$，则只有 $r=0$。]

#tr[Since $2r≤A-2$, all differences in (3) have the sign of $J$. They therefore add without cancellation, giving][由于 $2r≤A-2$，式 (3) 中各个差值与 $J$ 同号。将它们相加，便有]
#numbered[$ D abs(Q-P) ≥ sum_(r=0)^(D-1) (A-2r) = D(A-D+1) . $]

#tr[To express the jump in terms of Cesàro means, put, for $t in {1,D+1}$,][为将这一差异写成 Cesàro 平均之间的关系，对 $t in {1,D+1}$ 定义]
$ B_t = (T_(N+t)+T_(N-t))/(2N)
      = (N+t)/(2N) sigma_(N+t) + (N-t)/(2N) sigma_(N-t) . $
#tr[As $D+1<N$, each $B_t$ is a convex combination. The two window sums give][因 $D+1<N$，每个 $B_t$ 都是两个 Cesàro 平均的凸组合。对两侧窗口求和可得]
$ D (Q-P) &= T_(N+D+1)-T_(N+1)-T_(N-1)+T_(N-D-1) \
         &= 2N (B_(D+1)-B_1) . $
#tr[By (4), $N=A^2$ and $D=A/2$, we have][由式 (4) 以及 $N=A^2$、$D=A/2$ 得]
#numbered[$ abs(B_(D+1)-B_1) ≥ (D(A-D+1))/(2N) = 1/8 + 1/(4A) . $]

#tr[Both convex combinations lie between the least and greatest of the four means with indices $N-D-1$, $N-1$, $N+1$ and $N+D+1$. Their range thus exceeds $1/8$. All four indices tend to infinity with $j$, contradicting the Cauchy criterion for convergence of $sigma_m$. Since the signs were arbitrary, $sc(a)=nothing$.][两个凸组合均介于下标为 $N-D-1$、$N-1$、$N+1$ 和 $N+D+1$ 的四个 Cesàro 平均的最小值与最大值之间。因此这四个平均的极差大于 $1/8$。四个下标均随 $j$ 趋于无穷，故 $sigma_m$ 不满足收敛的柯西准则。符号的选取是任意的，因而 $sc(a)=nothing$。]#h(1fr)$square.stroked$

_#tr[Remark.][注。]_ #tr[The example in [1, Corollary 5] satisfies (2). Here an equal neighbor prevents any large term from dominating, while the odd size of each block forces a jump for every choice of signs.][原文推论 5 的例子满足式 (2)。在本例中，相等的邻项使任何大项都无法单独占优，而每块的项数为奇数，迫使任意符号选择都产生跳跃。]

#block(breakable: false, above: 1em)[
  #set text(size: 10pt)
  #set par(leading: 0.5em, justify: false)
  *#tr[Reference][参考文献]*
  #v(4pt)
  #grid(columns: (1.9em, 1fr), [[1]], [
    P. Erdős and H. Hanani, On $C_1$-summability of series,
    _Michigan Math. J._ *9* (1962), no. 1, #box[1–14.]
    #link(doi)[doi:10.1307/mmj/1028998613].
  ])
  #v(7pt)
  #set text(size: 9.3pt, fill: muted)
  *#tr[AI disclosure.][AI 使用说明]* #tr[ChatGPT assisted with the construction, proof and initial manuscript. OpenAI Codex checked the argument against the original question, worked out the oscillation bound and prepared the English and Chinese editions.][ChatGPT 协助完成反例构造、证明和初稿。OpenAI Codex 核对了原问题与论证，推导了振荡下界，并整理了中英文稿。]
]
