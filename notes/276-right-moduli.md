# 按右除数逐模合计中心化偏差

**第 276 轮，2026-12-16。** [上轮](275-sign-fibres.md)使用完整莫比乌斯权消去素数模平均。本轮保留这个平均，允许独立选择右除数权。模数可以有平方因子。

## 逐模结论

仍取 $B=\lfloor n^{1/3}\rfloor,\ U=\lfloor n^{1/16}\rfloor,\ L=\log(2n)$，素数 $n^{7/16}< p\le n/(B+1)$， $n^{7/16}< q\le n^{0.507}$。记 $C(a)=\sum_{d\mid a,\ d\le U}\mu(d)$，令

```math
\mathcal A_r=\{a>B:P^-(a)\le U,\ C(a)=r\}.
```

先给定 $|\lambda_{p,r}|,|\gamma_q|\le1$ 和区间 $I_{p,r}$。写 $h=n-pa$，定义

```math
D_{j,r}(J)=
\sum_{\substack{p\ {\rm prime},\ a\in\mathcal A_r\\h>0,\ j\mid h}}
\lambda_{p,r}\log p
\sum_{q\in I_{p,r}\cap J}\gamma_q\log q
\left(\mathbf1_{q\mid h,\ h/q>B}-\frac1q\right).
```

固定 $A,K>0$，逐个充分大的整数有纸面估计

```math
\boxed{\sum_{r\ne0}(1+|r|)^K
\sum_{1\le j\le U}\max_J |D_{j,r}(J)|
\ll_{A,K} nL^{-A}.}
\qquad (1)
```

实际计数中 $j\mid h$ 等价于 $j\mid v$，其中 $h=qv$。可逐 $j,r$ 选第二个区间。不可从这个结论把 $\lambda_{p,r}$ 也改成随 $j$ 任意变化。特别地，右权只取 $j=1$ 时已经需要保留减项。

## 中心化后的四个独立权

对模长不超过一的四组复数，存在固定 $c>0$ 使

```math
\left|\sum_{\substack{mt < n\\ n^{0.015}\le t\le U}}
\alpha_m\beta_t
\sum_{\substack{j\mid n-mt\\j\le U}} b_j
\sum_q \gamma_q\left(\mathbf1_{q\mid n-mt}-\frac1q\right)\right|
\ll n^{1-c}.
\qquad (2)
```

沿用上轮式 (2) 的谱估计。下面核对允许任意 $b_j$ 的各处，尤其是没有平方自由条件时的公因子。

删 $q\mid n$ 时实际计数要求 $q\mid m$，减项带 $1/q$。令原右除数为 $sj$，其中 $s$ 是它与 $n$ 的最大公因子。若 $s>n^\kappa$，按 $s\mid n$ 合计 $s\mid mt$ 的点，只费 $n^{1-\kappa+o(1)}$，因为 $n-mt$ 非零。其余置 $z=n/s$，以 $s_1=(s,t),\ s_2=s/s_1$ 从原 $t,m$ 分别提出 $s_1,s_2$。新短变量与 $s_2$ 互素，新右权为 $b_{sj}$，限制 $sj\le U,\ (j,z)=1$。允许 $(j,s)>1$。素数模条件随除以 $s$ 保持，减项不变。按[第 46 轮](046-second-spectrum.md)吸收短变量的平方部分 $f^2$，大于 $n^\kappa$ 的 $f$ 先用平方倒数尾和删去。其余新长权只支于 $f^2$ 的倍数，恢复柯西估计时有 $1/f$，合计只花调和和。

在[第 78 轮](078-short-blocks.md)第一次平方中，每组右除数先切到同一倍比段，展开得 $j_1=gu,\ j_2=gv$，仅要求 $(u,v)=1$。短同余成立时 $t,t'$ 分别是模 $gu,gv$ 的单位。相容条件为 $g\mid t-t'$，合并后模数为 $guv$。若两个素数 $x,w$ 不同，四个零频在同一组变量上都有公共权 $b_{sgu}\overline{b_{sgv}}$，密度合计为

```math
\frac1{guv}\left(\frac1{xw}-\frac{1/x}w-\frac{1/w}x+\frac1{xw}\right)=0.
```

同素数非对角不能同时命中，余下零频为 $-1/(guv x^2)$。对角、大公因子和补等号的估计只用绝对值。这里保留[第 58 轮](058-split-modulus.md)的中心化处理，跳过该轮后续需要乘性的因子拆分。

不同素数的非零频按[第 56 轮](056-inner-divisors.md)把 $u,v$ 都留在内和。为复核[第 68 轮](068-free-spectrum.md)关于平方因子的做法，置 $X=xu,\ Y=wv$。取 $t'\ell=1+gYb,\ k=(t-t')/g,\ Z=Yb+k\ell$，则 $t\ell=1+gZ,\ t'Z=k+Ytb$。[第 15 轮式 (5)](015-two-stage-dispersion.md)只需 $(X,Yt)=1$。再写 $t=cf,\ t'=cd,\ (d,f)=1$，短变量平方自由给出 $(c,fd)=1$，同余给出 $(c,guv)=1$。第 56 轮的两段相位因而仍有定义，未取 $g$ 模 $u,v$ 的逆元。

第二次平方的外权只含 $x,w$ 的系数。内权多出的两个 $b$ 在[第 62 轮](062-close-frequencies.md)的碰撞与小差值重数中模长至多一。完成外变量后的短频率光滑权仍可跨水平共用，故[第 79 轮](079-exceptional-blocks.md)的例外谱平均保持。分段取 $0,0.014$，碰撞指数至多 $-0.001$，完成后零频与非零频平方指数分别至多 $-0.104,-0.000043$，均另有可任取充分小的参数损失。公因子按原尺度恢复， $s\mid n$ 的分组仅费约数级损失。这给出 (2)。

## 两种区间与绝对值的顺序

先在每个 $j,r$ 选定 $J_{j,r}$ 及单位圆相位。去掉实际计数的 $h/q>B$，合并 $h$ 后按非零整数的约数界，即使合计 $j$ 也只费 $n^{0.507+1/3+o(1)}$。按上轮删去大约数个数、大平方和大光滑部分。对给定 $pa$，所有 $j$ 的代价至多 $\tau(h)$，实际命中与减项的素数绝对权合计至多 $O(L(\tau(h)+L))$。因此删项仍可任意省对数。

其余逐个 $0 < |r|\le L^D$ 处理。按[第 47 轮](047-row-intervals.md)作两次区间分离。第一次从 $I_{p,r}$ 分出 $p$ 与 $q$，第二次从 $J_{j,r}$ 分出 $j$ 与 $q$。各用离散几何和的统一包络，归一化后总质量 $O(L^2)$。这时逐模相位并入 $b_j$。其余按上轮取唯一前缀 $a=tk$，分离 $C(tk)=r$ 的全部坐标，合并 $m=pk$。代价 $n^{o(1)}$ 由 (2) 支付。最后逐 $j,r$ 取使内和为非负实数的相位，得到 (1)。

这里的减项仍含 $j\mid n-pa$。下一步检验能否在相同的绝对值位置把它换成只含 $(a,j)$ 的密度。逐偶数的完整反射下界仍待证。

## 严格核验范围

[RightModuli.lean](../lean/RightModuli.lean) 中 `B33.modulus_dual`、`B33.divisor_strip`、`B33.right_compatibility`、`B33.right_phase_bridge`、`B33.centered_four` 核验逐模相位对偶、提出公因子、相容的必要条件、换模恒等式和四个密度抵消。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RightModuli.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计与原命题尚未形式化。
