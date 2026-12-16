# 给非零频安排可选择的乘积因子

**第 310 轮，2026-12-16。** [上轮](309-dilated-bands.md)用约 $q/M$ 的素数伸缩，得到一整段长度为 $q$ 的平方。现在允许伸缩因子由多个独立整数相乘，也允许外长超过 $q$。对这个平方做泊松求和，伸缩因子只进入频率的乘积和互素条件。以下为纸面推导。

## 可选的充分条件

沿用[第 308 轮](308-shift-average.md)的窗口与[第 307 轮](307-clean-kernel.md)的延拓核。固定 $b=\pm n/w$，写

```math
f_{j,b}(x)=\sum_l V(l)U_{qj}(b;l,x),\qquad
Y=(qJ^2)^2/M .
```

每对 $j,k$ 记 $g=(j,k), L=[j,k], D=qL$，定义

```math
C_{jk}(s)=\sum_{x\bmod D}f_{j,b}(x)\overline{f_{k,b}(x)} e_D(sx).
```

取固定个数 $r\ge1$ 的独立整数 $p_i$，分别在 $[T_i,2T_i)$ 上均匀选取，**不要求为素数**。假设某个固定 $\kappa>0$ 满足

```math
T_i\ge B^\kappa,\qquad T=\prod_i T_i\le B^{10.9}.
```

写 $P=\prod_i p_i,\ X=MT,\ H_{jk}=D/X$。取固定非负光滑紧支权 $\Psi$，在所有可能的 $Pm/X$ 上至少为一，这里 $m/M$ 限于原权 $W$ 的支集。对任意 $|\beta_j|\le1$，若有统一的 $\delta>0$ 使

```math
\boxed{
\left|\sum_{j\ne k}\frac{\beta_j\overline{\beta_k}}{H_{jk}}
\sum_{h\ne0}\widehat\Psi(h/H_{jk})
\,\mathbb E\left[\mathbf1_{(P,jk)=1} C_{jk}(Ph)\right]\right|
\ll Y B^{-\delta},
} \qquad (1)
```

则第 307 轮式 (4) 成立。只需找到一种可用的分解和一种上界权。 $T$ 接近 $B^{10.9}$ 且 $g=1$ 时，中心尺度上 $H_{jk}$ 约为 $B^{16.1}$，原来的频率长度约为 $B^{27}$。例如可要求两个额外变量各长 $B^{5.45}$。式 (1) 仍待证。

## 每个小模数单独校正

令 $\rho_j=\mathbb P((P,j)=1)$。对每个区间，容斥给出可用比例

```math
\frac{\varphi(j)}j+O\left(\frac{\tau(j)}{T_i}\right).
```

第一项至少为 $1/\tau(j)$，误差更小，故独立性给出 $\rho_j^{-1}\le n^{o(1)}$。置 $\beta_j=\gamma_j/\rho_j$，可把这点统一损失吸收到 (1) 的幂次节省里。由 $q>P$ 及延拓核的定义，

```math
\sum_j\gamma_j f_{j,b}(m)
=\mathbb E\sum_{(j,P)=1}\beta_j f_{j,b/P}(Pm).
```

这是逐行恒等式，在乘积有重复表示时仍按原来的元组取平均。对期望用柯西，再放入所有整数 $t$，所需的加权平方至多为固定常数乘

```math
\mathbb E\sum_t \Psi(t/X)
\left|\sum_{(j,P)=1}\beta_j f_{j,b/P}(t)\right|^2 . \qquad (2)
```

从 $Pm$ 扩充到全部 $t$ 用到非负性。因此 (1) 是充分条件。

## 对角项为何允许更长的伸缩

第 307 轮式 (3) 对外长 $X$ 同样适用。所有 $j=k$ 项合计

```math
\ll n^{o(1)} J(XN+N^2\sqrt{qJ}).
```

