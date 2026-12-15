# 多个有理数平移的交叉项不能同时很大

**第 153 轮，2026-12-16。** 在实际修正项的左模数范围内，[第 151 轮](151-one-sided.md)的逐移位证明失去余量。这里改为只对右列的乘法平移求内积，并用闭路上的分子分母乘积相等控制高次矩。得到一条允许任取一组平移的纸面估计。

## 交叉项的平方和

写 $L=\log(2n)$。把 $1\le m < n$ 分成 $m=eu$， $e=(m,n),\ Q=n/e$。在每层的单位群上作特征变换，约定 $T_{i,e}(\chi)=\sum_{u\in(\mathbb Z/Q)^\times}B_i(eu)\chi(u)$，取最小正代表。取

* $B_2$ 为第 151 轮的一份右列，含一个抵消位置，允许该轮的虚幂及区间限制。
* $B_1$ 为任意满足 $\sum_m |B_1(m)|^2\le n L^C$ 的列， $C$ 固定。特别可取[第 152 轮](152-unit-diagonal.md)的实际左列，右侧也选一份抵消权。
* $|b_{e,\chi}|\le1$，对所有平移用同一组选取。可按导子、奇偶性或单个特征选择。

对非零有理数 $s=a/b$，取最简表示 $b>0$，令 $H(s)=\max(|a|,b)$，要求 $(ab,n)=1$。写 $\chi(s)=\chi(a)\overline{\chi(b)}$，

```math
F(s)=\sum_{e\mid n,\ e < n}\frac1{\varphi(Q)}
\sum_{\chi\bmod Q} b_{e,\chi}
\overline{T_{1,e}(\chi)} T_{2,e}(\chi)\chi(s).
```

存在固定 $\kappa>0$，对任意一组不同的 $H(s)\le n^\kappa$ 的上述有理数 $\mathcal S$， $M=|\mathcal S|\ge1$，每个固定 $\epsilon,J>0$，有

```math
\boxed{\displaystyle
\sum_{s\in\mathcal S}|F(s)|^2
\ll_{\epsilon,J} n^2\left(M^\epsilon L^{C_\epsilon}+M L^{-J}\right).}
\qquad (1)
```

$C_\epsilon$ 不依赖 $J$。左右位置间固定个有理幂比较可先分离，再用二范数三角不等式合回，只增加固定次对数。取 $b_{e,\chi}=1$， $s=-1$ 对应原反射。取 $s=1$ 则是普通整数对角。事实上对任意固定 $A>0$，超过 $nL^{-A}$ 的平移仅有对数幂个，由 (1) 取 $\epsilon=1/2,\ J>2A$ 即得。此结论没有排除 $-1$ 是例外。

## 把小模系数严格置零

先不分单位层。设 $B_2(m)=\sum_{v\mid m}a(v)$，外加一个整数窗。取 $R_0=n^{0.001}$，令

```math
A(r)=\sum_{r\mid v}\frac{a(v)}v,\qquad
p(d)=d\sum_{\substack{r\le R_0\\d\mid r}}\mu(r/d) A(r),
\qquad P(m)=\sum_{d\mid m} p(d).
```

$P$ 也截在同一窗。右列的每个大位置的素因子指数至少为 $0.0065$，小模整除只看短因子。故第 151 轮的小模证明对 $r\le R_0$ 仍成立， $A(r)\ll_J L^{-J}/r$。因此 $p(d)\ll_J L^{-J}$， $\sum_m |P(m)|^2\ll_J nL^{-J}$。由单位层正交和柯西，删掉 $P$ 在每个 $F(s)$ 上都只花 $O_J(nL^{-J})$。

置 $V=B_2-P$， $a^\circ=a-p$。有限反演给出

```math
A^\circ(r)=\sum_{r\mid v}\frac{a^\circ(v)}v=0\qquad (r\le R_0),
```

因为固定 $j$ 后 $\sum_{r\mid d\mid j}\mu(j/d)=\mathbf1_{j=r}$。把所有模数乘以正整数 $t$，新的调和系数为 $A^\circ(r/(r,t))/t$，仍在相同范围内严格为零。这里保留原整数窗，只替换除数和。

## 两份右列的平移内积

在所有非零剩余类上令 $U_s V(m)=V(s^{-1}m\bmod n)$。它保持每个单位层，变换后恰乘 $\chi(s)$。对最简比值 $s=\pm c/d$， $c,d>0$， $H=H(s)\le n^{2\kappa}$，有某固定 $\delta>0$ 及固定 $C_1$ 使

