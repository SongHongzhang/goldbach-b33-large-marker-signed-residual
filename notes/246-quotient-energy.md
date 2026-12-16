# 按单位群的核分组，估计降模后的能量

**第 246 轮，2026-12-16。** [短整数方向](245-rational-directions.md)的补集在素数模时只剩一种短关系。合数模有两个额外问题。Ramanujan 和还检测较小的约数，叉积的公因子也会使单位比值只能在较小模数上确定。本轮给出处理这两种损失的能量估计。

## 特征组和结论

使用[第 243 轮](243-three-ratios.md)实际选段后的大值组。模 $q$ 的本原特征组 $W$ 有 $R=q^{9/13+o(1)}$ 个元素。在同一组模长至多 $q^{o(1)}$ 的系数上，每个特征的和至少有模长 $V=q^{7/13+o(1)}$，指标在 $(X,2X]$ 内， $X=q^{10/13+o(1)}$。令

```math
 Z(b)=\frac{\sum_{\chi\in W}\chi(b)}{\sqrt{\varphi(q)R}},\qquad
 B=q^{4/13},\quad M=q^{m+o(1)},\quad 2/13 < m < 5/26 .
```

对每个 $d\mid q$，写 $U_d$ 为单位群， $K=\ker(U_q\to U_d)$， $k=|K|=\varphi(q)/\varphi(d)$， $J=\min(q/d,q^{1/39})$。约化满射由中国剩余定理得到。记 $A\lesssim C$ 表示 $A\le q^{o(1)}C$。以下界对所有约数一致。

取上一轮的三个光滑变换的乘积记为 $w_{rst}$。定义

```math
 T_d=\frac dq\sum_{b,c\in U_q}Z(b)Z(c/b)Z(1/c)
 \sum_{rst\ne0}w_{rst}\mathbf1_{rb+sc+t\equiv0\bmod d}.
```

于是上一轮的全核等于 $\sum_{d\mid q}\mu(q/d)T_d$。有

```math
 \boxed{|T_d|\lesssim M^3 q^{-1/2}+\frac{M^2}{BJ}.}
 \qquad (1)
```

特别地，所有 $d\le q^{1-\epsilon}$ 合计都有幂次节省， $\epsilon>0$ 固定。另一条结论是对任意 $A\subset U_d$，

```math
 \boxed{\sum_{b\in U_q,\ b\bmod d\in A}|Z(b)|^2
 \lesssim \frac{\sqrt{|A|}}B\frac{q/d}{J}.}
 \qquad (2)
```

当 $q/d\le q^{1/39}$，在右侧只需用底层集合大小，完全不必为每个底层点的 $k$ 个提升多付平方根因子。

## 在原模数使用大值

按在 $K$ 上的限制将 $W$ 分为非空组 $W_i$。组数至多 $k$。令 $R_i=|W_i|$， $E_i$ 为组内满足 $\chi_1\chi_2=\chi_3\chi_4$ 的四元组数。每组取一名代表 $\xi_i$，则本组特征均唯一写成 $\xi_i\psi$，其中 $\psi$ 来自 $U_d$。把代表乘进系数，在模 $d$ 的全部特征上作二次矩。每个剩余类至多 $1+X/d$ 个指标，因此

```math
 R_i V^2\lesssim(d+X)X,\qquad
 R_i\lesssim q^{9/13}/\min(q/d,q^{3/13}).
```