除以 $Y$，第一项的中心指数为 $\log_B T-11$，第二项为 $-11$。允许各参数的指数偏差 $0.002$ 后仍分别至多为 $-0.08,-10.97$，这里先不计 $o(1)$。因此不必把 $X$ 固定在 $q$ 上。只凭这个估计也不能直接取 $T=B^{11}$。

## 频率的符号与重数

在 (2) 中固定 $(P,jk)=1$ 的一对。对 $t$ 模 $D$ 泊松，完整和中令 $t=Px\bmod D$。这是置换，原相位 $e_D(ht)$ 变成 $e_D(Phx)$，两边的核同时回到参数 $b$。于是所得恰是 (1) 中相应的项，包括尚未去掉的 $h=0$。当 $j\ne k$，有某个素数只在一侧出现，由第 307 轮式 (1)，该处零频为零。更一般地，只有 $(h,jk/g^2)=1$ 时才可能非零。这就证明了开头的蕴涵。

也可从[上轮的平移差](309-dilated-bands.md)核对符号。记 $A_j(u)$ 为 $f_{j,b}$ 的模 $qj$ 正号完整变换， $j=gj_1,k=gk_1$。则

```math
C_{jk}(s)=\frac1{qg}
 \sum_{\substack{u\bmod qj,\,v\bmod qk\\ k_1u-j_1v\equiv s\bmod D}}
 A_j(u)\overline{A_k(v)} .
```

反演时第一边带负号，故左边为 $k_1u-j_1v$。取任一整数特解 $(u_0,v_0)$，存在性来自 $(j_1,k_1)=1$。其余解恰为 $(u_0+j_1z,v_0+k_1z)$， $z\bmod qg$。确实这个平移的周期为 $qg$，同余映射满射，每个纤维也恰有 $qg$ 个元素。若用上轮的整数代表，固定 $k_1u-j_1v$ 后再按 $z\bmod g$ 分组，每组剩余的共同整数平移给出

```math
\sum_{a\in\mathbb Z}\phi(u/j+a)\overline{\phi(v/k+a)}
=\int_{\mathbb R}\phi(x)\overline{\phi(x+v/k-u/j)}\,dx .
```

这是因为乘积的傅里叶变换支于 $(-2/3,2/3)$，泊松只余常数项。取 $\Psi=|\Phi|^2$，右边是 $\widehat\Psi(v/k-u/j)$，这里选实偶 $\Phi$ 使 $\Psi$ 为偶函数。这对应上轮的 $X=q$。共同平移只给权，不能额外索取抵消。

## 乘积权究竟有多大

固定 $j,k$，简写 $H=H_{jk}$。将 (1) 中的系数按 $s=Ph\ne0$ 合并为

```math
\lambda_{jk}(s)=\frac1H\,
\mathbb E\left[\mathbf1_{(P,jk)=1}\mathbf1_{P\mid s}
\widehat\Psi(s/(PH))\right].
```

全体 $s$ 的绝对和为 $O(1)$，因为 $H\ge B^{5.09}$。对 $0 < |s|\le n^2$，每个 $p_i$ 必须是 $|s|$ 的约数，元组总数为 $\asymp T$。故对任意固定 $A>0$，

```math
|\lambda_{jk}(s)|\ll_A
\frac{n^{o(1)}}{TH}(1+|s|/(TH))^{-A},
\qquad TH=D/M .
```

更远的尾部可直接用快速衰减。单看长度和逐项上界，仍是原来的频率尺度。即使用完整相关的平方根界，中心仍差 $B^{5.5}$。新增的可用信息是能预先指定若干个独立的乘积因子，并把 $P$ 的平均留在相关内部。下一步检验这种指定能否强迫额外的抵消，先算不同分解给出的权的二阶矩与共同频率。

[ProductFrequency.lean](../lean/ProductFrequency.lean) 的 `B33.product_recover`、`B33.product_jensen`、`B33.product_twist`、`B33.product_gap`、`B33.product_support`、`B33.product_window` 核验有限平均恢复、复数平方不等式、频率换元、支集和指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductFrequency.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，(1) 和完整命题均未证。
