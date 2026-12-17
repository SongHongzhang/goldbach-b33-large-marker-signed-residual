# 第一列合计后逐项取模的下界

**第 519 轮，2026-12-17。** [第 518 轮](518-row-difference.md)的倒数差计数还可以尝试收紧。这里说明，即使把第一列省到平方根尺度，若随即对每个和取模，中心仍无法达标。下面直接用允许的分离权与实际的同余条件。

## 绝对值在哪里

取 $`Q=B^{85},H=B^{51},K=B^{40},L=B^{11},g=1`$。只用正频率满盒，负频率权可置零。固定素数 $`q\asymp Q`$ 与公共单位 $`b`$。取四个互异素数 $`u,v,i,r\in[L,2L]`$，保留

```math
 (h,uv)=(h',ir)=(w,v)=(w',r)=1,\qquad
 q\mid h^2w-h'^2w'\ne0 .
```

对 $`1\le h,h'\le H,1\le w,w'\le K`$ 及这四个素数求和。记 $`N=HK^2L^2`$。存在一组模长为一的第一列权使

```math
 \frac{qK}{N^2}\sum_{h,h',w,w',u,v,i,r}
 \left|\sum_{1\le k\le K,\ (k,ui)=1}
 \beta_{u,k}\overline{\beta_{i,k}}
 e_{qu}(-bv/(hk)) e_{qi}(br/(h'k))\right|
 \gg B^{-20-o(1)}. \qquad (1)
```

其余权可取一。第二列的两个相位与 $`k`$ 无关，在此绝对值下模长为一。该权对同一 $`q`$ 内所有行、频率和小素数对同时使用。逐 $`q`$ 选权再按 $`Q`$ 归一平均只损失对数。目标指数却须严格低于 $`-27`$。

## 非零进位有多少

先忽略小素数。按 $`h^2w\bmod q`$ 分组，柯西给出至少 $`\lfloor H\rfloor^2\lfloor K\rfloor^2/q`$ 对。由[第 517 轮](517-integer-row.md)的整数等式计数，零进位至多 $`B^{o(1)}HK`$ 对。因 $`HK/q\asymp B^6`$，仍有 $`\gg H^2K^2/q`$ 对。即使先删去每对左侧行列至多 $`B^{0.9}`$ 个指定进位，同样足够。

每组 $`h,h',w,w'`$ 只有有界多个此尺度的素因子，删掉它们仍可由素数定理选 $`\gg (L/\log L)^4`$ 个有序四元组。这样自动满足互素条件。也可以事先把素数等分为四个集合，各位置只选各自集合的元素。

## 同一组权的期望

令所有 $`\beta_{u,k}`$ 独立均匀取四次单位根。对于每个固定的外部指标组，因 $`u\ne i`$，各 $`k`$ 上的两权乘积仍是独立的均匀四次单位根。记内和模长为 $`X`$，允许的 $`k`$ 个数为 $`n\asymp K`$。二次矩只余相同下标，四次矩只余两种匹配，全等的情况减一次。故

```math
 \mathbb E X^2=n,\qquad \mathbb E X^4=2n^2-n.
```

令 $`t=\sqrt n`$，由 $`X(X-t)^2(X+2t)\ge0`$，有 $`3t^2X^2\le X^4+2t^3 X`$，从而 $`\mathbb E X\ge\sqrt n/2`$。各外部组之间不必独立。用期望的线性性，(1) 左侧的均值至少为常数乘

```math
 \frac{qK}{N^2}\frac{H^2K^2}{q}
 \left(\frac L{\log L}\right)^4\sqrt K
 =\frac{K^{-1/2}}{(\log L)^4}.
```

取不低于均值的一组权即证。该下界适用于取模后的非负成本，不能用来下界第 517 轮的平方或原带符号和。

下一步在每个 $`\rho=h^2w\bmod q`$ 上同时保留所有行与小模数对的第一列向量。将整数乘积不同的内积组成矩阵，检验用迹估计控制其算子范数的代价。

[SignFloorB.lean](../lean/SignFloorB.lean) 的 `B33.bsignfl_point`、`B33.bsignfl_moment`、`B33.bsignfl_off`、`B33.bsignfl_scale`、`B33.bsignfl_gap` 核验非负多项式、矩比较、非零进位数量下界的代数步骤、归一化与中心缺口。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignFloorB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。概率和解析推导未形式化，完整命题未证。
