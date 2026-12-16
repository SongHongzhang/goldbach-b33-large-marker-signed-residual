# 用实频率平均替代有限特征投影

**第 364 轮，2026-12-16。** [上轮](363-modulus-share.md)逐个保留实频率，最高的比值仍在预算外。现在反过来，把实频率的中心留作自由参数，允许在中心附近平均。连模 $j$ 的特征都可以不平均。这样能把问题交给无特征扭曲的完整长元和，代价是实频率范围增大。以下为纸面归约。

## 保留的自由度

沿用[第 360 轮](360-character-window.md)中一个模 $j$ 单位类的两组不交素数和固定倍比段 $Y$。选**任意** $N\mid M$，包括 $N=1$。对任意固定模 $M$ 特征 $\chi$ 和实数 $\tau_0$，在原完整和上插入

```math
\chi(-u\eta/p)\,1_{p+u\eta\equiv0\bmod N}
 \exp(i\tau_0 z)\,\omega(Az),
\qquad
 z=\log\frac{pV}{uW'},\qquad NA=B^{111.05}.
```

沿用[第 359 轮](359-ratio-cutoff.md)的 $\omega$，紧支在 $(-1,1)$， $\omega(0)=1$。这里端点权尚未吸收上式中的扭曲。按第 360 轮分离，相当于对模 $N$ 特征的拉回取平均，并对实频率取中心在 $\tau_0$、尺度为 $A$ 的光滑平均，密度为

```math
(2\pi A)^{-1}\widehat\omega((\tau-\tau_0)/(2\pi A)).
```

其积分为一，绝对积分有界，不要求非负。可截到 $|\tau-\tau_0|\le A B^{0.01}$，误差小于任意固定负幂。原来的端点权要同时乘上 $u^{-i\tau},p^{i\tau}$ 和对应的特征。分母比值相位依旧是 $(V/W')^{i\tau}$。

该平均与**精确命中支**之差为

```math
\boxed{O(B^{-0.04}QH/X).} \qquad (1)
```

常数与中心无关。特别可取 $N=1$， $\chi=1$，不需要带中心特征的迹公式。取 $N=M$ 时平均尺度只有约 $B^{36.35}$。

## 提升数同时整除行列式

写 $f=Mt=NL$， $V=tv,\ W'=tv'$。由[两支分离](361-layer-gap.md)，非精确时 $v,v'\asymp R=QY/t$，均至少为 $X/(2Q)$，故 $R\gg Q$。固定 $u,p$。由

```math
p+u\eta=Nb,\qquad v'+v\eta=NLc
```

得到

```math
pv-uv'=Nk,\qquad k=vb-uLc,\qquad
\ell=(v,L)\mid k .
```

若 $k=0$，则 $u\mid v$，与非精确支的 $0 < |e| < u$ 及 $e=uc_1-yv$ 矛盾。实窗给出 $0 < |k|\ll K_0=QR/(NA)$。给定 $v,v'$ 后， $\eta$ 的模 $N$ 剩余类已定。将 $\eta=\eta_0+Nx$ 代入第二个同余，若有解， $x$ 在模 $L$ 下至多有 $\ell$ 个解。这里已允许非单位。

按 $\ell\mid L$ 计数。非零 $k$ 有 $O(K_0/\ell)$ 个。给定 $k$ 后，整数解 $(v,v')$ 沿 $(u,p)$ 步进。因 $(u,\ell)=1$，条件 $\ell\mid v$ 把步长再扩大 $\ell$ 倍，故有 $O(1+R/(Q\ell))$ 对。于是总计连同提升在内至多为

```math
\sum_{\ell\mid L} O\left(\frac{K_0}{\ell}
 \left(1+\frac R{Q\ell}\right)\ell\right)
\ll B^{o(1)} K_0 R/Q.
```

这一步对 $N=1$ 也成立。即使不利用步长扩大， $\ell\mid k$ 本身已经抵消了提升数。

## 误差与精确项

两个误差绝对值至多 $E=CQR/X$，每个误差各自决定一个分子。两组素数合计有 $O(H^2)$ 对。用层的归一化，对固定 $t$ 所得至多

```math
\ll B^{o(1)}
\frac{H^2}{MtR^2}\frac{QR}{NA}\frac RQ E^2
\ll B^{o(1)}\frac{QH}X\frac HM\frac{ER}{NAt}.
```

整个[参数邻域](338-prime-triangle.md)中， $R\ll B^{101.311}$， $E\ll B^{10.39}$， $H/M\ll B^{-0.6995}$。故合计 $t$ 后附加指数小于 $-0.04$。在精确支， $v=u,\ v'=p$， $\eta\equiv-p/u\bmod f$，所有新因子都等于一。圆周窗截尾一致可忽略，因为所有新增相位模长为一。这证明了 (1)。

因此只需在**一种**上述选择下对完整和的平均证明第 360 轮的预算，仍允许损失 $B^{0.15}$。也可以把这个充分条件要求为原权的单侧上界。此处没有从平均推出任一单个频率的上界。下一步取平凡特征，逐个核对长元迹公式的指标与符号，并检查实频率在两个积分变换变量中的位置。

[WindowShift.lean](../lean/WindowShift.lean) 的 `B33.ws_det`、`B33.ws_div`、`B33.ws_grid`、`B33.ws_mass`、`B33.ws_norm`、`B33.ws_equal`、`B33.ws_budget` 核验行列式恒等式、整除、格点步长、重数上界、归一化、精确相位与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WindowShift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。层公式与解析估计未形式化，完整命题未证。
