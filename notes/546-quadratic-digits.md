# 从普通区间换到二次数字集合

**第 546 轮，2026-12-17。** [第 545 轮](545-affine-sample.md)随机改变斜率与平移。若斜率固定，令 $`z(t)=e_q(at)`$，其中 $`a`$ 是该斜率，$`e_m(x)=\exp(2\pi\mathrm i x/m)`$。则真和为零，而任意平移下区间补权和的模为

```math
 \frac qm\left|\sum_{j=0}^{m-1} e_q(j)\right|\sim q
 \quad(m=o(q)).
```

故不能只凭任意系数的二矩复用该轮的 $`O((q/m)\sum|z|^2)`$ 方差界。零处删掉也不改变数量级。这个例子只限制一般向量的估计，未必由实际分离权产生。

## 模素数平方的集合

取奇素数 $`P`$，$`[u]_P`$ 为最小非负代表，置

```math
 G=\{iP+[i^2]_P:0\le i < P\}\subset\mathbb Z/P^2.
```

每个高位恰有一点。证明

```math
 \max_{P^2\nmid h}\left|\sum_{a\in G}e_{P^2}(ha)\right|
 \ll \sqrt P\log P,\qquad
 \max_{d\ne0}\#\{(a,b)\in G^2:a-b=d\}\le2 .
```

第一式中将 $`v\mapsto e_{P^2}(hv)`$ 在 $`0\le v<P`$ 展开为模 $`P`$ 加法字符。系数为

```math
 c_j=P^{-1}\sum_{v=0}^{P-1}e_{P^2}((h-jP)v),\qquad
 \sum_j |c_j|\ll\log P.
```

后者用几何级数，按 $`\|h/P^2-j/P\|`$ 递增排列，除最近点外依次付调和级数。原和为 $`\sum_j c_j\sum_i e_P(ji^2+hi)`$。当 $`j=0`$，若 $`P\nmid h`$ 则内和为零，若 $`P\mid h`$ 则 $`c_0=0`$。其余内和模长恰为 $`\sqrt P`$，因为平方后移位 $`d`$ 的线性系数为 $`2jd`$，只有零移位保留。

第二式写 $`d=tP+r`$，$`0\le t,r<P`$。低位相减是否借位给出 $`i-j=t`$ 或 $`t+1\bmod P`$。零高位差模 $`P`$ 会给出同一点，故只考虑非零差。由 $`(i-j)(i+j)=r\bmod P`$，每个差唯一确定和，从而唯一确定两点。

## 为平移留间隙

任取正整数 $`T`$，$`4T<P^2`$。把与其他点的圆周距离小于 $`2T`$ 的点全删去，至多删 $`8T`$ 点，直接对正负短差用第二式即可。若 $`T\ll\sqrt P`$，余集仍有 $`P-O(\sqrt P)`$ 点并保留第一式的量级。它与紧邻的两个长度 $`T`$ 的整数段分别相加，得到互不重叠的平移段。

对 $`P=5,7,11,17,23,31,43,59,83,101`$ 遍历非零差，最大重数均为二。逐频数值计算的最大模长除以 $`\sqrt P`$ 均小于 $`2.09`$。只作有限检查。

下一步将模 $`q`$ 的相位放到这个较细的圆周上，用完整平移正交检查方差，尤其注意两个网格长度不成整倍数。

[QuadRootB.lean](../lean/QuadRootB.lean) 的 `B33.bquadro_gauss`、`B33.bquadro_gap`、`B33.bquadro_carry`、`B33.bquadro_unique` 核验平方差、数字次序、差值进位及域上的消去。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/QuadRootB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
