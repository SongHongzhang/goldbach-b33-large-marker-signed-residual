# 移出多项式零点邻域后同时平移四个频率

**第 670 轮，2026-12-19。** [第 669 轮](669-block-transport.md)的切片估计还能处理任意有界次数实多项式的零点邻域。令 $`x=(k,k',w,v)`$，$`D=\lfloor K\rho\rfloor`$，沿用[第 668 轮](668-gram-mask.md)的 $`\rho,\mathcal B,T`$。令 $`I`$ 为原来的同一有符号整盒，整数端点为 $`-K_0,K_0`$，不含零。记

```math
 S_h(x)=F_{kw}F_{k'w}F_{kv}F_{k'v},\qquad
 T=\mathbb E_q\sum_h\sum_{x\in I^4} S_h(x).
```

每个素数、每个实际行可分别指定一族非零实多项式，个数至多任意小幂，次数有统一常数界。系数无需高度限制。下文的保留集 $`G_{q,h}`$ 对所有平移共用。

## 只剔除有短切片的部分

把各坐标 $`x_i`$ 和 $`x_i\pm K_0`$ 也列入多项式族，再添上所有不恒为零的偏导数，包括各阶混合偏导数。对每个所得多项式 $`P`$ 及每个方向 $`i`$，移出

```math
 \partial_i P(x)\ne0,\qquad |P(x)|\le 16D\,|\partial_iP(x)|. \qquad (1)
```

$`G_{q,h}`$ 为 $`I^4`$ 中避开全部 (1) 的点。

固定另三个坐标，考察一元多项式 $`p(t)`$。若它恒为零或常数，第一项条件使切片为空。若次数为 $`s\ge1`$，写复根为 $`z_1,\ldots,z_s`$，按重数列出。除根外，

```math
 \frac{p'(t)}{p(t)}=\sum_{j=1}^s\frac1{t-z_j}.
```

满足 (1) 的实数必在某个根的 $`16sD`$ 邻域中，否则上式的模严格小于 $`1/(16D)`$。包括根在内，命中的整数总数为 $`O_s(D)`$。在任意坐标方向，(1) 都是有界次数一元多项式的符号条件，只能在有限个根处分段。恒零多项式按恒定真值处理。因此可用第 669 轮的多方向并集估计。

## 混合偏导数与重根

保留点满足 $`16D|\partial_i P(x)|\le |P(x)|`$，即使左端为零也成立。沿任一偏导链迭代，得

```math
 (16D)^{|\beta|}|\partial^\beta P(x)|\le |P(x)|.
```

若链中出现恒零多项式，后续导数全为零。反过来，取最高次单项式相应的偏导数，得到非零常数，故 $`P(x)\ne0`$。这也说明为什么只检查初始多项式的一阶导数会漏掉重根。

对 $`\|u\|_\infty\le D`$，按总次数合计多元泰勒公式，

```math
 \frac{|P(x+u)-P(x)|}{|P(x)|}
 \le\sum_{j=1}^{\deg P}16^{-j}
 \sum_{|\beta|=j}\frac1{\beta!}
 =\sum_{j=1}^{\deg P}\frac{4^{-j}}{j!}\le\frac13 .
```

因此整个实立方体上均无零点，所有这些多项式都保持符号。其倒数的相对变化至多 $`1/2`$。对坐标与两端点使用这一结论，得整数平移后 $`x+u\in I^4`$。这里的稳定性只涉及实多项式，不能据此断言模素数倒数接近或二阶和近似不变。

## 把平移送入四个核

逐 $`q,h`$ 任取支于整数立方体 $`[-D,D]^4`$ 的概率权 $`\nu_{q,h}`$，可在四个方向间相关，但同一行内不随 $`x`$ 改变。定义

```math
 T_\nu=\mathbb E_q\sum_h\sum_{x\in G_{q,h}}
 \sum_u \nu_{q,h}(u) S_h(x+u).
```

有纸面归约

```math
 \boxed{|T-T_\nu|\ll_\circ\sqrt{\mathcal B T},\qquad
 T_\nu\ll_\circ\mathcal B\quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (2)
```

先在每个 $`q,h`$ 选一个平移。令 $`y=x+u`$，在原盒中剩下的缺项恰由 $`y-u\notin I^4`$ 或 $`y-u`$ 命中 (1) 给出。第一类在相应坐标上只有两端长至多 $`D`$ 的区间及可能移到零的单点。第二类是平移后的同一多项式检验，仍有同样的短切片。第 669 轮允许切片逐行变化，故缺项之和取模后至多 $`O_\circ(\sqrt{\mathcal B T})`$。再对所有行的平移选择取乘积概率的期望，常数一致，得到第一式。第二式由第 668 轮的吸收得到。

例如取多项式为四个分母两两相加、相减所得的式子。每个保留点的整个平移立方体内，四个分母的绝对值次序都固定。中心尺度的可用平移半径为 $`\lfloor B^{30.8}\rfloor`$。式 (2) 左侧的误差控制没有给出 $`T_\nu`$ 本身的上界。

下一步取三个独立短平移，固定第四个坐标。先在每个立方体内部求带符号平均，再对中心取二矩。需要分开两份平移的完全重合、部分重合与真正的非对角项。

[GridShiftB.lean](../lean/GridShiftB.lean) 的 `B33.bgridshift_chain`、`B33.bgridshift_tail`、`B33.bgridshift_sign`、`B33.bgridshift_ratio`、`B33.bgridshift_translate`、`B33.bgridshift_average` 核验偏导链的标量迭代、几何尾界、符号与相对误差、平移逆换元及概率平均上界。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/GridShiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
