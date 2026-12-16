# 素数立方上的驻点与重根计数门槛

**第 230 轮，2026-12-16。** 单看导子 $f=p^3$。[第 229 轮](229-conductor-layers.md)逐个模 $p$ 的根都付了 $p^2$。单根实际只需 $p^{3/2}$。以下给出重根的精确存活条件，并检查这一点对[第 228 轮](228-conductor-split.md)长盒中 $XW$ 的影响。推导在纸面上进行。

## 两次提升

设 $l\ge4$ 固定， $p>2l$ 为素数， $\chi$ 本原模 $p^3$， $1\le B < p$。展开

```math
 M=\sum_{y\bmod p^3}\left|\sum_{v=1}^B\chi(y+v)\right|^{2l}.
```

对元组 $\mathbf v$ 记前半的符号为 $1$，后半为 $-1$，分别用 $\varepsilon_i$ 表示。只考虑所有 $x+v_i$ 都非零模 $p$ 的 $x$，其余类贡献为零。置

```math
 C(x)=\prod_i\chi(x+v_i)^{\varepsilon_i},\qquad
 R(x)=\sum_i\frac{\varepsilon_i}{x+v_i},\qquad
 R'(x)=-\sum_i\frac{\varepsilon_i}{(x+v_i)^2}.
```

写 $\mathrm e_m(a)=\exp(2\pi\mathrm i a/m)$，分母互素的有理数按模取逆。存在 $p\nmid c$ 使

```math
 \chi(1+pa)=\mathrm e_{p^2}\left(c(a-pa^2/2)\right).
```

事实上 $a\mapsto a-pa^2/2$ 把运算 $a+b+pab$ 变为模 $p^2$ 加法，两像之差是原差乘一个单位，故为同构。若 $p\mid c$，特征在 $1+p^2\mathbb Z$ 上平凡，违反本原性。

固定模 $p$ 的一个代表元 $x$，置 $y=x+p(u+pv)$， $u,v$ 各跑遍模 $p$。则

```math
 \frac{C(y)}{C(x)}=
 \mathrm e_{p^2}\left(c\left[(u+pv)R(x)+p u^2 R'(x)/2\right]\right).
```

先求 $v$ 和，只有 $R(x)\equiv0\bmod p$ 时保留。写 $r=R(x)/p\bmod p$，这个类的贡献为

```math
 p C(x)\sum_{u\bmod p}\mathrm e_p\left(c(ru+u^2R'(x)/2)\right).
 \qquad (1)
```

- 单根时，内和取绝对值平方，换成两指标之差 $h$ 和其中一个指标 $u$。对 $u$ 正交仅留下 $c h R'(x)=0$，即 $h=0$，故 (1) 的模为 $p^{3/2}$。
- 重根时，只有 $R(x)\equiv0\bmod p^2$ 才贡献 $p^2 C(x)$，否则贡献为零。条件与代表元无关，因为 $R(x+pz)\equiv R(x)+pzR'(x)\bmod p^2$。此时 $C(x)$ 也在整类上恒定。

## 能直接数到哪一步

前后两半多重集相同的元组有 $O_l(B^l)$ 个。其余先在 $R$ 中合并相同的平移；有一个非零留数，因 $p>2l$ 仍然非零。故分子非零，每个元组的根数为 $O_l(1)$。原分母中的禁点始终不恢复。

记 $T$ 为非相消元组中有存活重根的元组数。先证 $T\ll_l B^{2l-1}$。留最后一个平移 $v$，符号 $\varepsilon$，其余之和为 $F$。重根要求

```math
 F'(x)-\varepsilon F(x)^2=0,\qquad
 (x+v)^{-1}=-\varepsilon F(x)\ne0.
```

若第一式不是恒等式，只有有界个 $x$，每个至多给一个 $v$。若恒等，逐个极点比较二阶项，非零留数 $m$ 必须满足 $-m=\varepsilon m^2$，所以 $m=-\varepsilon$。所有留数的整数和为 $-\varepsilon$，故仅有一个极点。第二式便要求最后一个平移恰好消去它，已被排除。

若留一正一负两个互异平移 $u,v$，把其余之和重新记为 $F$，置 $a=(x+u)^{-1}, b=(x+v)^{-1}$。两道模 $p$ 方程等价于

```math
 a-b=-F(x),\qquad a+b=-F'(x)/F(x).
```

这给出一条有理参数曲线，还要附加模 $p^2$ 的条件。若 $u=v$，可删掉这一对，再对余下的非相消元组用上一段，合计 $O_l(B^{2l-2})$。这也说明仅靠有界纤维的计数还未利用小盒内两坐标的共同限制。

## 从最短商长度倒推

假设 $T\ll_l B^{2l-1-\gamma}$。目前上段只给出 $\gamma=0$。则

```math
 M\ll_l p^3 B^l+p^{3/2}B^{2l}+p^2 B^{2l-1-\gamma}.
```

在上一轮的平移中，令 $B=\lfloor p^\beta\rfloor$， $L=p^k$，平移乘子上限取 $\lfloor Lp^{-\tau}/B\rfloor$。这里 $0 < \beta < k$， $\tau$ 固定且充分小， $L^2 < p^3$，光滑权的变差损失小于平移余量。除平移误差外，相对界的 $2l$ 次方至多为 $p^{\tau+o(1)}M/(B^{2l-1}L^2)$。故逐项取严格节省的条件是

```math
 (l-1)\beta>3-2k,\qquad \beta < 2k-3/2,\qquad \gamma\beta>2-2k .
```

在 $k=1$ 时， $l=4,\ \beta=9/25$ 使前两项严格过关，第三项恰须 $\gamma>0$。这解释了只计一次降维的限制。

取 $f=n^{6/7}$，最短临界商 $L=n^{13/48}$ 对应 $k=91/96$。此处需 $\beta < 19/48$ 且 $\gamma\beta>5/48$。因而若可在接近 $19/48$ 的左邻域取固定 $\gamma>5/19$，用 $l=4$ 就能在此处留出余量。若只求全部固定 $c < 6/7$，端点可以用极限余量处理。严格余量还要留给容斥和平滑。以上是此逐项放大的预算，不能倒推为原命题的必要条件。第 229 轮的可删导子范围仍然有效。

## 核验范围

[CubicLift.lean](../lean/CubicLift.lean) 核验主单位的同余、换代表元、二层展开、平方差、双变量消元与三项指数。特征正交、计数、解析估计和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicLift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
