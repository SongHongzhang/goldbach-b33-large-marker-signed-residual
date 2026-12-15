# 较远区的单侧特征矩与主特征

**第 136 轮，2026-12-16。** 取[第 130 轮](130-second-gap.md)的 $S_0$ 和[第 135 轮](135-matched-cuts.md)的 $S_1$，后者用两枚除数素数，不加第 133 轮框内的附加条件。以下逐个充分大的整数成立。写 $L=\log(2n)$。在这两项中都可以只保留导子

```math
f>n^c,\qquad 0 < c < (1-0.511475)\frac{42}{23}=0.89208913\ldots,
```

其中 $c$ 固定，代价为任意固定 $J>0$ 下的 $O_J(nL^{-J})$。非主特征的误差有固定幂次节省。这个结论只针对较远区，两侧权各不相同。

## 哪一个配对要保留

令 $A=pd,\ B=qj$。每个标记及除数的分解按原权求和，记为 $\sum^\Omega$，包含区域。取 $e\mid n,\ e < n,\ Q=n/e$，定义

```math
T_e(A,\chi)=\sum_{\substack{1\le m < Q\\ A\mid em}}\chi(m).
```

特征在非单位为零。对任一项，其高导子部分精确定义为

```math
\sum_{e\mid n,\ e < n}\frac1{\varphi(Q)}
\sum_{\substack{\chi\bmod Q\\f_\chi>n^c}}
\chi(-1)\sum^\Omega \overline{T_e(A,\chi)}T_e(B,\chi).
\qquad (1)
```

取全部特征就得到原计数。事实上解 $Ak+Bl=n$ 使 $(Ak,n)=(Bl,n)=e$，两个约化商 $Ak/e,Bl/e$ 在单位群互为相反数。反过来，两个代表均严格介于零与 $Q$ 之间，故和只能是 $Q$。分离区域以后，复权系数仍在共轭号之外。

由 $\alpha+\rho\le1.0855,\ \alpha-\rho\ge0.06255$ 得 $\rho\le0.511475$，故 $B\le n^{0.573975}$。先把单边上下限留在各侧。对非主特征用[第 60 轮](060-swap-means.md)分离区域，每次比较只付 $O(L)$ 的系数绝对和，所得虚幂只加在标记上。每一侧固定整数 $em$ 的总绝对权为 $n^{o(1)}$，因为分解数只有约数级。故每层用全部特征正交，任取子集的归一化单侧平方和至多 $Qn^{o(1)}$。由柯西， $e>n^\eta$ 的合计为 $O(n^{1-\eta+o(1)})$，这里 $\eta$ 固定且足够小。这一尾界对主特征也适用。

## 主特征保留区域与商的整数截点

以下 $e\le n^\eta,\ \eta < 0.001$，标记的全部素因子均大于 $e$。置

```math
M_Q(v)=\sum_{\substack{1\le l < Q/v\\(l,Q)=1}}1,\qquad
b=qj/(j,e).
```

于是 $T_e(B,\chi_0)=\mathbf1_{(b,Q)=1}M_Q(b)$，因为 $B\mid em$ 等价于 $b\mid m$。对固定 $v$，函数 $uM_Q(vu)$ 在每个倍比段上的上界和总变差都为 $O(Q/v)$。这是用 $M_Q$ 单调及 $M_Q(vu)\le Q/(vu)$ 直接得到的。故以下两次分部求和只损失固定次对数。

* 对 $S_0$ 固定 $p,d,q$，若 $(q,Q)>1$ 则为零。写 $g=(j,e),\ j=gu$。由平方自由性及单位条件，权为 $\mu(g)\mu(u)\mathbf1_{(u,n)=1}$。对 $n^{0.0394}/g < u\le n^{1/16}/g$ 及任意子区间，[第 95 轮](095-frequency-layers.md)用到的互素莫比乌斯调和和有任意次对数节省，下端至少为 $n^{0.0384}$。取 $v=q$，乘回阶梯，合计 $g\mid e$。
* 对 $S_1$ 固定 $p,d,t,j$，取 $v=tj/(j,e),\ u=s$，先保留 $(v,Q)=1$。因 $s$ 的每个素因子超过 $n^{0.025}$，在调和和中去掉 $(s,Q)=1$ 的代价至多 $O(L\sum_{\ell\mid Q,\ \ell>n^{0.025},\ \ell\ {\rm prime}}1/\ell)=O(n^{-0.025}L^2)$。原区域只切出有界个区间，在每段用第 135 轮式 (1)，乘回阶梯和 $\log(ts)$。此处不向 $s$ 加分离相位。

