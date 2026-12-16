# 整组窗口方向的正交投影

**第 438 轮，2026-12-17。** [上轮](437-signed-window.md)控制了一类有理点测试，但原权在这些方向上的系数需要另外计算。这里选取傅里叶变换紧支的包络，保证不同分母之间的内积严格为零。由此可以对原权作一次正交分解。

## 整数上的向量

仍用中心尺度 $T=B^{112}$， $Q=B^{85}$， $J=B^{11}/2$。同上轮，固定 $q\sim Q$，让素数 $j$ 在 $(J,2J]$ 中变化， $b_j$ 为模 $qj$ 单位。取实 Schwartz 函数 $w$ 满足

```math
 \mathrm{supp}\,\widehat w\subset[-1/1000,1/1000],
 \qquad w(x)\ge1\quad (0\le x\le 10).
```

可以把非负、偶、非零的光滑小频率窗作逆变换，再乘常数。下文 $w$ 只是实包络，算术分母仍可取一。

设 $\mathcal A$ 为不超过 $9B^{50.5}$ 且所有素因子都在 $[B^{22},B^{26}]$ 内的平方自由整数，包括一。元素只可能是 $1,p,pv$，最后两枚素数不同。令

```math
 K_e(t)=K_j^*(b_jt/q^3),\qquad
 V_d(t)=w(t/T)K_e(t)R_d(t),\qquad
 C_e(t)=c_t K_e(t).
```

这里 $R_d$ 是上轮拉马努金和， $c_t$ 用[第 436 轮](436-window-resonance.md)无窗口约数的三因子权。记 $\langle f,g\rangle=\sum_t\overline{f(t)}g(t)$。置

```math
 L_j=\frac Tj\sum_{z\bmod j}|K_e(z)|^2\int_{\mathbb R}w(x)^2\,dx
 \asymp T .
```

最后一步由[素模二次均值](299-merged-weights.md)得出。

## 对角完全分离

事实上对任意 $1\le d,f\le9B^{50.5}$ 且 $(df,j)=1$，有

```math
 \boxed{\langle V_d,V_f\rangle={\bf1}_{d=f}\varphi(d)L_j.} \qquad (1)
```

将 $|K_e|^2$ 按模 $j$ 展开，把拉马努金和也展开。非整数频率与最近整数相距至少 $1/(jdf)\ge1/(81T)$。泊松求和时 $w^2$ 的傅里叶支集半宽只有 $2/1000$，缩放后这些项全消失。整数频率要求模 $j$ 的频率为零，再要求两个既约分数在圆上相同。它们的分母相同且分子相同，零频项只剩 (1)。

对 $d\in\mathcal A$，支集上 $R_d(t)=\mu(d)$。令 $\Pi$ 为投到这些 $V_d$ 的正交投影，得

```math
 \begin{aligned}
 a_e&=L_j^{-1}\sum_t c_t w(t/T)|K_e(t)|^2,\\[2pt]
 \Pi C_e(t)&=a_e w(t/T) K_e(t)
       \sum_{d\in\mathcal A}\frac{\mu(d)}{\varphi(d)}R_d(t),\\[2pt]
 \Vert\Pi C_e\Vert_2^2&=|a_e|^2 L_j\sum_{d\in\mathcal A}\frac1{\varphi(d)} .
 \end{aligned} \qquad (2)
```

特别地，全部分母共用同一标量， $|a_e|\ll B^{o(1)}$，因为 $|c_t|\ll B^{o(1)}$ 且支集内有 $O(T/j)$ 次完整周期和至多两个残段。对第 433 轮好素数及固定非负内段权， $a_e\gg(\log B)^{-3}$。仅取第 436 轮两素数分母，其投影能量也至少为常数乘 $T/(\log B)^8$。

## 删去投影的代价

下面不对 $a_e$ 要求光滑性。对任一批上述素数 $j$，有

```math
 \boxed{\sum_j\left|\sum_{t\in\mathbb Z}(\Pi C_e)(t)
 K_q(b_jt/j^3)\right|\ll qJ^2 B^{-0.23}.} \qquad (3)
```

先截到 $|t|\le TB^{0.01}$。用 $|R_d|\le\varphi(d)$、两核的平凡多项式上界和 $w$ 的快速衰减，尾部小于任意固定负幂。 $t=0$ 的小模数因子为零。非零整数上有

```math
 \sum_{p\in[B^{22},B^{26}]}\frac{|R_p(t)|}{p-1}\ll \log B+\omega(|t|),
```

求和只取素数。用 $R_p(t)=p{\bf1}_{p\mid t}-1$ 即可。故 (2) 的分母和在截断后至多是对数幂。删去 $q\mid t$ 每个 $j$ 的代价至多为 $B^{o(1)}TB^{0.01}\sqrt j/q^2$，因为此时大素数处为 $1/q$。

常数项补回这些点后，平均为零的周期函数与带限包络在整数上的全和为零。确实 $qj\ll B^{96}$，所有非零周期频率都超过包络带宽。单素数项用同一常数项和 $p\mid t$ 两部分，后者取 $t=pm$。双素数项先用上轮的二染色，再用[第 302 轮的比较分离](302-divisor-window.md)处理 $pv\le9B^{50.5}$，只损失对数幂。因

```math
 \varphi(pv)^{-1}=(p-1)^{-1}(v-1)^{-1},
```

上轮式 (2) 同样适用。取 $t=pm$ 后，外权为有界系数乘 $R_v(m)/(v-1)$ 对第二色素数的和，仍与 $j$ 无关且受上述对数幂控制。第一色的系数乘 $p/(p-1)$ 仍然有界。另一个单素数项同理。

对正负两段分别处理，负号换入 $b_j$。按倍比段使用[第 301 轮式 (1)](301-mixed-moduli.md)，权 $w$ 可按变差或乘积比较分离。内变量长 $B^u$， $22\le u\le26$，总长度至多 $TB^{0.01}$。相对 $(qJ^2)^2$ 的三个指数至多

```math
 21-u+0.02,\qquad -10.5+0.02,\qquad u-26.5+0.01 .
```

故 (3) 有余量。最末端的短段用整段补零，倍比切分从下端开始即可。

原权现在只须估计 $C_e-\Pi C_e$ 与真实大素数核的配对。它与所有选出的 $V_d$ 正交。这里不能由 (3) 推出剩余向量的范数小。下一步用分母超过三条边的单素数检验剩余项的频率绝对和。

[WindowProjection.lean](../lean/WindowProjection.lean) 的 `B33.btrp_cancel`、`B33.btrp_two`、`B33.btrp_energy`、`B33.btrp_floor`、`B33.btrp_budget` 核验投影系数的消去、双因子分离、能量换算、带宽间隔以及区间指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WindowProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
