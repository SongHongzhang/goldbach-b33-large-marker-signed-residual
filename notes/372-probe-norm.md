# 同端谱平方的对角与三个频率中心

**第 372 轮，2026-12-16。** [上轮式 (1)](371-polar-slice.md)要求控制一个谱平均的极限。先检验最直接的谱柯西，再把同一极限改写成宽度与中心分开的平均。以下固定充分大的 $n$，之后只让频率中心趋于无穷。

## 逐频率柯西的代价

用 [BBM 定理 6](https://arxiv.org/pdf/1410.5106#page=5) 在两端正指标 $(1,n+k),(1,n+l)$ 上的谱矩阵 $P_\tau$。它使用同一测试函数 $F_\tau$，含离散谱和连续谱。由[第 368 轮](368-ratio-probe.md)的有限模数及[第 366 轮](366-twisted-kernel.md)的展开，在取任何频率平均之前已经有

```math
P_\tau=\|F\|^2 I+O_{n,F}(\tau^{-1})
```

的算子范数界。因为短元为零，每个长元变换的模为 $O_{n,F}(\tau^{-1})$，而矩阵大小和模数范围均已固定。这里的隐常数可以很大。

对 $\chi(s,t)=s^i t^j$， $i,j\in\lbrace 0,1\rbrace$，记 $b_{u,j}=(b_u^++(-1)^j b_u^-)/2$，使用[第 369 轮](369-sign-window.md)的两种中心相位。代入迹公式的两个系数为

```math
v_\tau(k)=(n+k)^{i_{\rm c}\tau/3}\sum_u\alpha_u u^{-i_{\rm c}\tau}b_{u,j}(k),
\quad
w_\tau(l)=(n+l)^{-i_{\rm c}\tau/3}\sum_p\beta_p p^{i_{\rm c}\tau}b_{p,i}(l),
```

其中 $i_{\rm c}=\sqrt{-1}$。谱双线性量记为 $D_\chi(\tau)=\sum_{k,l}v_\tau(k)w_\tau(l)P_\tau(k,l)$。式 (2.10) 的第二端指标的傅里叶系数取共轭，故作内积时使用相应的共轭向量。

对每个允许素数 $u$，有 $u\nmid 2n$。在全体非零分子上， $e(-2ny/u)$ 之和为负一。每个窗中心系数的模平方求和，半和得到 $(u-2)/2$，半差得到 $u/2$。不同中心互不相交，因而

```math
\|v_\tau\|_2^2=\frac{\|\psi\|_2^2}{X}
 \sum_u|\alpha_u|^2\frac{u-1-(-1)^j}{2}
+O_A\left(B^{-A}\sum_u|\alpha_u|^2\right).
```

这里先用 Parseval，再由快速衰减和柯西估计截尾，素数个数的固定幂损失可吸收。另一端同理。故只要两端向量的原权均非零，平方范数各有不依赖 $\tau$ 的正下界。

固定 $F\ne0$，两处同端谱平方在充分大的 $\tau$ 下均至少是对应向量平方范数的 $\Vert F\Vert^2/2$ 倍。若先把 $D_\chi$ 换成两处谱平方根之积，再对第 368 轮的权取绝对值，得到的上界至少为

```math
c_{n,F,\alpha,\beta}\,\Lambda^{m+1}
 \int_1^2 z|h_m(z)|\,dz,\qquad c_{n,F,\alpha,\beta}>0 .
```

这排除了按此顺序使用柯西。实际交叉项的对角经平均后消失，上述发散与交叉项本身的大小无关。

## 固定宽度也能提取同一项

取非负 Schwartz 函数 $\rho$，积分为一，弧度制傅里叶变换支集在 $(-1,1)$。可以用半宽紧支光滑函数的逆变换取模平方再归一化。置 $W_0=B^{187}$， $L=\Lambda+W_0 z$。依 $m=0,1,2$，取行向量

```math
(d_{m,1},d_{m,2},d_{m,4})=
(1,0,0),\quad(2,-2,0),\quad(8/3,-8,16/3).
```

直接有 $\sum_a d_{m,a} a^{-r}=1_{r=m}$，其中 $0\le r\le m$。上轮的量可写为

```math
\boxed{\mathfrak P_\chi(F)=
\lim_{\Lambda\to\infty}\int_{|W_0z|\le\Lambda/2}
\rho(z)L^m\sum_{a\in\{1,2,4\}}d_{m,a}
 \frac{aL}{2\pi} D_\chi(aL)\,dz.}
```

确实，长元项展开至第 $m$ 阶，每项的频率为 $\omega=\log(pD_1/(uD_2))$。先看 $|\omega|\le1$，此时 $D_1,D_2$ 可比。由上轮支集下端 $\gg\sqrt Y$ 和第 368 轮的乘积界， $D_1,D_2\ll n/Y\le B^{176.02}$（第一处允许固定常数）。若 $\omega\ne0$，则

```math
|\omega|\ge\frac{|pD_1-uD_2|}{\max(pD_1,uD_2)}
\gg B^{-186.3204},
```

因为非零分子至少为 $M$，其指数下界为 $74.6997$，而素数指数至多 $85.0001$（均允许固定倍数）。大于一的频率更容易。对角的频率 $\log(p/u)$ 非零，间隔也足够。

在已展开的项中， $\rho(z)$ 乘以 $L$ 的非负整数次幂及 $\exp(i aL\omega)$。仅对这些项延长到实线，Schwartz 尾克服任何固定幂。非零频率处因 $|aW_0\omega|>1$，傅里叶变换及其导数全部为零。零频率用三组系数直接提取。原区间内的展开余项为 $O_{n,F}(\Lambda^{-1})$。这就得到与第 368 轮相同的极限，全程只在几何侧展开。

新表达的三个中心随 $\Lambda$ 分离，各自宽度与 $\Lambda$ 无关。仍须估计组合后的谱量。下一步检查测试变换的谱参数方向，尤其是各中心的主要贡献是否出现在同一谱区。

[ProbeNorm.lean](../lean/ProbeNorm.lean) 的 `B33.pn_sum`、`B33.pn_values`、`B33.pn_diag`、`B33.pn_cauchy`、`B33.pn_growth`、`B33.pn_extract`、`B33.pn_shift`、`B33.pn_sep`、`B33.pn_gap` 核验半和半差、对角下界、根式乘积、幂增长、三个中心的系数消去、相位分解及间隔的代数和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProbeNorm.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