接下来回到原模 $q$，保留 $W_i$ 中特征的本原性，使用[第 242 轮的原长能量估计](242-two-lengths.md)。令 $s=\log_q R_i$， $v=\log_q J$。有 $s\le9/13-v+o(1)$。若该轮所列 [Chen、Gupta、Li 命题 10.2](https://arxiv.org/pdf/2507.08296v2#page=40) 的附加条件失败，直接有 $E_i < q^4 R_i^5/X^8$。若成立，得到

```math
 E_i\lesssim R_i q^{12/13}
       +R_i^{21/8}q^{1/4-4/13}+R_i^3q^{-4/13}.
```

合起来给出

```math
 E_i\lesssim R_i q^{14/13}J^{-2},\qquad
 \sum_i E_i\lesssim R q^{14/13}J^{-2}.
 \qquad (3)
```

中间项除以 $R_i$ 后，指数至多 $111/104-13v/8+o(1)$。它不超过 $14/13-2v+o(1)$ 恰需 $v\le1/39$。其余项均在此范围内成立。若先把每个 $\psi$ 当成本原模 $d$ 特征，这一步就没有依据。

## 提升后的平方质量

在 $U_d$ 上写

```math
 Z_i(a)=\frac1{\sqrt{\varphi(d)R_i}}
 \sum_{\xi_i\psi\in W_i}\psi(a).
```

组内代表在四特征等式中消去，所以 $\sum |Z_i|^2=1$， $\sum |Z_i|^4=E_i/(\varphi(d)R_i^2)$。对 $a$ 的全部提升求和，核上的正交给出

```math
 \sum_{b\bmod d=a}|Z(b)|^2=\sum_i\frac{R_i}{R}|Z_i(a)|^2.
```

对 $a\in A$ 加总，先用四次矩，再对组号用柯西，得到

```math
 \frac{\sqrt{|A|}}{R\sqrt{\varphi(d)}}\sum_i\sqrt{E_i}
 \le\frac{\sqrt{|A|}}{R\sqrt{\varphi(d)}}\sqrt{k\sum_i E_i}
 \lesssim \frac{\sqrt{|A|}}{B}\frac{q/d}{J}.
```

这证明了 (2)。

## 三次核中只留同一组

固定 $b,c$ 在模 $d$ 下的像 $a,a'$，将它们各自在 $U_q$ 中的所有提升相加。两次正交分别迫使第一和第二、第二和第三个特征在 $K$ 上相同。三个代表的乘积相消，得到

```math
 \sum_{\substack{b\bmod d=a\\c\bmod d=a'}}
 Z(b)Z(c/b)Z(1/c)=
 k^{1/2}\sum_i(R_i/R)^{3/2} Z_i(a)Z_i(a'/a)Z_i(1/a').
```

对任一 $Z_i$，模 $d$ 上的三非零频同余核取绝对值后至多

```math
 q^{o(1)}\left(M^3 d^{-1/2}
 +M^2\sqrt{\frac{E_i}{\varphi(d)R_i^2}}\right).
```

为说明该界，先如前截频，再按三边模长分层，小于 $q^{-10}$ 的部分可由平凡计数忽略。设层大小为 $A_1,A_2\le A_3$，模长依次约为 $u_1,u_2,u_3$。用第 243 轮式 (4)，其中模数换为 $d$，同余指示由公因子核控制。均匀项由二次矩及 $A_1 A_2/A_3\le d$ 得到。另一项在前两条边上用四次矩，第三条边用二次矩，得到

```math
 (A_1 A_2)^{1/2}u_1u_2u_3
 \ll\left(\sum |Z_i|^4\right)^{1/2}
 \frac{(A_1 A_2)^{1/4}}{A_3^{1/2}} .
```

这一估计不要求降模后的特征仍为本原特征，也不要求 $M < d$。

乘回 $d/q\lesssim k^{-1}$ 和上面的核正交因子，均匀项至多为 $M^3 q^{-1/2+o(1)}$。其余项合计至多

```math
 q^{o(1)}\frac{M^2}{\sqrt{\varphi(q)}R^{3/2}}
 \sum_i\sqrt{R_i E_i}
 \lesssim \frac{M^2}{BJ},
```

最后用了 (3)。这证明了 (1)。

## 下一项检验

尚需处理 $d=q^{1-o(1)}$ 的同余。若短关系有两个独立方向，叉积的三个坐标有公因子，约去它以后可能只能在 $d$ 的一个约数上恢复单位比值。式 (2) 适合检查这些短分数在原模数上能占多少平方质量。若约去的部分只有 $q^{o(1)}$，还需要保留提升之间的相位。

## 核验范围

[QuotientEnergy.lean](../lean/QuotientEnergy.lean) 核验分层界、组大小和能量的指数、降模与提升的指数以及有限组求和界。特征正交的应用、文献估计、三次核和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuotientEnergy.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
