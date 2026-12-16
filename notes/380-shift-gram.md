# 长指标在实际频段上的同端谱平方

**第 380 轮，2026-12-17。** [第 372 轮](372-probe-norm.md)先固定整数再令频率增长。现在对[第 379 轮](379-common-height.md)的整端向量，在 $L=B^{27}\le\tau\le2L$ 上取得一致的平方估计。这里使用 [第 378 轮](378-null-band.md)的 $R,N,Y$，允许 $Y$ 随 $n$ 改变。

## 主项

取同一允许单位类内任意素数子集， $u\asymp Q$，元素个数为 $O(H)$， $u\nmid 2n$。令 $\phi$ 为任意实光滑窗，紧支在 $(1,2)$，不要求积分为一。用第 379 轮的 $E_u^a$，定义

```math
Z_j(\alpha)=\sum_u\alpha_u u^{-i\tau}\frac{E_u^++(-1)^j E_u^-}{2},
\qquad j=0,1.
```

此处 $j$ 仅为半和、半差的编号。仍用 $F(y,v)=Y f_0(y/\sqrt Y,v/\sqrt Y)$， $f_0$ 的支集在固定正紧集内。存在固定有限阶 $d$，使对任何复系数一致有

```math
\boxed{\begin{aligned}
\int |Z_j(\alpha)|^2\,d\varpi
={}&\frac{\|\phi\|_2^2\|F\|^2}{N}
 \sum_u|\alpha_u|^2\frac{u-1-(-1)^j}{2}\\[2pt]
&+O\left(B^{-11.28}\frac QN\lVert\alpha\rVert_2^2
 \|\phi\|_{C^d}^2\|f_0\|_{C^d}^2\right).
\end{aligned}}\qquad (1)
```

先设两个光滑范数至多为一。对角是 $k=l$，上面的幂相位在相同素数时也相消。圆周上不同的分数相隔 $\gg Q^{-2}$， $N/Q^2\gg B^{7}$。对 $\phi^2$ 用泊松公式，交叉的两个不同分数可略，阶数取足以吸收全部点数与目标精度的固定值。相同分数只能来自同一素数。各中心模平方之和为

```math
\sum_{c=1}^{u-1}\frac14|1+(-1)^je(-2nc/u)|^2
=\frac{u-1-(-1)^j}{2}.
```

## 长元实积分的绝对上界

先对平移求和，再估计每个 $u,p,h$。第 377 轮的筛选对 $u=p$ 仍成立，因为两个网格各自和目标分数比较，只用到本端素数与 $Mh$ 互素。短元消失，精确命中仍要求 $D_1=Mhu,D_2=Mhp$。记 $D=n/(MhQY)$，则 $D\gg1$， $U_\circ,V_\circ\asymp YD$。

对[第 377 轮末式](377-wide-shift.md)中已把两端平移连续平均后的 $\mathcal J$，有

```math
\left|\iint\phi(z)\phi(z')
 \mathcal J_{s,t}(1+Rz,1+Rz';\tau)\,dz\,dz'\right|\ll L^{-1}.
```

给出不需多项展开的证明。取第 378 轮两条零线坐标 $A,C$，先截到 $|\xi|,|\eta|\le 2B^{-10.3}$，舍弃项可取为 $O(B^{-100})$。记 $K=B^{10.4}$。除去 $d\log u_0 d\log v_0 dw$ 和横向相位 $\exp(-i\tau AC/2)$ 后，振幅 $G$ 满足

```math
|\partial_C^b G|\ll D^{-1} K^b(1+K|C|)^{-2},
\qquad b=0,1,2 .
```

确实，两个测试函数共给 $Y^2$，外部因子为 $O((YD)^{-2})$，横向雅可比及其定阶导数给 $O(D)$。按第 378 轮，固定 $A$ 时剩余指数相位的导数花费至多 $K$，两处傅里叶因子的自变量模长分别与 $K|\eta|,K|\xi|$ 可比，求导后仍能保留所示衰减。因而先对 $C$ 分部零次或两次得

```math
\left|\int G e^{-i\tau AC/2}\,dC\right|
 \ll (DK)^{-1}(1+L|A|/K)^{-2}.
```

再对 $A$ 积分得 $O(1/(DL))$。 $w$ 的长度至多为 $O(D)$，两个正对数变量的范围有界，证毕。

## 合计两类有限和

令 $f=Mh$。由[第 353 轮式 (1)](353-fine-weyl.md)及[第 369 轮](369-sign-window.md)的符号替换，两素数不同的情形用素模 Weil 界得 $|S^{\ast}|\le 4f\sqrt{up}$。若 $u=p$，两个局部参数均为零，原来的普通和都是 $-1$，故 $S^{\ast}=f$。这里没有从两素数互异时的最大公因数推断层号，用的是两个已筛出的既约分母。

于是每对素数的长元总量在不同和相同时分别至多为常数乘

```math
\frac{\log B}{MQL},\qquad
\frac{\log B}{MQ^2L}.
```

使用 $(\sum|\alpha_u|)^2\ll H\lVert\alpha\rVert_2^2$。相对于 $(Q/N)\lVert\alpha\rVert_2^2$，所需比较为

```math
\frac{NH\log B}{MQ^2L}
\ll B^{176+10.41+74.0002-74.6997-2(84.9999)-27}\log B
\ll B^{-11.28}.
```

所有筛选和截断只需固定负幂精度。按上两轮的分部取足够多的固定阶，重标两个光滑范数，得到 (1)。

## 距离所需上界

同样的长元估计也适用于不交素数集的两端，权模长至多一时得 $O(H^2\log B/(MQL))$。与第 378 轮式 (2) **常数投影**的预算相比，中心参数下两者之比的幂指数仍为

```math
176+74-74.7-170-0.21=5.09 .
```

其余投影还要利用符号消去。可见主项虽已明确，直接对同端平方使用柯西仍会保留过大的对角。下一步把[第 373 轮的两个算子](373-wall-pair.md)用于整个向量，检验其谱定位能否对长平移一致。特别要控制第二个势函数随指标产生的变化。

[ShiftGram.lean](../lean/ShiftGram.lean) 的 `B33.sg_scale`、`B33.sg_diagonal`、`B33.sg_layer`、`B33.sg_row`、`B33.sg_ratio`、`B33.sg_margin`、`B33.sg_potential` 核验实积分尺度、对角系数、同素数层、有限和柯西及指数运算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ShiftGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整命题未证。
