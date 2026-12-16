# 在一个列坐标内限制距离

**第 477 轮，2026-12-17。** 对[上轮式 (2)](476-trim-directions.md)所需的全坐标碰撞，可以先去掉一个位置相同或相近的列对。这一步只用四个局部余类，暂时不利用大素数处的投影相等。

## 近距离列对

仍取 $55.99\le s\le56$， $K=B^{s-16}$， $Q=B^{85}$， $P=K^4/Q$， $D=(uv)^2\asymp B^{44}$。固定相异小素数 $u,v\asymp B^{11}$。每列为正整数 $k,w,k',w'\le K$，满足

```math
 kw=\tau^2 k'w'\bmod q,\qquad
 \lambda=((k,k')\bmod u,(w,w')\bmod v)
```

且四个余类都是单位。 $q$ 遍历 $[Q,2Q]$ 内的素数， $\tau$ 遍历各自的非零剩余类。对 $B^{11}\le L\le K$，令 $D_{\rm near}$ 数 $\lambda$ 相同且四个对应位置中至少一个差的绝对值不超过 $L$ 的有序列对。则

```math
 \boxed{\mathbb E_{q,\tau} D_{\rm near}
 \ll B^{o(1)}\left(P+\frac{P^2}{D}\frac{L}{K}\right).} \qquad (1)
```

特别取 $L=B^{34}$、 $c=4s-149$。右端两个指数 $c$ 与 $2c-44+34-(s-16)$ 都至多为 $3c/2-12.5$。在上轮 $\eta=0.75$ 的目标中还剩 $0.75$ 个指数单位。

## 四个不同长度的和

先只看 $k$ 位置。置 $\ell=\lfloor L\rfloor$，以 $\ell$ 的非负整数倍为左端点取长 $2\ell$ 的左闭右开区间，截在 $[1,K]$ 内。按较小坐标所在的长度 $\ell$ 的段选择左端点，即可覆盖两者。记 $r=L/K$，区间至多 $O(1/r)$ 个。

固定区间及 $\lambda$，用 $m$ 表示这组的列数，用 $N$ 表示暂时放开乘积条件的列数。四个变量各自的可选数依次记为 $T_i$，故

```math
 N=\prod_i T_i\ll r K^4/D .
```

如[第 460 轮](460-local-rank.md)，先以一般单位代替 $\tau^2$。令 $S_i(\chi)$ 为各变量上的乘法特征和。平方映射至多二对一，按乘法正交，再在所有非主特征与大素数上用 Hölder，

```math
 \sum_{q,\tau}\left|m-\frac{N}{q-1}\right|^2
 \ll Q^{-1}\prod_{i=1}^4
 \left(\sum_q\sum_{\chi\ne\chi_0}|S_i(\chi)|^8\right)^{1/4}.
```

四次幂的系数都支于 $[1,K^4]$，并不把短区间的上端改为 $L$。每份系数非负，最大值至多为四重约数函数的最大值，总和为 $T_i^4$。因 $K^4<Q^2$，第 460 轮的大筛给出每个括号至多 $B^{o(1)}Q^2T_i^4$。故偏差总和至多 $B^{o(1)}QN$，短坐标的可选数恰好保留一次。

对 $q,\tau$ 取平均后，有 $\mathbb E m^2\ll B^{o(1)}(N/Q+(N/Q)^2)$。这时再合计区间和余类，代价为

```math
 B^{o(1)}\frac D r\left(\frac{Pr}D+\left(\frac{Pr}D\right)^2\right).
```

另三个位置的证明相同，四个上界相加得到 (1)。此前按投影所做的删列只会使计数减少。

还剩四个差都大的情形。下一步把乘积条件和投影条件放在一起，将每份 $(k,w)$ 写作一个平面点，试着沿交叉乘积重新配对。

[CloseColumnsB.lean](../lean/CloseColumnsB.lean) 的 `B33.bccnz_cover`、`B33.bccnz_holder`、`B33.bccnz_mass`、`B33.bccnz_sum`、`B33.bccnz_range` 核验区间覆盖、归一化八次矩不等式、四份质量、分组合计与指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CloseColumnsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
