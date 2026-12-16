# 用长正平移在每个实频率筛出目标分母

**第 377 轮，2026-12-17。** 上轮用很大的实频率区分相邻比值。换一种用法，把[各端伸缩](375-single-centre.md)推广到远大于原整数的正指标。结果是对任意实数 $\tau$，在求频率平均之前，几何侧已只剩目标层，误差为任意次幂小。这里保留新的积分权，尚未从中提取所需系数。

## 两个端点的权

沿用[上轮](376-finite-band.md)的 $B,Y,F,U_\circ,V_\circ,D_j=M V_j$ 及 $d_1,d_2$，另取

```math
R=B^{10.4}/\sqrt Y,\qquad N=nR .
```

也可以先试 $R=B^{11}$，它满足下文所需的两个间隔，但在较大的 $Y$ 上会增加微分代价。对固定 $\phi\in C_c^\infty(1,2)$，把第 369 轮的平移系数换成

```math
b_u^a(k)=\frac{\phi(k/N)}{N}
 \sum_{c=1}^{u-1} e(((a-1)n-k)c/u),\qquad a=\pm1 .
```

另一端独立使用 $\psi$ 和符号 $b$。令 $U=n+k,\ V_0=n+l,\ r=U/n,\ r'=V_0/n$。在[第 375 轮](375-single-centre.md)的完整谱矩阵中仍取测试函数 $F_{r,\tau}$ 和 $F_{r',\tau}$。对固定 $u,p$ 定义

```math
D^{a,b}_{up}(\tau)=
\sum_{k,l}b_u^a(k)b_p^b(l)
 (p/u)^{i\tau}(U/V_0)^{i\tau/3}
 \left(P_\tau^*(k,l)-1_{k=l}\|F\|^2\right).
```

此处 $u,p$ 属于同一单位类的两组不交素数。 $U/V_0$ 仍在 $[1/2,2]$，且 $r,r'>1$，测试支集两个坐标的下端不减。故极化后短元照旧消失。两处伸缩仍等距，扣去的对角是精确的。

## 保留两个正变量

按上轮完成变量替换，暂记 $a_0=U_\circ/u_0,\ b_0=V_\circ/v_0$。除去实比值幂后，含平移的实相位是 $e(-L)$，其中

```math
L=s u_0 x+t r v_0 y+b_0 p_2+r'a_0 p_1 .
```

其余扭曲 $\exp(i\tau\log(Q_0/P)/2)$ 与 $u_0,v_0$ 无关。这是下文对 $\tau$ 一致的原因。两个对数导数为

```math
\partial_{\log v_0}L=t r v_0 y-b_0 p_2,\qquad
\partial_{\log u_0}L=s u_0 x-r'a_0 p_1 .
```

由上轮全支集计算， $|b_0 p_2|\ll\sqrt Y d_2$， $|u_0 x|\ll\sqrt Y d_1$， $a_0\asymp\sqrt Y d_1^2/d_2$。因此可把积分限于

```math
|y|\le B^{0.04} d_2/R,\qquad
|p_1|\le B^{0.04} d_2/(R d_1) .\qquad (1)
```

第一条不满足时，第一导数内的第一项支配另一项，绝对值至少为常数乘 $B^{0.04}\sqrt Y d_2\ge B^{0.03}$。第二条不满足时，对第二个对数导数用同样论证，支配项换成第二项。更高的同变量导数也只改变两个符号。对数振幅导数不损失新的幂，因测试自变量仅含 $u_0,v_0$ 的一次幂或逆。两条限制都不依赖这两个正变量，可以直接对每个固定的 $x,y,w$ 分部。所有求和大小与积分体积只有固定幂，故误差可为 $O_A(B^{-A})$。这也适用于之后把 $k/N,l/N$ 换为连续变量的积分。

## 在圆周还原平移

设上三角的两个大指标所乘的圆周坐标为 $\alpha,\beta$，有限和相位含 $e(tU\alpha+sV_0\beta)$。[细分层公式](353-fine-weyl.md)中层 $Mh$ 的两个既约分母是 $V_1/h,V_2/h$。原平移的幂相位已经消掉，剩下 $\exp(i\tau\log(pV_1/(uV_2)))$。求和 $k,l$ 分别在下列坐标取样，

```math
t(\alpha-v_0 y/n),\qquad s\beta-a_0 p_1/n .
```

第一处坐标的位移由 (1) 控制在 $O(B^{0.04}/(M R\sqrt Y V_1))$ 内，第二处是同样的 $V_2$ 界。比较未移动的 $t\alpha$ 和 $c/u$，若不相等则距离至少 $1/(uV_1)$。注意

```math
\frac{B^{0.04}u}{M R\sqrt Y}\ll B^{-0.0596},
\qquad
\frac{N}{uV_1}\gg \frac{M RY}{u}\gg B^{0.0896},
```

因为 $V_1\ll n/(YM)$， $u\ll B^{85.0001}$， $M\gg B^{74.6997}$， $\sqrt Y\ge B^{-0.01}$。另一端相同。故移动后仍至少保留一半间隔。

用负号傅里叶变换，泊松公式给出

```math
\frac1N\sum_k \phi(k/N)e(kz)=\sum_{j\in\mathbb Z}\widehat\phi(N(j-z)).
```

因此两个端点任一不等就有任意次幂衰减。相等时仅留下最近的整数副本，产生 $\widehat\phi(tRv_0 y)$ 与 $\widehat\psi(Ra_0 p_1)$。中心常数相位把 $e(tn\alpha+sn\beta)$ 改为 $e(atn\alpha+bsn\beta)$。两个既约分母强制 $V_1=hu,\ V_2=hp$，故实比值幂等于一。由支集有 $h\ll B^{16.3204}$，素模与 $Mh$ 互素。

## 剩下的一层与两个连续平均

记 $\mathcal J_{s,t}(r,r';\tau)$ 为去掉比值幂后的长元变换，仍含外部 $1/(U_\circ V_\circ)$，不乘 $\tau/(2\pi)$。此时 $D_1=Mhu,D_2=Mhp$，只有 $L$ 依赖 $r,r'$。把两个傅里叶因子各写回积分，放宽 (1) 时再次用上述分部，得到

```math
\begin{aligned}
D^{a,b}_{up}(\tau)
={}&\sum_{h\ge1}\frac1{(Mh)^2up}
 \sum_{s,t=\pm1} S^*_{bs,at}\\[2pt]
&\quad\times\iint\phi(z)\psi(z')
 \mathcal J_{s,t}(1+Rz,1+Rz';\tau)\,dz\,dz'
 +O_A(B^{-A}).
\end{aligned}
```

这里 $S^*$ 与[第 369 轮](369-sign-window.md)相同。只对准确的圆周命中使用了该有限和。公式对所有实频率一致，没有把极限移入谱分解。按原权合计仍是任意次幂小的误差。

这次缩窄圆周窗会改变两端指标及谱测试函数。仅凭两端系数范数还不能给出所需的交叉估计。下一步在精确层上核算剩余实积分的导数，并检验能否以较小频率保留四个指定的符号系数。

[WideShift.lean](../lean/WideShift.lean) 的 `B33.wsft_gap`、`B33.wsft_grid`、`B33.wsft_nonstat`、`B33.wsft_mod`、`B33.wsft_window`、`B33.wsft_exponents`、`B33.wsft_variable` 核验间隔比较、位移后距离、导数支配、比值化简、中心相位及两种伸缩的指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/WideShift.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
