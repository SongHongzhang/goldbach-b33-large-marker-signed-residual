# 长元迹公式的符号、对角和短元

**第 365 轮，2026-12-16。** [上轮](364-window-shift.md)允许只用平凡特征。下面把[第 360 轮](360-character-window.md)的平移向量放进 [Blomer、Buttcane 与 Maga 定理 6](https://arxiv.org/pdf/1410.5106#page=6)（下称 BBM）。对共同的紧支测试函数，两个短元项可以严格消去，对角只剩截尾误差。这是迹公式中特定测试函数的纸面结果。目标权能否由这些测试函数合成仍待证。

## 正指标与指定的符号

令 $a=\sigma n$， $\sigma=\pm1$， $|k|,|l|\le K=\lfloor B^{175.98}\rfloor$。记

```math
U=n-\sigma k,\quad V_0=n+\sigma l,\qquad
(m_1,m_2)=(1,U),\quad (n_1,n_2)=(1,V_0).
```

均为正整数，且 $U/V_0$ 在 $[1/2,2]$ 内。水平取 $M$。BBM 的长元项有四种符号，其有限和写成

```math
S^{(M)}(\epsilon_2 U,\epsilon_1,1,V_0;D_1,D_2),
\qquad D_1=MV,\quad D_2=MW'.
```

按 [BBM 式 (2.12) 至 (2.16)](https://arxiv.org/pdf/1410.5106#page=7)，左侧上三角的 $(2,3),(1,2)$ 坐标对应该文的 $n_1,n_2$，右侧同样次序对应带符号的 $m_1,m_2$。再和 [Kıral 与 Nakasuji 定理 5.10 的证明](https://arxiv.org/pdf/2001.01936#page=21)对照，后者按 $(1,2),(2,3)$ 书写，左边记作 $\mathbf m$，右边记作 $\mathbf n$。在 BBM 中同时改变左侧第二指标和右侧第一指标的符号不改变有限和，见其式 (2.16) 下方的变量替换。因此可将有限和写成后者的完整和，取

```math
\mathbf m=(\epsilon_1 V_0,1),\qquad
\mathbf n=(\epsilon_2 U,1).
```

这一步用了平凡特征。所需的是

```math
\boxed{\epsilon_1=\sigma,\qquad \epsilon_2=-\sigma.}
```

此时大指标恰为 $a+l,-a+k$。小指标都为一。对任意一对符号，若暂取与 $k,l$ 无关的模数权，选择偶圆周窗，则两个平移的符号翻转不影响圆周窗。四种符号都保留精确命中，其素模因子分别为

```math
\mathcal K_u(\epsilon_2 n p/f)\,
\mathcal K_p(\epsilon_1 n u/f).
```

这是[第 353 轮](353-fine-weyl.md)的逐端计算。可见只用分母筛选无法选定符号。BBM 的实际变换还依赖指标，不能在它里面直接做这一步窗口还原。

## 短元的支集

令 $F$ 为 BBM 的光滑紧支测试函数。假设支集上的两个变量都至少为 $L\ge 2/M$，则交换变量后的 $F^*$ 也如此。固定支集时，充分大的 $M$ 自动满足此条件。

在 $\Sigma_4$ 中， $MD_2\mid D_1$， $V_0D_1=D_2^2$，故有正整数 $c$ 使

```math
D_2=V_0 Mc,\qquad D_1=V_0 M^2c^2 .
```

在 $\Sigma_5$ 中， $M\mid D_1\mid D_2$， $D_2=UD_1^2$，于是 $D_1=Mc,\ D_2=UM^2c^2$。由 BBM 式 (2.11)，两处短元变换的参数平方依次为

```math
\frac{U/V_0}{(Mc)^3},\qquad
\frac{V_0/U}{(Mc)^3}.
```

另一方面，[BBM 式 (2.4)](https://arxiv.org/pdf/1410.5106#page=4) 中若参数为 $A$ 的被积函数不为零，必有 $Ay_1,y_2\ge L$，并且

```math
L\le\frac A{y_1y_2}
 \frac{\sqrt{1+x_1^2}}{1+x_1^2+x_2^2}
\le\frac A{y_1y_2}.
```

相乘得 $A^2\ge L^3$。两处实际均至多为 $2/M^3 < L^3$，故 $\Sigma_4=\Sigma_5=0$。这不要求 $U,V_0$ 与水平互素。

## 对角的消去

对每个 $k,l$ 用同一 $F$。将迹公式乘以 $b_\alpha(k)b_\beta(l)$ 后求和。两组素数仍然不交，允许在两端先放入上轮的单位模实相位。对角要求 $U=V_0$，即 $l=-k$。其贡献为

```math
\lVert F\rVert^2\sum_{|k|\le K} b_\alpha(k)b_\beta(-k).
```

延长到全部整数时由傅里叶配对，这个和为两个圆周函数乘积的积分。两端任意两个中心的距离至少为 $1/(4Q^2)$，而各窗半径至多 $1/X$，所以积分为零。截断尾部由 $K/X\gg B^{0.05}$ 和快速衰减压到任意负幂。因而对角为 $O_C(\lVert F\rVert^2 B^{-C})$，任意 $C>0$。若两端再分别乘 $U^{i\lambda},V_0^{-i\lambda}$，对角上它们相消，结论不变。

## 实频率的位置

BBM 式 (2.11) 中两长元参数满足

```math
A_1^2=\frac{V_0 D_1}{D_2^2},\qquad
A_2^2=\frac{U D_2}{D_1^2}.
```

因此目标实相位恰好分成

```math
(V/W')^{i\tau}=
(A_1/A_2)^{2i\tau/3}
 U^{i\tau/3} V_0^{-i\tau/3}.
```

后两个因子可放在两端，不增加范数，且保持对角消去。前一因子要求长元的变换有指定的比值振荡。不能因 $U,V_0\sim n$ 就在高频相位中用 $n$ 同时替换两者。

余下是全符号长元和与谱侧的等式，带有第 360 轮的两组特定向量及 BBM 给出的积分权。还需选出目标符号，合成所需实权并控制谱侧。下一步在式 (2.5) 里直接对测试函数乘比值相位，核对变换会留下哪些振荡。另可参照 [Buttcane 的四符号 Bessel 展开定理 1](https://arxiv.org/pdf/1909.09232#page=6)，该实群展开本身没有给出这里需要的水平和谱上界。

[WeylSign.lean](../lean/WeylSign.lean) 的 `B33.wy_indices`、`B33.wy_diag`、`B33.wy_short`、`B33.wy_arg`、`B33.wy_support`、`B33.wy_gap`、`B33.wy_ratio`、`B33.wy_phase` 核验指标与对角代数、短元模数及参数、支集不等式、长元参数比与对数分离。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WeylSign.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。文献公式、有限和对照与傅里叶估计未形式化，完整命题未证。
