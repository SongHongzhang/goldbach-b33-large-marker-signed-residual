# 零剩余类和 Gauss 立方的合并

**第 392 轮，2026-12-17。** 沿用[第 391 轮](391-cubic-twist.md)的新向量和 $b_j$。本轮给出两个奇偶投影的完整对偶形式。以下 $\bar C$ 表示模逆， $m$ 可被 $u$ 整除。

```math
K(t)=\sum_{a,b\in\mathbb F_u^\times}e_u(a+b+t/(ab)),\qquad
K_j(t)=\frac{K(t)+(-1)^j K(-t)}2.
```

写 $X=u^{-z}$， $Y_0=u^{z-1}$， $a_u=A(1,u)$， $d_m$ 为 $L_f(w,\pi^\vee)$ 的系数。令 $d_{m/u}=0$ 若 $u\nmid m$，且 $h_m=a_u d_m-d_{m/u}$。则对 $\sum_U b_j(U) A(1,U)U^{-z}$ 延拓并除以 $\epsilon_\pi C^{1/2-z}G_j(z)$ 后，得到

```math
\boxed{
 i^{-3j} uX^3\sum_{m\ge1}\frac{d_m K_j(nm\bar C)}{m^{1-z}}
 -1_{j=0} X\sum_{m\ge1}\frac{h_m}{m^{1-z}} .}
\qquad (1)
```

右边先在充分靠左的直线上理解。这里只除去公共亚纯因子。

## 平凡项的两次出现

当 $u\nmid m$ 时，展开 $\tau(\chi)^3$。三个单位的乘积须为 $\pm nm\bar C$，因为特征权为 $\chi(C)\bar\chi(nm)$。先包括平凡特征，得到 $(u-1)K_j(nm\bar C)$。平凡特征的 Gauss 和是 $-1$，故排除它还要加 $1_{j=0}$。乘上 $uX^3/(u-1)$ 和实处相位即得单位类上的贡献。奇投影可直接补齐，因为 $K(0)=1$， $K_1(0)=0$。

偶投影设 $b_u=d_u$，在非分歧处用平凡中心的 Euler 多项式

```math
P(X)=1-a_u X+b_u X^2-X^3,\qquad
P^\vee(Y_0)=1-b_u Y_0+a_u Y_0^2-Y_0^3.
```

上轮的未扭曲项令正向级数乘 $uP(X)/(u-1)-1$。对它使用普通函数方程。将对偶级数补至所有 $m$ 时，按顺序取未扭曲项、扣除平凡 Gauss 和、扣除补入的非单位。三者相对于 $L_f(1-z,\pi^\vee)$ 的总乘数为

```math
\frac{u P(X)}{u-1}-1
+\frac{uX^3}{u-1}P^\vee(Y_0)
-uX^3(1-P^\vee(Y_0))
=\frac1u-a_u X .
```

这只用 $uXY_0=1$。最后 $Y_0$ 乘级数把指标变为 $um$，故恰得 (1) 的第二项。这样即使在 $u\mid m$ 上也没有遗漏。短项比首项的导子少 $u^2$，其外层素数相位仍在。不能把它当作零。下一步把实际导子与给定水平的差异带进等式，避免旧型首系数可能为零的问题。

[GaussCube.lean](../lean/GaussCube.lean) 的 `B33.gc_project`、`B33.gc_inverse`、`B33.gc_local`、`B33.gc_hecke`、`B33.gc_shift` 核验奇偶正交后的系数、乘积方向、局部多项式消去和移位代数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GaussCube.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
