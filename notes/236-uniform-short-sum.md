# 统一短商估计与长盒对角项的范围

**第 236 轮，2026-12-16。** [上一轮](235-cubic-amplifier.md)消去了大素数立方的例外。现在把短和所需的长度直接写成导子的函数。以下为纸面推导。

## 统一形式

固定 $C,\epsilon>0$。对充分大的 $f$、任意模 $f$ 的本原特征 $\chi$ 和任意区间 $I$，有

```math
 f^{7/24+\epsilon}\le K\le f,\qquad I\subset[1,CK]
 \quad\Longrightarrow\quad
 \left|\sum_{k\in I}\chi(k)\right|\ll_{C,\epsilon} K f^{-\delta}
 \qquad (1)
```

其中 $\delta=\delta(\epsilon)>0$。子区间即使很短，右侧也用 $K$ 衡量。没有推广到任意远的起点。

取 $t=\min(\epsilon/8,10^{-6})$。在三种方法中都用 $f$ 作渐近尺度。记 $p_0$ 为 $f$ 的最大素因子。

## 所有素因子都能用作步长

设 $p_0\le f^{7/24}$。按[第 231 轮](231-smooth-conductor.md)取 $H=\lfloor f^{2t}\rfloor$，分组步长上限改为 $f^{7/24}$。端点移动相对于 $K$ 至多为 $f^{2t-\epsilon}$。相邻两组的乘积超过上限，所以组数一致有界。

若对某个 $1\le v\le20$，所有 $p^v\parallel f,\ p>20$ 的素数之积至少为 $f^t$，则留一个达到该门槛的素数，或留一组乘积在 $[f^t,f^{2t}]$ 的素数，记所留乘积为 $D$。先作 $v-1$ 次步长 $D$ 的差分，再将其余因子按重数分组消去。若 $v>1$，第 231 轮式 (3) 中 $(v-2)!$ 在每个所留素数处可逆，极点阶 $v-1 < p$。若 $v=1$，用单零点的乘性版本。单素数情形的坏比例为 $O(1/D+1/H)$，多素数时 $D\le H$，按完整剩余系平均，归一化完全和平均模长为 $O(D^{-1/2+o(1)})$。余段代价 $D/K\le f^{-\epsilon}$。有界次开方后仍有固定节省。

否则重数至多二十的部分 $f_0\ll f^{400t}$，其中 $p\le20$ 的贡献有界。对 $\nu\ge21$ 有 $7\lceil\nu/4\rceil\le2\nu$。于是

```math
 M=\prod_{p^\nu\parallel f} p^{\lceil\nu/4\rceil}
 \ll f^{2/7+400t},\qquad
 D=f/(f,M^3)\gg f^{1/7-1200t}.
```

这里 $2/7+400t < 7/24$， $D\gg f^{1/8}$ 且 $D\mid M$。三次步长 $M$ 的差分只留逆立方相位。第 231 轮的整系数恒等式也适用于二和三。合并频率时 $g=(2h_1 h_2,D)\le2H^2$，故 $H < D/g$，第三个移位平均产生 $H^{-1/2}f^{o(1)}$ 的界，余段至多 $M/K$。

## 最大素因子的重数至多为二

以下均设 $p_0>f^{7/24}$。若其重数至多为二，按[第 232 轮](232-shared-multiplier.md)令

```math
 P=\prod_{\substack{p^v\parallel f,\ v\le2\\p>f^{0.005}}}p^v,
 \qquad R=f/P,\qquad \alpha=\log_f P\in(7/24,1].
```

设 $\mu=0.34-\alpha/3$，取 $A,H,B$ 分别为 $f^{\alpha/3-0.06}, f^{0.002}, f^{0.0005}$ 的整数下取整。每个 $p\mid R$ 满足 $p\le f^{0.005}$ 或 $p^3\le R$。由于 $\mu\ge1/150$ 且 $\mu>(1-\alpha)/3$，可分为有界组 $M_i\le f^\mu$，允许零组。参数满足

```math
 M_i A H\le f^{0.282},\qquad
 A f^{0.001} B\le f^{1649/6000},\qquad
 AK/\sqrt P\gg f^{0.065+\epsilon}.
```

对所有组共用乘子 $a\le A,\ (a,f)=1$。消去 $R$ 后逐项展开禁点。公差 $d>f^{0.001}$ 时用 $O(K/d+1)$。对其余每个 $d$，在取矩前剔除移位相撞的情形，比例 $O(B/H)$，因为 $p\mid P$ 时 $p>H>B$ 且 $p\nmid d$。公差选择与禁点组合共有 $f^{o(1)}$ 种。

对合格者，按该轮式 (4) 作乘子换元，取 $l=3000$。有 $B^l\gg f^{3/2}$，故所需平均的 $2l$ 次方至多

```math
 f^{o(1)}\left(\frac1{AK}+\frac1P\right)
 \left(\frac{P}{B^l}+\sqrt P\right)\ll f^{-0.065+o(1)} .
```

原碰撞界允许 $AK>P$。两种移位预算均小于 $K$ 一个固定幂次，故还原差分仍得 (1)。

## 最后只剩三次

由 $p_0^4>f$，剩余情形为 $f=p^3r$， $p=p_0$， $(p,r)=1$。有

```math
 \sqrt p\,r=f/p^{5/2} < f^{13/48},
 \qquad p^{7/8}r^{1/4}=(f\sqrt p)^{1/4}\le f^{7/24}.
```

在第 235 轮式 (2) 中令 $n=Q=f$，参数取 $t$ 即可。纯素数立方使第二个上界取等。这说明本次参数为何在这里结束，未证明这是短和的最佳指数。

## 回到原题

按[第 228 轮](228-conductor-split.md)的归一化，自由商为 $V_\chi$。若 $X\ll n^{35/48}$， $XK\ll n$， $K\ll n^{2/7}$，则对每个固定 $0 < c < 13/14$、每个 $1 < f\le n^c$ 有

```math
 X|V_\chi|^2\ll n^{1-\sigma}\qquad (\sigma>0).
```

对 $f\le n^{4/5}$，由[第 100 轮](100-conductor-moments.md)式 (2)，指数至多 $239/240$ 加任意小量。其余令 $u=(13/48-7c/24)/4>0$。若 $K < n^{13/48-u}$，用长度界。否则对模 $Q$ 上的诱导条件作容斥。公差 $d>n^u$ 时，支集非空才需估计，此时项数为 $O(K/d)$。当 $d\le n^u$ 时，

```math
 f^{7/24+2u}\le n^{7c/24+2u}\le K/d < f .
```

用 (1) 并分部求和，令虚幂的频率损失小于节省。约数个容斥项合计仍有固定余量。

这只处理长盒对角项。第 235 轮整体能量的范围暂时仍为 $c < 6/7$。下一步检验中盒中标记与约化除数能否分开用矩，特别是 $X=f^{2/3}$、 $K=\sqrt f$ 附近。

## 核验范围

[UniformShortSum.lean](../lean/UniformShortSum.lean) 核验分支覆盖、向上取整、差分与完全矩的指数、立方端点和容斥后的长度预算。解析估计和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UniformShortSum.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