```math
|\langle U_s V,V\rangle|
\ll n L^{C_1}\frac{\tau(cd)^{C_1}}H+n^{1-\delta}.
\qquad (2)
```

事实上内积按 $cm\mp dm'=jn$ 展开，共 $O(H)$ 个 $j$。仅正号比值能有 $j=0$，此时 $m=dv,\ m'=cv,\ v < n/H$，由 $|V(m)|\ll L^C\tau(m)^C$ 和约数矩即得第一项。

对 $j\ne0$，把整数变量改为 $cm,dm'$，相应的两个除数和的模数也分别乘 $c,d$。直接用[第 141 轮](141-period-reflection.md)的计数减密度证明。给出对尺度变化的核对。

1. 两个原大模数的指数仍在 $(0.55955,0.573975]$。乘子放在外组，内组仍取 $sj$ 或 $s$，这里沿用该轮的余因子和除数记号。也可把两窗分成长度至多 $n$ 的段，至多 $O(H^2)$ 对。归一到尺度 $n$ 后，窗平移量至多 $O(H)$，变换与有限阶导数只多付 $n^{O(\kappa)}$。端点平滑如原证明。
2. 与非零移位 $jn$ 的大公因子仍按其约数删去。第一频率尺度使用放大后的模数和原来的 $n$，额外指数至多 $4\kappa$。第二次完成时贝塞尔参数多出的 $|j|^{1/2}$ 至多 $O(n^\kappa)$。第 141 轮在移位指数为一时，碰撞、第二零频和非零频的相对指数上界依次为 $-0.0427,-0.278075,-0.0357875$。乘子和窗的代价均为 $O(\kappa)$ 的指数变化，跨组比较已分离。固定原证明的损失后再取足够小的 $\kappa$。
3. 若至少一列来自 $P$，每对模数用同余计数的常数误差即可，总误差至多 $n^{0.574975+O(\kappa)+o(1)}$。这里每个模数对的密度都按完整相交窗的整数点数计算。

合并上述四项的密度， $r\le R_0$ 部分严格为零。其余用 $n^{o(1)}/r$ 的调和系数界和 $\sum_{r>R_0}|c_r(jn)|/r^2\ll\tau(|jn|)/R_0$。总窗长至多 $Hn$。把 $\kappa$ 取到足够小，使所有非零 $j$ 合计仍省固定幂次，且 $\delta>2\kappa$。这就证明了 (2)。

## 从闭路乘积得到任意小的集合指数

对 $s,t\in\mathcal S$，以 $s/t=\pm c/d$ 的最简表示定义实对称非负矩阵

```math
K_{st}=\frac{\tau(cd)^{C_1}}{\max(c,d)}.
```

对每个固定正整数 $k$，展开 $\mathrm{tr}(K^{2k})$。固定起点后，各步比值至多确定一条闭路。它们的乘积为一，故分子绝对值之积与分母之积相等，记为 $D\le n^{4k\kappa}$。各分母和分子的有序分解各至多有 $\tau_{2k}(D)$ 种，其中 $\tau_l$ 为 $l$ 重除数函数。符号至多有 $2^{2k}$ 种。每步最大值的乘积至少为 $D$，所以

```math
\mathrm{tr}(K^{2k})\le
2^{2k}M\sum_{D\le n^{4k\kappa}}\frac{\tau_{2k}(D)^2\tau(D)^{4kC_1}}D
\ll_k M L^{C_k}.
```

实对称性给出算子范数至多为该迹的 $1/(2k)$ 次幂。由 (2)，平移族的 Gram 矩阵逐项取绝对值后受 $nL^{C_1}K$ 的常数倍与每项 $O(n^{1-\delta})$ 的矩阵之和控制。后者算子范数为 $O(M n^{1-\delta})=O(n)$，因为 $M\ll n^{2\kappa}$。取 $1/(2k)\le\epsilon$。

最后把固定的 $b_{e,\chi}$ 移到左列上，共轭方向按内积调整。正交保证新左列二范数不增。在平移族上用 Gram 矩阵的算子范数乘这份左列的二范数平方，就得到 (1) 第一项。恢复 $P$ 给出第二项。

## 核验范围

[DilationTrace.lean](../lean/DilationTrace.lean) 核验有限反演的矩阵合并、伸缩整除、闭路比值连乘、分子分母预算、整数对角参数及常数误差矩阵的二次型界。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DilationTrace.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计及全题尚未形式化。下一步在短输入区间上展开两份带共同截距的平移，检查能否直接删去带独立小素因子的左列。
