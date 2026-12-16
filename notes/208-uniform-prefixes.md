# 左商每个前缀在所有频率上的一致估计

**第 208 轮，2026-12-16。** [第 203 轮](203-growing-moments.md)在小分母附近得到任意幂次节省。若只要求相对段长的任意次对数节省，可以取任意频率，甚至在段内任意截短左商。以下仍用那一轮的权，保留其矩条件。

## 一致估计

固定 $A,B,J>0$。写 $L=\log(2n)$， $\eta=L^{-D}$， $I=(T,T+H]$， $H=\eta T$， $n^{0.35}\le T < T+H\le n^{0.38}$。对所有充分大的固定 $D$，取第 203 轮的 $F_{I,\theta}$。一致地有

```math
 \boxed{\displaystyle
 \sup_{\beta\in\mathbb R,\ T\le X\le T+H}
 \left|\sum_{T < t\le X} F_{I,\theta}(t)\,\mathrm e(\beta t)\right|
 \ll_{A,B,D,J} H L^{-J}.}
 \qquad (1)
```

分母的辅助分界在 $D$ 之后选。设 $a=\lfloor T\rfloor$，

```math
 f_I(\beta)=\sum_{t\in I} F_{I,\theta}(t)\mathrm e((t-a)\beta).
```

由 (1) 及一次分部求和有

```math
 \Vert f_I\Vert _\infty+H^{-1}\Vert f_I'\Vert _\infty\ll H L^{-J}.
 \qquad (2)
```

取出整数相位保证周期仍为一，导数代价仅为 $H$。注意任意 $J$ 可以要求更大的 $D$，没有声称固定 $D$ 对所有 $J$ 都行。

## 分母小的逼近

先将第 203 轮的参考权换成常数 $r=|U_I|/|B_I|\asymp1$，逐点修正对任意前缀至多花 $O(H\eta L^{2A+4})$。取 $D>J+2A+6$ 并满足原来的要求。

设 $P>0$ 是稍后选取的固定大数。若 $\beta=b/q+\gamma$， $(b,q)=1$， $q\le L^P$， $|\gamma|\le 2L^P/T$，两族均支持在单位类上。按[第 202 轮](202-local-residues.md)的素数模平均，所有模 $q$ 的非主特征在任一前缀的两族之和分别为 $O_M(TL^{-M})$， $M$ 任意。这里用的是两族自身的估计，不需要 $q\le L^A$ 的精确配平。展开 $\mathrm e(bt/q)$ 后仅余主特征，系数绝对值至多一。分部求和加入 $\mathrm e(\gamma t)$，误差损失至多固定次对数，因为特征至多 $L^P$ 个，变差为 $O(1+L^P)$。

对主特征，[第 203 轮](203-growing-moments.md)给出每个前缀上的连续密度

```math
 \rho_U(x)=D_\theta(\log_n x)/\log n,\qquad
 \rho_B(x)=\sum_{\ell}\frac1{\ell\log(x/\ell)}.
```

第二式只取 $0.03551\le\log_n\ell\le0.03554$ 的素数。积分近似误差均为 $O_M(TL^{-M})$。加振荡时仍可先取 $M$ 足够大吸收全部损失。两份连续密度在全段的振幅分别为 $O(\eta/L)$，由粗数密度的一致 Lipschitz 界与素数倒数和得到。又全段计数精确满足 $|U_I|-r|B_I|=0$。故

```math
 \sup_{x\in I}|\rho_U(x)-r\rho_B(x)|
 \ll \eta/L+TL^{-M}/H .
```

对这个差的振荡积分直接取绝对值即可。此时不再损失 $|\gamma|H$。合计得到 (1) 的这一部分。

## 其余逼近的间距

否则取狄利克雷逼近，分母上限为 $\lfloor T/L^P\rfloor$。约分后有

```math
 L^P < q\le T/L^P,\qquad |\beta-b/q|\le q^{-2}.
```

记 $d(x)$ 为到最近整数的距离。对 $R,V\ge1$ 有

```math
 \sum_{1\le j\le R}\min(V,d(j\beta)^{-1})
 \ll (RV/q+R+q)L .
 \qquad (3)
```

在每段至多 $\lfloor q/2\rfloor$ 个连续整数中，点的间距至少为 $1/(2q)$。首段还与零相隔至少这么远，故该段只花 $O(qL)$。其余每段允许一个最近点付 $V$，段数 $O(R/q)$。几何和在整数频率取长度界。

## 保留交窗的双线性估计

取倍比段 $u\asymp U$， $v\asymp V$， $UV\asymp T$。设两组系数的平方和分别至多 $UL^2,VL^2$ 的常数倍。对每个 $v$，可另限 $u$ 落在任意区间 $I_v$ 中。则相应双线性和满足

```math
 \left|\sum_{u,v:\,u\in I_v}a_u b_v\mathrm e(\beta uv)\right|^2
 \ll T^2 L^5\left(\frac1V+\frac1q+\frac1U+\frac qT\right).
 \qquad (4)
```

对 $u$ 柯西，展开另一因子。 $v=v'$ 的内和至多 $O(U)$，非零差 $j=v-v'$ 在 $I_v\cap I_{v'}$ 上至多 $O(\min(U,d(j\beta)^{-1}))$。固定差的系数绝对值之和至多 $O(VL^2)$。用 (3) 得到 (4)。

对粗合数唯一提出最大素因子 $u$，其余乘积为 $v>1$。 $u\ge P^+(v)$ 及乘积前缀只给 $I_v$，最大素因子重复也只计一次。两变量均超过 $n^{0.0355}$。参考族取 $v=\ell$ 和素数 $u$。故 (4) 对这两部分都给出所需节省。

对粗数中的单素数，用[第 16 轮](016-split-marker.md)的 Vaughan 分解，截点 $Z_0=T^{1/10}$。对 $\Lambda$ 的两项短卷积，自由变量带一或对数权，短变量 $j\le Z_0^2$ 的权绝对值至多 $1+\log j$，因 $\sum_{d\mid j}\Lambda(d)=\log j$。在 $j\asymp R$ 上，几何和与分部求和后用 (3) 取 $V=O(T/R)$，每段代价至多

```math
 O\big(L^3(T/q+R+q)\big).
```

长卷积两变量都大于 $Z_0$，权分别由一和 $\log(2T)$ 控制，仍用 (4)。高次素数幂至多花 $O(\sqrt T L^2)$，最后分部求和去掉素数的对数权。所有前缀上一致，倍比段对数目为 $O(L^2)$。取 $P>2(D+J+10)$，以上总误差为 $O(TL^{-D-J})$，证明 (1)。

下一步结合[上一轮](207-shifted-neighbours.md)的同余代表元与 (2)，对每个实际模数在任意中心删除自然长度的频率弧。仅用 (1) 逐频取绝对值仍会损失频率个数。 $S_0$ 及其它区域尚未涉及。

## 核验范围

[UniformPrefixes.lean](../lean/UniformPrefixes.lean) 核验间距、双线性预算代数、同差系数、密度相减、参数次序、加权前缀及导数所用分部求和。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UniformPrefixes.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
