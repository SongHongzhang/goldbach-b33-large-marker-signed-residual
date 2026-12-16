# 按特征商的导子分离短边和频率

**第 314 轮，2026-12-16。** 从[上轮](313-primitive-rows.md)的本原核平方出发，按[第 310 轮](310-product-frequency.md)的办法指定乘积因子。下面给出完整的特征展开。它把两个短变量、每个伸缩因子及剩余的整数频率分开，保留了共享素数上的零频。解析推导在纸面上进行。

## 所需的交叉项

用上轮的参数。写 $r=qj,\ t=qk,\ g=(j,k),\ D=[r,t]$。把本原核的行记为

```math
F_{j,b}(x)=\sum_l V(l)T_r(blx),\qquad
C_{jk}(s)=\sum_{x\bmod D} F_{j,b}(x)\overline{F_{k,b}(x)}e_D(sx).
```

用第 310 轮的 $P=\prod_i p_i$，各因子独立，总尺度记为 $T\le B^{10.9}$， $H=D/(MT)$。写

```math
\mathcal C_{jk}=\frac1H\sum_{h\ne0}\widehat\Psi(h/H)
\,\mathbb E[\mathbf1_{(P,jk)=1} C_{jk}(Ph)] .
```

依然只须对某个固定 $\delta>0$ 及任意 $|\beta_j|\le1$ 有

```math
\boxed{
\left|\sum_{\substack{j\ne k\\g < B^4}}\beta_j\overline{\beta_k}
\mathcal C_{jk}\right|\ll Y B^{-\delta},
\qquad Y=(qJ^2)^2/M .} \qquad (1)
```

确实，当 $(P,j)=1$，有 $F_{j,b/P}(Pm)=F_{j,b}(m)$。第 310 轮的逐行互素校正、柯西及泊松仍然适用。上轮单行估计的证明只需 $N < \sqrt{qj}$，外长可以换成 $MT$。对角仍只花 $n^{o(1)}J(MTN+N^2\sqrt{qJ})$。对不同模数，单侧素数的局部和在零频为零，在非零频为 $O(\sqrt p)$，后者由原单位核的变换加常数修正得到。共享素数的局部估计见上轮。故可按[第 311 轮](311-frequency-overlap.md)删去 $g\ge B^4$，代价至多 $Y B^{-0.47}$。

## 先按导子展开

定义

```math
A_j(\chi)=\frac{\tau_r(\chi)^3}{r\varphi(r)}
\sum_l V(l)\overline{\chi(l)} .
```

取本原 $\chi\bmod r,\ \psi\bmod t$，在模 $D$ 的单位上令 $\theta=\overline\chi\psi$。记诱导它的本原特征为 $\xi\bmod f$，令 $e=D/f$。所有单侧素数必在 $f$ 内，故 $e\mid qg$。对 $p\mid qg$，恰在 $\chi_p=\psi_p$ 时有 $p\mid e$。置 $c_e(s)=\sum_{y\bmod e}^* e_e(sy)$，模一时取一。则

```math
\sum_{x\bmod D}^*\theta(x)e_D(sx)
=\xi(e)\tau_f(\xi)\overline{\xi(s)}c_e(s).
```

在模 $f$ 处写 $x=eu$，在模 $e$ 处写 $x=fv$。这两个坐标使相位分别成为 $e_f(su),e_e(sv)$。若 $(s,f)>1$，有一个非主局部特征对零频求和，故右侧的零延拓正确。

记

```math
\begin{aligned}
W_{jk}(\xi,e)&=
\left(\prod_i\mathbb E_{p_i}\mathbf1_{(p_i,e)=1}\overline{\xi(p_i)}\right)
\frac1H\sum_{h\ne0}\widehat\Psi(h/H)\overline{\xi(h)}c_e(h),\\ A_{jk}(\theta)&=\sum_{\overline\chi\psi=\theta}^{\rm prim}
 A_j(\chi)\overline{A_k(\psi)}.
\end{aligned}
```

由 $q>P$， $\xi(P)$ 已检测与 $f$ 的互素性。若 $q\mid e$，补上与 $q$ 互素也不改变值。在 $(P,e)=1$ 上有 $c_e(Ph)=c_e(h)$。因此精确地有

```math
\boxed{\mathcal C_{jk}=
\sum_{\theta\bmod D} A_{jk}(\theta)\xi(b)\xi(e)\tau_f(\xi) W_{jk}(\xi,e).} \qquad (2)
```

这里仅取能由本原对产生的商。 $b=\pm n/w$ 是指定单位。特别地， $p\mid e$ 时 $c_p(h)$ 在 $p\mid h$ 给出 $p-1$，在其余点给出 $-1$，不能再要求 $(h,e)=1$。

## 可以去掉大素数处相同的特征

在 (2) 去掉 $q\mid e$ 的整个部分。为估计它，先回到原局部核，将两参数同时按模 $q$ 单位伸缩取平均，恰好投影到 $\chi_q=\psi_q$。当 $0 < |Ph| < q$ 时，由上轮零频公式，局部结果为

```math
-\frac q{q-1}\left(\mathbf1_{lk^3=vj^3\bmod q}-\frac1{q-1}\right).
```

这里 $T_q(0)=0$。相等条件由[第 312 轮](312-mellin-lines.md)化为整数相等。因 $j\ne k$， $j/g,k/g$ 中至少一个大于一。于是 $l$ 或 $v$ 含对应的小模数素因子，乘在外面的小模数核已为零。因此只留 $O(1/q)$。按第 312 轮小模数估计，相对 (1) 的总费用至多 $B^{-121}$。频率尾部用快速衰减处理，伸缩平均也满足相同平凡界。

故 (2) 中可只保留 $e\mid g$。下一步在固定 $\theta$ 时利用单侧特征均已确定的事实，估计配对系数及 $W_{jk}$ 的大值部分。仅仅完成分离还不能推出 (1)。

[RatioConductor.lean](../lean/RatioConductor.lean) 的 `B33.conductor_crt`、`B33.conductor_split`、`B33.conductor_twist`、`B33.conductor_contact`、`B33.conductor_cost` 核验中国剩余分解后的乘积求和、频率分离、局部系数及三项指数预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RatioConductor.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化，完整命题未证。
