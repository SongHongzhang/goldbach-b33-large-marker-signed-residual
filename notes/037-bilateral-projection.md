# 双侧投影与中心化的素数标记

**第 37 轮，2026-12-14。** [第 9 轮](009-balanced-cutoff.md)同时硬截去两边的小模数会留下线性主项。这里改用[第 36 轮](036-multiple-projection.md)的投影，证明两侧可以独立调整低分母上的权，相关只改变任意次对数小量。这是逐个整数的纸面结论。

## 允许独立选择的权

令 $L=\log(2n)$， $B=\lfloor n^{1/3}\rfloor$， $U=\lfloor n^{1/16}\rfloor$， $X=n^{7/16}$。 $I,I'$ 是 $(X,n/(B+1)]$ 内的任意区间。以下 $p$ 为素数， $c_v$ 为 Ramanujan 和，定义

```math
C(m)=\sum_{d\mid m,\ d\le U}\mu(d),\quad
S_v=\sum_{v\mid d,\ d\le U}\frac{\mu(d)}d,\quad
P_I(m)=\sum_{\substack{p\in I,\ p\mid m\\pB < m}}(\log p)C(m/p).
```

给定 $A,K>0$，取足够大的 $H=H(A,K)$， $D=\lfloor\sqrt n/L^H\rfloor$。每个 $p,v$ 可以选实权 $\theta_{p,v}(m)$，在 $1\le m < n$ 上的绝对上界与总变差之和至多 $L^K$，且 $pv>D$ 时恒为零。置

```math
R_{I,\theta}(m)=\sum_{\substack{p\in I\\pB < m}}
(\log p)\left(\mathbf1_{p\mid m}-\frac1p\right)
\sum_{v\le U}(1-\theta_{p,v}(m))S_v c_v(m).
```

以 $\ast$ 表示和为 $n$ 的加性卷积。两侧的权可以不同，可以随 $n$ 选择。则

```math
(P_I\ast P_{I'})(n)=(R_{I,\theta}\ast R_{I',\theta'})(n)
+O_{A,K}(nL^{-A}).
\qquad (1)
```

取 $\theta_{p,v}=\mathbf1_{pv\le D}$ 就只留 $pv>D$。取 $\theta=0$ 则得到更简单的

```math
R_{I,0}(m)=C(m)\sum_{\substack{p\in I\\pB < m}}
(\log p)\left(\mathbf1_{p\mid m}-\frac1p\right).
\qquad (2)
```

这两个函数逐点未必相等。当 $p>D$ 时，两式中该标记的内和总是 $C(m)$。即使 $p$ 不整除 $m$ 也保留 $-1/p$，两式统一使用严格截点 $pB < m$。

## 精确分解

由 $\sum_{v\mid d} c_v(m)=d\mathbf1_{d\mid m}$，有 $C(m)=\sum_{v\le U} S_v c_v(m)$。若 $p\mid m$，因 $p>U$ 有 $C(m/p)=C(m)$。又 $c_p(m)/p=\mathbf1_{p\mid m}-1/p$，且 $c_{pv}=c_pc_v$。因此 $G=P_I-R_{I,\theta}$ 满足

```math
G(m)=\sum_{r\le D} s_r(m)c_r(m),\quad
s_r(m)=
\begin{cases}
S_r \displaystyle\sum_{p\in I,\ pB < m}\frac{\log p}{p}, & r\le U,\\ \displaystyle\mathbf1_{pB < m}\frac{\log p}{p}\theta_{p,v}(m)S_v,
 & r=pv,\ p\in I,\ v\le U,\\ 0,&\text{其他情形}.
\end{cases}
\qquad (3)
```

第二行分解唯一，因为两个不同的大素数不可能各自整除对方的短因子。记绝对上界与总变差之和为 $\mathrm{BV}$。由  $\lvert S_v\rvert\le(1+\log U)/v$ 得 $\mathrm{BV}(s_r)\ll L^{K+4}/r$。按第 36 轮式 (3)、(4) 置

```math
\beta_e(m)=e\sum_{e\mid r,\ r\le D}\mu(r/e)s_r(m),\qquad
G(m)=\sum_{e\mid m,\ e\le D}\beta_e(m),\qquad
\sum_{r\mid e,\ e\le D}\frac{\beta_e(m)}e=s_r(m)
\quad(1\le r\le D).
```

有 $\mathrm{BV}(\beta_e)\ll L^{K+5}$。以撇号表示另一侧的量。第 36 轮式 (2) 给出 $G\ast P_{I'},P_I\ast G'\ll_{A,K}nL^{-A}$。这一步在对侧保留了完整的商权。

## 两份投影之间的相关

固定 $e,f\le D$，记 $g=(e,f)$。条件 $e\mid m,f\mid n-m$ 在 $g\mid n$ 时给出模 $ef/g$ 的一个类，否则无解。因此任一整数前缀的计数与密度 $g\mathbf1_{g\mid n}/(ef)$ 乘以前缀长度之差至多一。对两个系数的乘积作分部求和，每对误差至多为常数乘 $L^{2K+10}$。

将密度中的分子写成 $\sum_{r\mid g}c_r(n)$，对两边分别用倍数反演，得到

```math
(G\ast G')(n)=\sum_{0 < m < n}\sum_{r\le D}
c_r(n)s_r(m)s'_r(n-m)+O(D^2L^{2K+10}).
\qquad (4)
```

令 $2H>A+2K+10$，同时满足第 36 轮的要求。对每个 $m$，内和的 $r\le U$ 部分绝对值至多

```math
O\left(L^4\sum_{r\le U}|c_r(n)|S_r^2\right)\ll_A L^{-A}
```

见[第 5 轮](005-kernel-decay.md)。当 $U < r\le X$ 时两边系数都为零。对 $r>X$，用[第 9 轮式 (5)](009-balanced-cutoff.md)，余下至多 $O(L^{2K+8}\tau(n)/X)$。这证明了 $G\ast G'\ll_{A,K}nL^{-A}$，展开两边差的乘积即得 (1)。

## 严格核验范围

[BilateralProjection.lean](../lean/BilateralProjection.lean) 中 `B33.projected_crt` 核验 (4) 中密度的双线性反演，`B33.ram_coprime`、`B33.ram_marker`、`B33.marker_split`、`B33.ram_cofactor` 核验 (3) 用到的互素乘法、中心化、逐标记分解和商权展开。在[第 1 轮环境](001-signed-overlap.md)的项目根目录运行

```powershell
Set-Item -Path Env:LEAN_PATH -Value ((Resolve-Path lean).Path + [IO.Path]::PathSeparator + [Environment]::GetEnvironmentVariable('LEAN_PATH'))
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/RamSquare.olean lean/RamSquare.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/Balance.olean lean/Balance.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/MultipleProjection.olean lean/MultipleProjection.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/CofactorAverage.olean lean/CofactorAverage.lean
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -R lean -o lean/BilateralProjection.olean lean/BilateralProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。渐近估计仍为纸面推导。取全区间时，[第 11 轮](011-inverse-fourth-moment.md)与 (1) 把原题归约到中心化权的反射相关。该相关的逐点单边下界尚未证明。
