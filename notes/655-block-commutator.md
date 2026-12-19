# 单块交换子的内积与五块乘积的取模损失

**第 655 轮，2026-12-19。** 用[第 652 轮](652-ratio-block.md)的实矩阵 $`C_j,V_5`$ 和[第 653 轮](653-ratio-mellin.md)的特征差。设 $`N=q-1`$，$`D=\lceil B^{30.8}\rceil`$，$`D_\chi`$ 为对角元 $`\chi(X)`$ 组成的矩阵。把 $`V_5`$ 定义中的每个 $`C_j`$ 换成逐项绝对值，所得矩阵记为 $`V_5^+`$。当第二盒大小与 $`K`$ 同阶时，对**每个非主特征**都有

```math
 \boxed{\frac{\|[D_\chi,V_5^+]\|_{\rm HS}^2}{2N}
 \gg qK^5(K/D)^5 .} \qquad (1)
```

原差值恰为把左边的 $`V_5^+`$ 换回 $`V_5`$ 所得。中心多出的因子为 $`B^{46}`$ 量级。这排除了在[第 654 轮](654-ratio-sieve.md)先对每个五块乘积取模的做法。原带符号估计仍然开放。

## 一个共同的概率权

令 $`\mu(X,Y)=(1-\Re\chi(X/Y))/N^2`$。非主特征的总和为零，所以这是概率权。对任意矩阵 $`V`$ 有

```math
 \frac{\|[D_\chi,V]\|_{\rm HS}^2}{2N}
 =N\mathbb E_\mu |V(X,Y)|^2.
```

这是因为交换子逐项为 $`(\chi(X)-\chi(Y))V(X,Y)`$。五个因子按同一位置逐项相乘。记 $`m_j=|S_j|`$，$`c=1+1/q`$，定义

```math
 T_\chi(w,v)=\sum_{X\ne0}\chi(X)F_{Xw}F_{Xv}.
```

展开实核，用[第 651 轮](651-mid-orth.md)的完全正交，得

```math
 N^2\mathbb E_\mu C_i C_j=
 \sum_{w\in S_i,v\in S_j}
 \left((q{\bf1}_{w=v}-c)^2-|T_\chi(w,v)|^2\right). \qquad (2)
```

## 异列的完全扭曲

写 $`a=c_0/w,b=c_0/v`$。将 $`X`$ 换为 $`1/z`$，展开两个二阶和，内部变量记为 $`x,y`$。对 $`z`$ 求和给出 $`\tau(\bar\chi)\chi(a/x+b/y)`$，字符在零处延拓为零。若 $`x+y=0`$，当 $`a=b`$ 时逐项为零，否则对 $`x`$ 求和也为零。其余取 $`s=x+y,u=x/s`$，则

```math
 \frac ax+\frac by=\frac{a+(b-a)u}{su(1-u)},\qquad
 T_\chi(w,v)=\frac{\tau(\bar\chi)^2}q
 \sum_u\chi(a+(b-a)u)\bar\chi(u(1-u)).
```

这里 $`s`$ 遍历非零元，$`u`$ 原来排除零和一，补回时两项均为零。相同列由[第 630 轮](630-kernel-isometry.md)得模长至多 $`\sqrt q`$。异列时令 $`e>1`$ 为特征阶，将多项式

```math
 (a+(b-a)u)(u(1-u))^{e-1}
```

提出首项系数。它有三个不同根，其中 $`a/(a-b)`$ 是单根，故首一部分不是 $`e`$ 次幂。用[乘法特征 Weil 界，定理 A.1](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/subgraphs-of-the-projective-norm-graph/0E40F7783A6A1E41E4D7285DCEDB6DDB)得 $`|T_\chi|\le2\sqrt q`$。于是 (2) 给出

```math
 N^2\mathbb E_\mu C_i C_j
 =q^2m_i{\bf1}_{i=j}+O(qm_i m_j).
```

因此对与行坐标无关的任意复数 $`b_j`$，平方均值 $`\mathbb E_\mu|\sum b_j C_j|^2`$ 等于 $`(q/N)^2\sum m_j|b_j|^2`$，误差至多常数乘 $`|S|\sum m_j|b_j|^2/q`$。这里只用了加权柯西。其余四个位置的乘积依赖行坐标，不能直接作为这些系数。

## 五个位置的下界

由上式 $`\mathbb E_\mu C_j^2\gg m_j`$。又 $`\mu\le 2/N^2`$，按[第 631 轮](631-dilation-moment.md)末节对同一组的四个列频率展开，配等的至多常数乘 $`m_j^2`$ 组，其余每组两份完整相关的乘积为 $`O(q)`$，故

```math
 \mathbb E_\mu C_j^4\ll m_j^2+m_j^4/q\ll m_j^2 .
```

取充分大的固定常数 $`A`$，令 $`t=A\sqrt D`$，$`a_j=\min(|C_j|,t)`$，$`s=\sum_j a_j`$。用 $`t^3\min(x,t)\ge t^2x^2-x^4`$ 和 $`m_j\le 2D`$，得 $`\mathbb E_\mu a_j\gg m_j/\sqrt D`$，从而 $`\mathbb E_\mu s\gg K/\sqrt D`$。在集合 $`s\ge60t`$ 上，这个一阶矩仍保留至少一半，因为 $`D=o(K)`$。

在 $`s^5`$ 的展开中，指定两个位置的组号相差至多一时，其总贡献至多 $`3ts^4`$。十对合计至多 $`30ts^4`$。在上述集合上遂有 $`V_5^+\ge s^5/2`$。将 $`s`$ 在集合外置零后用詹森不等式，得到

```math
 N\mathbb E_\mu |V_5^+|^2\gg N(K/\sqrt D)^{10},
```

即 (1)。各位置之间没有假定独立性。短幂覆盖至少需要一个非主特征，因此选择生成元也无法消除此损失。取 $`5`$ 到 $`31`$ 的九个素数，枚举全部非主特征和非零有序参数对，共 69492 例，完全扭曲公式的浮点误差小于 $`4\cdot10^{-14}`$。该实验只核对公式。

下一步保留组间符号，用短加法和的模平方给实际行加权，检验能否只估八个分离位置。

[BlockCommutB.lean](../lean/BlockCommutB.lean) 的 `B33.bblockcomm_weight`、`B33.bblockcomm_phase`、`B33.bblockcomm_diag`、`B33.bblockcomm_cut`、`B33.bblockcomm_five`、`B33.bblockcomm_loss` 核验交换子权、一般域分式、单块对角、截尾、冲突吸收和损失因子。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BlockCommutB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
