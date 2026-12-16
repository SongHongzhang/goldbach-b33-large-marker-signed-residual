# 固定比值下的小模数分布与扭转频率

**第 323 轮，2026-12-16。** [上轮](322-long-columns.md)允许删除小分数。取未截大值的行，保留整对删除，逐行删除可选。以下为纸面推导。

## 一个扭转至多留下一个短向量

令 $r=m'/m\bmod q$ 为保留的非零比值。取至多三个小模数的最小公倍数 $L$，以及两个模 $L$ 的类 $a,a'$。对固定的光滑紧支函数 $\Phi$，取负号傅里叶变换。记 $e_d(x)=\exp(2\pi\mathrm i x/d)$，则

```math
\begin{aligned}
&\sum_{\substack{m\equiv a,\ m'\equiv a'\bmod L\\m'\equiv rm\bmod q}}
 \Phi(m/M,m'/M)e_q(tm)\\ &=\frac{M^2}{q L^2}
 \sum_{\substack{h,h'\in\mathbb Z\\ h+rh'\equiv-Lt\bmod q}}
 \widehat\Phi\left(\frac{Mh}{qL},\frac{Mh'}{qL}\right)
 e_L\left(\overline q(ha+h'a')\right).
\end{aligned} \qquad (1)
```

这里 $\overline q$ 模 $L$ 取逆。用 $e_q(u(m'-rm))$ 检测等式。两次泊松的整数频率依次为 $qz-L(t-ru),qz'-Lu$。给定满足条件的 $h,h'$，第二式决定唯一的 $u\bmod q$，从而确定 $z,z'$。相位由 $z,z'$ 模 $L$ 的值给出。

置 $H_L=qL B^{0.1}/M$，只取两坐标绝对值不超过 $H_L$ 的部分。因 $qL/M$ 至多为固定幂，任意阶衰减使尾项为 $O_A(B^{-A})$，逐类、逐扭转一致。按[第 313 轮](313-primitive-rows.md)的尺度， $H_L < B^{38.2}$。若有两个解，差 $(x,y)$ 满足

```math
x+ry=0\bmod q,\qquad |xy|\le4H_L^2 < B^{79.9}.
```

任一坐标为零时另一坐标也为零，因为两者绝对值都小于 $q$。否则与整对删除矛盾。因此至多一个解。特别地， $t=0$ 时恰余原点，主项为 $M^2\widehat\Phi(0,0)/(qL^2)$。对两小模数，至多 $O(B^{54.3})$ 个扭转有短解。这里不把截大值指示放进光滑权。

## 相交的行对

展开[第 321 轮](321-gram-rows.md)的内积平方，行对为 $j,k$。固定短变量后，把大素数处的函数按 $m\bmod q$ 展为 $e_q(tm)$，对小坐标求和。若 $p\mid j$ 且 $p\nmid k$，则两列的小坐标各含一个 $T_p$，其余因子在该坐标恒定。每个这样的核均值为零，故非零项必须满足 $p\nmid h$ 且 $p\nmid h'$。交换两行也成立。因此当 $j\ne k$ 时，零扭转对交叉项只余可忽略尾部。

若 $(j,k)$ 与 $(j,u)$ 有相同扭转，把各自的 $(h/L,h'/L)$ 升到共同分母 $[j,k,u]$。两个分子对仍在该分母的短盒内。由唯一性，两个有理向量相同。这个向量的第一坐标约分后的分母，在 $j$ 以外的素因子之积恰为 $k/(k,j)$，因为小模数平方自由。固定 $j,t$，由任一有贡献的行对即可确定此积。故可能的 $k$ 至多有 $\tau(j)$ 个，若只取互素对则至多一个。

## 没有公共行时的计数

取所有行对的短盒有理向量并集 $\mathcal V$，先去重，暂不施加任何局部零点条件。则

```math
|\mathcal V|\ll J^2(1+qJ^2 B^{0.1}/M)^2\ll B^{76.3}.
```

两个不同向量模 $q$ 仍不同，因为交叉乘积差绝对值至多为 $O(qJ^4 B^{0.1}/M) < q$。对每个固定向量，与另一向量给出相同 $t$ 的 $r$ 至多有一个。因此该向量与任何不同向量碰撞的 $r$ 合计只占全体单位的 $O(B^{-8.6})$。这是逐向量的计数，没有给出一份对所有向量都适用的小例外集。

(1) 的非零扭转系数来自真实大素数核，随 $r$ 变化。只知道均匀分布或支集稀疏，仍不能从平方中删掉这些系数。下一步将两侧短和保留在一起，先估计它们在所有扭转上的总平方，再检验限制到实际支集时需要多少额外节省。

[RatioLattice.lean](../lean/RatioLattice.lean) 的 `B33.lattice_residue`、`B33.lattice_short`、`B33.lattice_unique`、`B33.lattice_slope`、`B33.lattice_scales` 核验同余消元、乘积界、短解唯一性、碰撞斜率及尺度余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioLattice.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
