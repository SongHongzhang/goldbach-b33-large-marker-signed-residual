# 把所有短频率放进同一水平的长 Weyl 和

**第 353 轮，2026-12-16。** [上轮](352-row-ratio.md)在一端合并两个和，另一端的模数仍随列改变。这里换用同时含有两个模数的 $\mathrm{SL}_3$ 长 Weyl 和。下面从已知的细分层公式推出原双素数和的精确表达。端点权原样保留，所需的上界仍待证。

## 细分层的指标顺序

记 $S(c,b;l)=\sum_{x\bmod l}^*e_l(cx+b/x)$，故 $\mathcal K_l(z)=S(1,z;l)/\sqrt l$。令

```math
N=wj^3,\qquad f=N|d|,\qquad a=\sigma\,\mathrm{sgn}(d)n,\qquad
C_1=fu,\quad C_2=fp .
```

在 [Kıral 与 Nakasuji 定理 5.10](https://arxiv.org/pdf/2001.01936#page=21) 的记号中，取

```math
\mathbf m=(a,1),\qquad \mathbf n=(-a,1),\qquad
\mathcal S_a(u,p;f)=S_{w_0}(\mathbf m,\mathbf n;u,p,f).
```

先允许 $u,p$ 为整数且大于一，要求 $(up,af)=1$，不要求 $(a,f)=1$ 或 $(u,p)=1$。该定理要求 $(p,f)=(u,f)$，这里两者都是一。辅助余数满足

```math
xy\equiv1,\qquad p+uy\equiv0\pmod f.
```

唯一解为 $y=-p/u,\ x=-u/p\bmod f$，另一分子 $u+px$ 也被 $f$ 整除。故定理给出

```math
\begin{aligned}
\mathcal S_a(u,p;f)
&=f S\left(-a,\frac{p+uy}f;u\right)
       S\left(a,\frac{u+px}f;p\right)\\ &= f\sqrt{up}\,
\mathcal K_u(-ap/f)\mathcal K_p(au/f). \qquad (1)
\end{aligned}
```

第一行的两个商为整数，更换代表元不影响对应剩余类。第二行用模逆，并在两处分别将求和单位乘以 $-a,a$。因两个小指标均为一，辅助余数的重数不随 $(a,f)$ 增加。

由[同文定理 5.4](https://arxiv.org/pdf/2001.01936#page=16)，正模数下，水平 $\Gamma_0(N)$ 的完整长元和按 $f\mid(C_1,C_2)$ 且 $N\mid f$ 分层，层内两分母是 $C_1/f,C_2/f$。因此所有 $d$ 都出现在同一水平。若 $u,p$ 是不同素数，则 $(C_1,C_2)=f$。即使如此，同一模数对在水平 $N$ 仍可能有更小的层。把整层换成完整长元和需要另外处理它们。

## 保留权与频率合计

取[第 338 轮](338-prime-triangle.md)式 (1) 的允许素数对 $u\ne p,\ u\equiv p\bmod j$，以及 $0 < |d|\le DB^{0.01}$，其中 $D=Q^2/T,\ H=Q/j$。因 $|d| < Q$，(1) 的互素条件成立。定义

```math
\mathcal G=
\sum_{u,p,d}\gamma_u\overline{\gamma_p}
\frac{|d|}{D}\widehat W\left(\frac{dT}{up}\right)
\frac{\mathcal S_a(u,p;f)}{C_1 C_2}.
```

两种符号分开时，各自的长元指标固定。由 $f=N|d|$ 与 (1) 逐项得

```math
\sum_{u,p,d}\gamma_u\overline{\gamma_p} a_{up}(d)
\mathcal K_u(-ap/f)\mathcal K_p(au/f)
=QN\,\mathcal G. \qquad (2)
```

事实上 $QN|d|/(Df\sqrt{up})=T/(Q\sqrt{up})$。故[第 337 轮](337-prime-gap-trace.md)的非对角部分只需

```math
\boxed{\Re\mathcal G\ll\frac HN B^{-5.05}.} \qquad (3)
```

按素模 Weil 界逐项估计，利用 $\widehat W$ 的衰减，得到 $O(H/N)$。在中心尺度， $N,Q,D,H$ 的指数分别为 $33,85,58,74$，所以要从 $41$ 降至 $35.95$。若逐个固定 $|d|\asymp D$，单层的平凡尺度已经只有 $H/(ND)$，中心指数为 $-17$。给每层一个常数上界再相加没有用。

## 用迹公式前还要做什么

[Blomer、Buttcane 与 Maga 定理 6](https://arxiv.org/pdf/1410.5106#page=6) 的几何侧长元项有分母 $C_1 C_2$，还含特定的积分变换及符号求和。该文[式 (2.3)](https://arxiv.org/pdf/1410.5106#page=4) 与这里的细分层记号不同。不能把 (3) 中的四个指标按书写顺序直接代入。即使先解决符号和积分变换，仍须选出所需的层与任意端点权。

有一处可用的结构。定理 5.10 证明中，乘以 $-a,a$ 的两个坐标恰是既约分数 $y_1/u,x_2/p$。其余权也可用这两个分母和两个模数表示。例如

```math
\frac{dT}{up}=\mathrm{sgn}(d)\frac{f^3T}{N C_1C_2},
\qquad f=C_1/u=C_2/p .
```

因此可检验能否先在这两个圆周坐标上插入选取分母的函数，再对两个大指标作平移。下一步核算同时排掉较小层需要多长的频带。(3) 仍是带权的几何侧问题。

[FineWeyl.lean](../lean/FineWeyl.lean) 的 `B33.fw_layer`、`B33.fw_unique`、`B33.fw_lift`、`B33.fw_inverse`、`B33.fw_change`、`B33.fw_merge`、`B33.fw_kernel`、`B33.fw_cost` 核验辅助单位、唯一性、商的同余、缩放、权与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FineWeyl.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。文献定理、有限和及解析归约未形式化，完整命题未证。
