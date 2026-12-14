# 三个独立光滑权在平方自由模上的分布

**第 75 轮，2026-12-15。** [第 74 轮](074-wider-strip.md)用了三变量的模平均。这里从 [Sharma 定理 1.2](https://arxiv.org/pdf/2303.06087#page=3) 的双线性估计出发，在每一个平方自由模上直接处理三个独立的光滑权。用到的另一项输入是 [Maynard 引理 14.1](https://arxiv.org/pdf/2006.08250#page=69) 的素模相关。关键在于三次泊松后把局部零指标与全局零指标分开。以下为纸面推导。

## 可用于小盒的形式

设 $x=N_1N_2N_3$， $N_i\ge x^{0.1}$。三个光滑函数 $\psi_i$ 支于 $[1,2]$，每个固定阶导数均以固定对数幂为界，允许随 $x$ 改变。固定 $0 < \delta < 8/15$。对任意平方自由正整数 $D\le x^{8/15-\delta}$ 及 $(a,D)=1$，存在只依赖 $\delta$ 的 $\eta>0$ 使

```math
\left|\sum_{m_1,m_2,m_3}
\prod_{i=1}^3\psi_i(m_i/N_i)
\left(\mathbf1_{m_1m_2m_3\equiv a\bmod D}
-\frac{\mathbf1_{(m_1m_2m_3,D)=1}}{\varphi(D)}\right)\right|
\ll \frac{x^{1-\eta}}D .
\qquad (1)
```

常数还可依赖光滑函数的统一导数界。这里 $\eta=\delta/4$ 足够。三个权分别施加，不能只引用关于 $d_3$ 整段求和的结论。下文 $\ll_\epsilon$ 的显式幂次损失可取任意小。

## 哪些零频确实消失

写 $e_D(t)=\exp(2\pi i t/D)$。取傅里叶变换的负号约定，三次泊松后提出 $x/D^3$，每个频率 $h_i$ 带权 $\widehat\psi_i(h_iN_i/D)$。对应的系数是

```math
L_D(\mathbf h)-A_D(\mathbf h)=
\sum_{z_1z_2z_3\equiv a\bmod D}e_D(h_1z_1+h_2z_2+h_3z_3)
-\frac{\prod_i c_D(h_i)}{\varphi(D)},
```

其中和在剩余类上， $c_D$ 是 Ramanujan 和。若有一个 $h_i=0$，另两个单位可自由选择，差恰为零。余下三个频率都非零。用分部积分截在 $|h_i|\le x^{\delta/12}D/N_i$，尾项比任一预定负幂小。整个平均项 $A_D$ 可以单独估。由 $c_D(h)=\sum_{b\mid(D,h)}b\mu(D/b)$，每个坐标按 $b\mid h_i$ 计数时，非零倍数的个数至多为截点的两倍除以 $b$。所以除以目标尺度 $x/D$ 后，平均项至多

```math
\ll_\epsilon \frac{x^{\delta/4+\epsilon}D^3}{D^2\varphi(D)x}
\ll_\epsilon x^{-1+\delta/4+2\epsilon}.
```

对 $r>1$ 定义

```math
K_r(t)=\frac1r\sum_{u,v\bmod r}^{*}e_r(u+v+t\overline{uv}).
```

星号要求 $u,v$ 都是单位。换 $x=\overline{uv},y=u$ 可见这是 Sharma 式 (1.7) 的归一化，包括非单位 $t$。约定 $K_1=1$。对素数 $p\mid D$，设 $b_p=a\overline{(D/p)}^3\bmod p$。将各局部变量同时乘 $\overline{D/p}$，便把原完整和写成各模 $p$、乘积类为 $b_p$ 的局部和之积。记 $I_i=\mathbf1_{p\mid h_i}$。局部和恰为

```math
pK_p(b_p h_1 h_2 h_3)-p(I_1I_2+I_2I_3+I_3I_1)
+p(p+1)I_1I_2I_3 .
\qquad (2)
```

确实，三个频率都为单位时用它们分别缩放三个变量。否则消去一个局部零频坐标，另两个坐标独立。恰有一、二、三个局部零频时分别得到 $1,1-p,(p-1)^2$。又 $K_p(0)=1/p$，故 (2) 覆盖全部情形。只删去全局零频不会删掉这后两项。

## 修正项也缩短了对偶长度

展开 (2) 的乘积，写 $D=r\ell v$。这三个平方自由数互素，分别收集选择第一项、某一对整除、三者整除的素数。每种选择带来 $e_i\mid h_i$，其中 $E=e_1e_2e_3=\ell^2v^3$， $(E,r)=1$。置 $h_i=e_i t_i$。用中国剩余定理合并第一项的核得到

```math
K_r(b t_1 t_2 t_3),\qquad b\equiv aE\overline{(D/r)}^3\bmod r .
```

这是因为 $K_r$ 模 $p\mid r$ 的参数另乘 $\overline{(r/p)}^3$。合并后 $b$ 仍为单位。外部系数绝对值为 $r\ell v^2\prod_{p\mid v}(1+1/p)$，乘上 $D^{-2}$ 后为 $O_\epsilon(x^\epsilon/(r\ell))$。选择总数为 $5^{\omega(D)}\ll_\epsilon x^\epsilon$。

按符号和光滑倍比段拆开三个 $t_i$，长度参数均取至少一。三个长度的乘积 $Y$ 满足

```math
Y\ll \frac{x^{\delta/4}D^3}{xE}
=x^{-1+\delta/4}r^3\ell
\le x^{-1+\delta/4} r^{9/8}D^{15/8}.
```

所以对充分大的 $x$ 有 $1\le Y\le r^{9/8}x^{-\delta}$，特别是 $r\ge x^{8\delta/9}$。模一的项没有非空段。只须把每段核的带权和估到 $O_\epsilon(r x^{-\delta/2+\epsilon})$。

## 短边与两个 Mellin 变量

以最短的长度为 $N$，其余两个长度之积为 $M$，故 $Y=MN,\ N^3\le Y$。把三个符号放入 $b$。先设 $N\le r^{1/4}x^{-\delta/2}$。为把另外两个权合成允许的系数，插入一个固定光滑函数 $V_0(m/M)$，在二者支集的乘积上恒为一。对两个单独的权作对数坐标的傅里叶反演。固定两个实频率 $s,t$ 后，令 $m=uv$，则

```math
\sum_{uv=m}u^{is}v^{it}=m^{it}\sigma_{i(s-t)}(m).
```

这里已对全部正因子求和，原有的两个截点由反演恢复。归一化后的单变量权为固定倍比窗乘以 $\widehat\psi_i$ 在伸缩自变量处的值。对数导数只带来 $\xi^j\widehat\psi_i^{(j)}(\xi)$ 的组合，一致损失固定对数幂。两次反演的绝对质量也只有对数幂损失，且可截到 $|s|,|t|\le r^\epsilon$，因 $r$ 是 $x$ 的固定正幂。尾项用任意次分部积分及平凡界。把 $M^{it}$ 提出， $V_0(z)z^{it}$ 满足原定理的导数条件，Eisenstein 参数为 $-i(s-t)/2$。最短变量的权除以固定对数幂后有界，补零成长度 $O(N)$ 的整数区间。

令 $W=1+M/r$。由 $Y$ 的界，

```math
NW^2\ll N+Y^2/(Nr^2)\ll r^{1/4}.
```

故 Sharma 定理 1.2 的长度条件 $NW^2\le r^{1/2}$ 有余量，倍比常数无影响。该定理的三项换成 $Y,N$ 后，得到的界除去 $x^{O(\epsilon)}$ 为

```math
r^{3/8}Y^{1/2}N^{1/4}W^{1/2}
+r^{-1/4}YN^{1/2}W
+Nr^{3/4}W^{1/2}
\ll r x^{-\delta/2}.
```

分别在 $M\le r$ 和 $M>r$ 检查。后者第一项为 $O(Yr^{-1/8}N^{-1/4})$，第二项为 $O(Y^2r^{-5/4}N^{-1/2})$，第三项为 $O(\sqrt{YN}r^{1/4})$。

## 三边都不太短时

若 $N>r^{1/4}x^{-\delta/2}$，直接合并另两因子的原权，每个 $m$ 的系数为约数级。先核对平方自由模的相关。对 $(b,r)=1$ 有

```math
\left|\sum_{m\bmod r} K_r(bmn_1)\overline{K_r(bmn_2)}e_r(hm)\right|
\ll_\epsilon r^{1/2+\epsilon}
\sum_{k\mid(r,h,n_1-n_2)}\sqrt k .
\qquad (3)
```

在素模上，若 $n_1,n_2$ 为单位，删去 $m=0$ 后用 Maynard 引理 14.1，例外条件恰为 $h=0,\ n_1=n_2$ 模该素数。两种核在单位参数处相同。例外情形的二阶矩至多 $p$。事实上将 $K_p(t)$ 写成 $p^{-1}\sum_{u\ne0}e_p(tu)\sum_{v\ne0}e_p(v+\bar u\bar v)$，两次正交性即得该界。若某个 $n_i$ 非单位，用 $K_p(0)=1/p$ 和柯西即可。按素数合并，单位缩放不改变两个例外条件，得到 (3)。

在 $m$ 上用柯西，长为 $M$ 的外和用非负光滑权放宽。对平方中的 $m$ 泊松并用 (3)。对每个 $k\mid r$ 有 $O(N(1+N/k))$ 对满足同余，频率 $k\mid h$ 的变换权总量在提出 $M/r$ 后为 $O(1+r/(Mk))$。于是核和的平方除去 $x^{O(\epsilon)}$ 至多

```math
\frac{M^2N}{\sqrt r}\sum_{k\mid r}\sqrt k(1+N/k)(1+r/(Mk))
\ll_\epsilon r^\epsilon\left(M^2N+MN^2\sqrt r+M^2N^2/\sqrt r\right).
```

开方得

```math
Y/\sqrt N+\sqrt{YN}\,r^{1/4}+Yr^{-1/4}\ll r x^{-\delta/2}.
```

第一项用 $N$ 的下界，第二项用 $N^3\le Y$。这一步不需将素数幂模的陈述直接套给其他模数。代回两段估计，取 $\epsilon$ 足够小，吸收所有分解及对数损失，得到 (1)。

## 对标记问题的意义

第 74 轮中只有两个大标记因子时，公因子分配后 $D=qj$ 平方自由，因为 $q>U$ 且原除数带莫比乌斯权。三个缩放后的长度都超过 $x^{0.1}$，小盒和对数权满足 (1) 的条件。若 $\sigma+1/16 < (8/15)(1-7\kappa)$，就能给 $\delta$ 留出固定正余量。对 $q,j$ 合计只需调和和，其余分配及均值恢复同该轮。这一分支允许每个固定 $\sigma < 113/240$，可按 $\sigma$ 另选足够小的 $\kappa$。整条带还需要其余分支共同满足估计。

## 核验范围

[ThreeBoxes.lean](../lean/ThreeBoxes.lean) 的 `B33.box_free`、`B33.box_units` 核验两个单位变量的换元，`B33.box_local` 核验零指标修正多项式，`B33.box_crt` 核验三次缩放恒等式，`B33.box_factors`、`B33.box_dual`、`B33.box_short`、`B33.box_balanced` 核验修正项尺度和两种长度的预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ThreeBoxes.lean
```

所用公理限于 `propext`、`Classical.choice`、`Quot.sound`。傅里叶分析、文献输入与 (1) 尚未形式化。原题的逐偶数下界仍未证。