两者的右侧带权和因而均为 $O_H(Q\tau(e)L^{-H})$，任意 $H>0$。这里对标记剩余位置用调和和，对除数用 $\sum_{j\le n^{1/16}}(j,e)/j\ll\tau(e)L$。左侧只用同一倒数界，得 $O(Q\tau(e)L^{O(1)})$。除以 $\varphi(Q)$ 后按 $\sum_{e\mid n}\tau(e)^2/e\ll L^4$ 求和即可。

## 只要右侧能量省幂次

固定 $1 < f\mid Q$。按[第 94 轮](094-odd-projection.md)把右侧的上端 $bl < Q$ 在相对宽度 $n^{-\eta}$ 内光滑化，正交后的误差平方和至多 $(Qn^{-\eta}+1)n^{o(1)}$。倍比分块并分离光滑截点，取 $q\asymp X,\ j/(j,e)\asymp D,\ l\asymp K$。只保留 $XDK\ll Q$。各块归一化后为

```math
P_\chi=X^{-1/2}\sum_q a_q\chi(q),\quad
J_\chi=D^{-1/2}\sum_u b_u\chi(u),\quad
V_\chi=K^{-1/2}\sum_l V(l/K)l^{it}\widetilde\chi(l).
```

此处 $\chi$ 本原模 $f$，波浪号表示诱导至 $Q$。前两组系数已吸收与 $Q$ 互素的限制，给定 $u$ 至多有 $\tau(e)$ 个原除数。标记与除数确实独立， $S_1$ 没有附加框内比较。只有光滑截点使自由商带扭转， $|t|\le 3n^{2\eta}$。记 $\ll_\circ$ 吸收 $n^{O(\eta)+\epsilon}$。按[第 100 轮](100-conductor-moments.md)的正交矩与泊松四次矩，

```math
\sum_\chi^* |P_\chi|^4\ll_\circ f+X^2,\qquad
\sum_\chi^* |J_\chi|^{28}\ll_\circ f+D^{14},\qquad
\sum_\chi^* |V_\chi|^4\ll_\circ f .
```

先作两种比较。若把 $P,J$ 合为一组，令 $Z=XD$，则第 100 轮的 Gram 非对角六次矩至多 $\ll_\circ fZ^3+f^3$，由该轮式 (5) 的证明取三次方得到。在 $W < |V_\chi|^2\le2W$ 上有 $R\ll_\circ f/W^2$ 个特征。取门槛 $W_0=n^{0.1721925}$，小值代价 $(f+Z)W_0$，大值对角至多 $Z\sqrt f$，非对角至多 $WR^{5/6}(fZ^3+f^3)^{1/6}$。三者在 $c < 0.8278075$ 均省幂次。更直接地对合并组与自由商各用四次矩，上界为 $\ll_\circ\sqrt{(f+Z^2)f}$，可到 $c < 0.85205$。

最后分开三组。按第 94 轮的 Mellin 移线和 [Petrow–Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1)， $|V_\chi|^2\ll_\circ f^{1/3}$。在平方乘积上用 Hölder，三组份额依次为 $1/2,1/14,3/7$。最后一组用四次矩和剩余的逐点界，得到

```math
\begin{aligned}
\sum_\chi^* |P_\chi J_\chi V_\chi|^2
&\ll_\circ(f+X^2)^{1/2}(f+D^{14})^{1/14} f^{3/7+1/21}\\ &\ll_\circ n^{0.511475+\max(c,0.875)/14+10c/21}.
\end{aligned}
```

在所述范围内指数严格小于一。还原尺度只乘 $XDK/\varphi(Q)\ll_\circ1$，各层、导子与分块都只花任意小幂次。先按余量选 $\eta,\epsilon$，再将右侧与左侧全能量配对，便证明了 (1) 的截断。若 $n$ 是大奇素数的两倍，奇素数本身与其两倍的导子仍在。没有从两侧的绝对值推出高导子配对的符号。

## 核验范围

[RightConductor.lean](../lean/RightConductor.lean) 核验复权的单位群反射恒等式、长度界、六次矩预算、有限四次矩的柯西不等式与两种门槛。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RightConductor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
