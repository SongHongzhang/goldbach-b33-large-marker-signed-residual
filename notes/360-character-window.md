# 完整长元和只需检验两族特定的平移系数

**第 360 轮，2026-12-16。** [上轮](359-ratio-cutoff.md)给出的比值条件可以通过一次乘法特征平均和一次实频率积分实现。这两步的系数绝对质量均有界。两个圆周窗的平移系数范数相乘后，距离所需的预算还有正幂余量。下面写出足够的估计，并给出不能把系数任意化的例子。

## 几何侧与平移向量

沿用上轮全部参数，记 $K=\lfloor B^{175.98}\rfloor$。把同一单位类 $e\bmod j$ 中允许的素数分成两个不交集合，分别使用模长至多一的权 $\alpha,\beta$。定义

```math
b_\alpha(k)=\frac1X\widehat\psi(k/X)
 \sum_u\alpha_u(u1_{u\mid k}-1),\qquad |k|\le K .
```

另一侧 $b_\beta(l)$ 同样定义。傅里叶变换取负号。设 $\chi$ 是模 $M$ 的任意乘法特征，在水平 $M$ 的完整长元和中插入 $\chi(g_{33})$，记所得和为 $\mathcal L_{M,\chi}$。这是群特征，因为模 $M$ 最后一行的前两项为零。它也不依赖于双陪集代表的选取。

取 $1\ll Y\ll Z$，固定光滑紧支函数 $\Phi,\Psi$，支集在正半轴内。令

```math
\begin{aligned}
\mathcal B_{\chi,\tau,Y}(b,c)
={}&\sum_{V,W'\ge1}
\frac{\Phi(V/(QY))\Psi(W'/(QY))}{M^2VW'}
 (V/W')^{i\tau}\\ &\times \sum_{|k|,|l|\le K} b(k)c(l)
\mathcal L_{M,\chi}((a+l,1),(-a+k,1);MV,MW').
\end{aligned}
```

一个足够的条件是对 $|\tau|\le B^{36.41}$ 及上述两族向量一致证明

```math
\boxed{
|\mathcal B_{\chi,\tau,Y}(b_\alpha,b_\beta)|
\ll B^{0.15}\frac{QH}{X}.} \qquad (1)
```

这里采用[第 353 轮](353-fine-weyl.md)的指标顺序。只需两处固定的光滑截断，允许在第一处再乘一个归一化变量的实频率相位，隐常数可随这个额外频率按固定幂增长。没有假设任意权都能作迹公式的变换。

## 为什么 (1) 足够

先按同类分组。为限制 $u\ne p$，每个素数独立等概率放进左集或右集，取左到右的有序对并乘四再平均。每个互异有序对都以正确系数出现。这样不必另加对角项。

上轮式 (2) 中的辅助单位指示函数为

```math
\mathbb E_\chi \chi(-1)\chi(g_{33})
 \chi(u)\overline{\chi(p)}.
```

将 $\omega(A\log(pV/(uW')))$ 作傅里叶反演。实变量的密度是 $(2\pi A)^{-1}\widehat\omega(\tau/(2\pi A))$，绝对积分为常数，尾部 $|\tau|>B^{36.41}$ 小于任意固定负幂。相位分成 $(V/W')^{i\tau}u^{-i\tau}p^{i\tau}$。后两项和两个素数处的特征一起放入端点权。

在分开上述实变量之前，先对 $V/Q\asymp Y$ 作光滑倍比切分，因比值窗可插入 $W'/Q\asymp Y$ 上恒为一的稍宽截断。令 $s=V/(QY), r=u/Q, t=p/Q$。剩下的 $F_{u,p}(V/u)$ 含有

```math
\frac YJ\frac sr\,
 \widehat W\left(\pm\frac YJ\frac{s}{r^2t}\right).
```

还要乘上轮的上下端截断。选择它们分别在固定尺度和 $Z$ 尺度过渡。于固定紧区间内，任意固定阶导数均为 $O_{i,N}((Y/J)(1+Y/J)^{-N})$，来自变换的快速衰减。补上固定光滑截断后用三变量傅里叶级数分离 $s,r,t$。系数绝对和即使再带任意固定次频率幂，仍满足同样的量级。对 $Y$ 合计为 $O(1)$。这解释了 (1) 中额外实频率的约定。

在圆周变量上，完整分子和给出

```math
\sum_{y=1}^{u-1} e(-ky/u)=u1_{u\mid k}-1 .
```

所以 $b_\alpha$ 正是 $\sum_u\alpha_u C_u$ 的截断傅里叶系数。因 $K/X$ 有固定幂增长，尾部可压到任意固定负幂。两处截尾操作遇到的模数、层、有限和长度及权的总量都只有固定幂大小，故累积误差可忽略。

不同既约分数至少相距 $1/(4Q^2)$，各窗不交。每类至多 $O(H)$ 个素数，故由 Parseval，

```math
\|b_\alpha\|_2^2\le\frac{\|\psi\|_2^2}X
 \sum_u|\alpha_u|^2(u-1)\ll QH/X .
```

同理适用于另一侧。此式只核算尺度，未推出 (1)。假设 (1)，对至多 $j$ 类合计得到

```math
B^{0.15}Q^2/X\ll (H/M)B^{-5.06}.
```

中心左侧指数为 $-5.78$，上轮所需的是 $-5.75$。这已包括对实频率分离的代价。也可以保留特征与实频率的联合平均，只证相应的平均界。

## 任意向量版本存在反例

若把 (1) 放大到任意向量，右端改为 $B^{0.15}\lVert b\rVert_2\lVert c\rVert_2$，则为假。取平凡特征、 $\tau=0$，两处相同的非负非零光滑截断。令两个向量都等于 $K^{-1/2}\lambda(k/K)$，其中 $\lambda$ 是支集在 $(-1,1)$ 且积分为正的光滑函数。范数有界，所对应的三角多项式在零点为常数倍的 $\sqrt K$，在其他网格点小于任意固定负幂。后者由分部求和得到，因为非零点离整数至少为 $1/\max(V,W')$，而 $V,W'\ll QZ$ 远小于 $K$。

两坐标都为零强制两个既约分母都是一，即 $V=W'=t$。在层 $Mt$ 中辅助单位唯一为负一，两个模一的和均为一，剩下因子 $Mt$。故此时

```math
\mathcal B_{1,0,Y}(b,b)\asymp
\frac K M\sum_t\frac{\Phi(t/(QY))^2}{t}
\asymp K/M .
```

中心指数为 $101.28$。其他坐标的贡献任意小，无法抵消它。所需的素数向量在零点却只有截尾误差，因为所有分子均非零。这个例子排除了无条件使用全空间算子范数的做法。下一步核对目标向量能排除的分母范围，以及其余大分母是否有新的集中现象。

[CharacterWindow.lean](../lean/CharacterWindow.lean) 的 `B33.cw_ratio`、`B33.cw_mellin`、`B33.cw_partition`、`B33.cw_ramanujan`、`B33.cw_local`、`B33.cw_merge`、`B33.cw_budget` 核验比值、对数分离、二分代数、去零项、零坐标归一化、合计与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CharacterWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。有限和变换、范数和反例的解析论证未形式化，(1) 与完整命题未证。
