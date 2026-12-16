# 两端共同平移与固定差商的限制

**第 347 轮，2026-12-16。** [上轮](346-kernel-orbits.md)的共同伸缩可切成平行的等差数列。以下是纸面推导。

## 一个差商对应几条数列

记 $M=wj^3|d|,\ N=M/j$， $b$ 为平方自由 $j$ 的奇数部分。沿用 $P=M/b^2$，置 $L=Pb,\ Y=Q/L$。在一个非空轨道中取基点 $(u,p)$，先用上轮的整数支集。写

```math
p-u=jk,\quad s=p/u\bmod M,\quad s\equiv1+br\bmod b^2,
\quad g=(r,b)=(k,b).
```

最后一个等号用到 $r\equiv (j/b)k/u\bmod b$ 且 $j/b$ 为一或二。新点 $(u',p')=(u+Pl,p+Pl')$ 的充要条件是端点仍在区间中，且

```math
l'=l+bq,\qquad q\equiv rl\bmod b . \qquad (1)
```

代回去就是 $l'\equiv sl\bmod b^2$。反过来，伸缩参数唯一地等于 $l/u\bmod b^2$。因 $P$ 含 $M$ 的每个素因子且被 $j$ 整除，两端都是原单位类的元素。素数条件、与 $n$ 的互素以及两端不同仍须另外保留。

写 $l=t+bh$，则 $q\equiv rt\bmod b$。由 $|l|,|l'|\le bY$ 知 $|q|\le2Y$，而 $4Y < b$，故每个 $t\bmod b$ 至多给一个 $q$。反过来，只有 $g\mid q$ 时可解，这时恰有 $g$ 个剩余类。选一解 $t_0$，它们恰好合成

```math
u'=u+Pt_0+(L/g)m,\qquad
p'=u'+jk+Lq,\qquad m\in\mathbb Z . \qquad (2)
```

这是因为 $l$ 的所有解组成模 $b/g$ 的一个类。新差商 $k'=k+(L/j)q$ 仍满足 $(k',b)=g$，因为 $b\mid L/j$。

令 $\delta=jk/L$。对 $u'$ 取 $(Q,2Q]$ 与其平移 $-jk-Lq$ 的交集。只计 $|\delta+q| < Y$ 的 $q$，每个给出 $g(Y-|\delta+q|)+O(1)$ 个点。于是

```math
m(s,C)=Y^2+O(g^2+Y/g+1),\qquad m(s,C)\ll Y^2+gY .
```

第一式把 $(Y-|x|)_+$ 在网格 $\delta+g\mathbb Z$ 上的和乘 $g$。用梯形公式比较积分，除含三个折点的网格段外都精确，每个例外段误差至多 $O(g^2)$。取整误差另外合计。第二式用 $O(1+Y/g)$ 个网格点和每点至多 $1+gY$ 项。

## 跨轨道合并及约分

固定 $k\ne0,s,e$，两端同时平移 $\Delta$ 后仍在原剩余类且比值不变，当且仅当单位条件保留并且满足下列等价条件

```math
j\mid\Delta,\qquad M\mid(s-1)\Delta
\quad\Longleftrightarrow\quad
\frac{N}{(k,N/j)}\mid\Delta .
```

乘以单位 $u$ 后第二条变成 $N\mid k\Delta$，再写 $\Delta=jh$ 即得。跨轨道合并须重查 $(u+\Delta,M)=1$，另一端随之为单位。记 $a=\sigma\mathrm{sgn}(d)n$。两端原参数均为 $-ak/N$，分别在模 $u,p$ 下取值。约分后分母 $N/(ak,N)$ 整除上述步长，故两端模数在这一分母下各为固定单位。

对 $z=\log_B(|d|/D)$ 的每个倍比段，可以删去 $(k,N)>B^{5.2+z}$ 的点。固定 $u,d$ 后按 $v\mid N$ 数 $0 < |k|\le H$ 中 $v\mid k$ 的个数，至多 $2H/v$。用约数界、[第 338 轮](338-prime-triangle.md)的系数上界及二阶和逐项界，乘上段长除以 $D$ 的因子 $O(B^z)$，合计相对 $QH$ 花费 $B^{-5.2+o(1)}$。这一步没有删去全部 $g>Y$。

## 为什么不能逐条线求抵消

对任意固定非零差商 $k$，将允许素数上的边记为 $u\to p=u+jk$。可先沿每条边合计所有 $d$，所得复数记为 $Z_u$，也可只保留一个频率。恒有

```math
\boxed{\sup_{|\gamma|\le1}
\Re\sum_u\gamma_u\overline{\gamma_{u+jk}}Z_u
=\sum_u|Z_u|.}
```

每个顶点至多有一个前驱和一个后继。由于沿边严格单调，图是若干条不相交的链。从各起点取 $\gamma=1$，依次取 $\gamma_{u+jk}=\gamma_u Z_u/|Z_u|$，零边沿用原值，即达等号。固定 $d,s,C$ 后若 $s\notin U$，则两端所在的陪集 $C,sC$ 不交，乘以 $s$ 还是单射，整条轨道的边构成匹配，同样能达等号。

这排除了对单差商靠各边相位互消取得一致节省。单边内不同频率的抵消仍可能有效。这里用的是原二阶和，未对上轮投影余项重复套用原核。下一步把多个差商拼成矩形，检验含重复顶点的环能否从高次迹中去掉。双素数平均所需的 $B^{-5.05}$ 界仍待证。

[SharedLines.lean](../lean/SharedLines.lean) 的 `B33.sl_split`、`B33.sl_merge`、`B33.sl_back`、`B33.sl_gap`、`B33.sl_triangle`、`B33.sl_budget` 核验同余拆分、合并数列的整除关系、差商改变、区间重叠及指数换算。最后一项按 $Q/N$ 的指数计算， $j/b\le2$ 的常数不影响估计。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SharedLines.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。格点计数和带权和未形式化，完整命题未证。
