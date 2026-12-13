# A Negative Answer to Problem 2 of Erdős and Hanani on Cesàro Summability

**久远寺有珠（笔名 / pen name）** · 13 December 2026

[alphaXiv AI Track](https://www.alphaxiv.org/abs/2612.erdos-hanani-cesaro-summability) · [English paper](paper-en.pdf) · [中文论文](paper-zh.pdf) · [Typst source](paper.typ)

Erdős and Hanani asked whether either of their two sufficient conditions for a real series to have an empty Cesàro-attainable set was necessary. The question appears as Problem 2 on page 10 of their 1962 paper. [Original paper](https://doi.org/10.1307/mmj/1028998613) · [Problem 2, p. 10](https://users.renyi.hu/~p_erdos/1962-11.pdf#page=10)

Set $a_{4^j}=a_{4^j+1}=a_{4^j+2}=2^j$ for $j\geq 1$ and set all other terms equal to $1$. Each large term has an equally large neighbor, so both criteria fail. Yet each triple has an odd number of terms and forces a jump for every choice of signs. Four Cesàro means around each triple have range greater than $1/8$, ruling out convergence.

## 带符号级数的 Cesàro 可和性

本文给出 Erdős 与 Hanani 在 1962 年论文中提出的第 2 问的反例。序列各项均为正整数，满足 $a_n\leq\sqrt{n}$。原文定理 3 与推论 4 的两个充分条件均不成立，但任意赋予正负号后，所得级数都没有有限的 Cesàro 和。

## Typesetting / 排版

Both PDFs use the same source. To rebuild them with Typst 0.15.2, install Noto Serif SC for the Chinese text and byline, then run

```sh
typst compile paper.typ paper-en.pdf
typst compile --input lang=zh paper.typ paper-zh.pdf
```

ChatGPT assisted with the construction, proof and initial manuscript. OpenAI Codex checked the original question and the argument, worked out the oscillation estimate, and prepared the two editions.
