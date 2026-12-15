# 分离硬截点后仍可逐位置抵消密度

**第 150 轮，2026-12-16。** 先分离位置之间的有理幂乘积比较，会在各位置上引入虚幂。这里证明[上一轮](149-prime-center.md)的调和抵消可以保留这些虚幂。[第 135 轮](135-matched-cuts.md)的相对截点也适用。以下 $L=\log n$， $C,J$ 为任意固定正数。

## 同一位置可重复做差

用上一轮的 $\mathcal P,A_n$，置 $P(\ell)=\mathbf1_{\ell\in\mathcal P}/A_n$， $B(r)=\mathbf1_{r\ {\rm prime}}\log r$， $\delta$ 为狄利克雷卷积单位。定义

```math
K_m(w)=\frac{((\delta-P)^{\star m}\star B)(w)}{\log w}.
```

$K_1$ 就是上一轮的权。设位置下端为 $n^\beta$，取正整数 $m$ 使 $\beta-0.023m\ge0.0065$。对 $G,V,W$ 可取二阶，对 $X,Y,Z$ 分别可取五、八、十一阶。任意区间 $I\subset(n^\beta,n]$ 上都有

```math
\boxed{\displaystyle
\sup_{|t|\le n^C}\left|\sum_{w\in I} K_m(w)w^{-1+it}\right|
\ll_{C,J,m}L^{-J}.}
\qquad (1)
```

对第 135 轮的 $f$，在其两段支集内也有同一结论。此处 $s^{it}$ 作用于整个余因子，不能在其内部给不同素数任意不同的频率。

## 带虚幂的素数近似

固定 $\epsilon>0$，一致地对 $I\subset[n^\epsilon,n]$ 和上述 $t$，有

```math
\sum_{p\in I,\ p\ {\rm prime}}(\log p)p^{-1+it}
=\int_I u^{it}\frac{du}{u}+O_{\epsilon,C,J}(L^{-J}).
\qquad (2)
```

给出所需的解析依据。按倍比区间分割，取 $I\subset [X,2X]$。以 $X$ 为单位平滑两端，得到支于 $[1/2,3]$ 的 $F$，过渡宽度 $L^{-D}$，第 $j$ 阶导数为 $O_j(L^{jD})$。用全体整数估计，平滑代价为 $O(L^{1-D}+L/X)$，短区间也一样。用 $\Lambda$ 代替素数对数的代价为 $O(X^{-1/2}L^2)$。

置 $\widehat F(s)=\int_0^\infty F(u)u^s du/u$，在 $|\Re s|\le1$ 有 $\widehat F(s)\ll_j L^{jD}(1+|\Im s|)^{-j}$。Mellin 反演给出平滑和

```math
\frac1{2\pi i}\int_{\Re s=1/L}
-\frac{\zeta'}{\zeta}(1+s-it)X^s\widehat F(s) ds .
```

取 $T=n^{C+2}$， $\eta=c_C L^{-2/3}(\log L)^{-1/3}$。由 [Mossinghoff、Trudgian 和 Yang 定理 1.1](https://arxiv.org/pdf/2212.06867#page=2) 和有界高度上 $\Re z=1$ 无零点，取足够小的 $c_C$，则 $\Re z\ge1-6\eta,\ |\Im z|\le3T$ 内 $(z-1)\zeta(z)$ 解析且无零点。

为核对对数导数界，以 $1+2\eta+iv$ 为圆心， $|v|\le2T$，取半径 $5\eta$。函数 $(z-1)\zeta(z)$ 在圆内由欧拉求和有多项式上界，在中心由欧拉乘积有模下界 $2\eta/\zeta(1+2\eta)\gg\eta^2$。对除以中心值后的解析对数取中心值零，实部上界 $O_C(L)$。由 Borel–Carathéodory 不等式及柯西估计，在半径 $3\eta$ 内其导数为 $O_C(L/\eta)$。故在平移后的直线上， $\zeta'/\zeta$ 也只损失对数幂，极点项至多 $1/\eta$。

将积分在高度 $\pm T$ 截断后移至 $\Re s=-\eta$。原直线尾部用绝对收敛及变换衰减，水平边用上述圆盘估计，均省幂次。新直线代价至多 $X^{-\eta}L^{O_C(1)+2D}$，有任意次对数节省。唯一留数在 $s=it$，恰为 $X^{it}\widehat F(it)$。取 $D>J+4$ 后补回端点并合计各段，得到 (2)。这一做法没有对虚幂求导。

## 先固定小素数再平均

展开第 $m$ 阶差分，固定其中 $j$ 枚小素数的有序乘积 $d$， $0\le j\le m$。尾素数 $r$ 的指数大于 $0.0065$。由 (2) 及对 $1/\log(dr)$ 的分部求和，

```math
\sum_{dr\in I,\ r\ {\rm prime}}
\frac{\log r}{\log(dr)}\frac{(dr)^{it}}r
=\int_I \frac{u^{it}}{\log u}\frac{du}u+O_{C,J,m}(L^{-J}).
```

换元 $u=dr$ 后主项与 $d$ 完全无关。每枚小素数按 $1/(A_n\ell)$ 平均，主项总系数为 $(1-1)^m$，误差至多多付 $2^m$，即得 (1)。小素数可以重复，计数按有序卷积。展开时只要有一枚小素数，就仍能用上一轮的四种分组删除偏差。所有位置的素因子仍远大于 $n^{10^{-8}}$，密度亦可恢复。

未施加位置区间前，小素数卷积的有限乘子为

```math
\left(1-\sum_{\ell\in\mathcal P}\frac{\ell^{it}}{A_n\ell}\right)^m,
\qquad \text{模至多}\quad \min(2,0.023L|t|)^m .
```

零频确有 $m$ 阶零点，因为内层平均的导数在零点非零。加上硬区间和 $1/\log w$ 后不能直接提出此乘子，(1) 用的是前面的统一主项。

## 相对截点与硬比较

对第 135 轮表中每一枚素数依次应用 (2)，除去对数后得到指数测度 $n^{itx}dx/x$。其余坐标固定时，区间与相对截点只留下有界个区间，误差一致。重复素数按平方倒数尾界去掉。在固定总指数 $x$ 的截面上，共同相位恰为 $n^{itx}$。于是第 135 轮的两个积分 $J_2,J_3$ 均仍为一，正负主项逐个 $x$ 抵消。

最后，按[第 60 轮](060-swap-means.md)分离外部有理幂乘积比较。对数坐标上的不同值相隔至少 $n^{-O(1)}$，在空隙内光滑，傅里叶系数绝对和为 $O(L)$。二次衰减界允许在固定多项式高度截断，尾部可取任意固定幂次节省。固定个比较因此只增加固定次对数代价，(1) 足以控制分离后的每份密度。这个论证仍未给固定移位的解数提供抵消。

## 核验范围

[TwistedCenter.lean](../lean/TwistedCenter.lean) 核验归一化平均的范数界、重复差分的 $2^m$ 误差、常数消去、尾素数范围及乘子的范数幂。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/TwistedCenter.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
