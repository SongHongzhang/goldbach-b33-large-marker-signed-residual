# 用除数配对去掉最小素因子限制

**第 124 轮，2026-12-16。** 沿用[第 123 轮](123-separated-weight.md)的区域、方括号与误差。记 $P(m)=(\log m)\mathbf1_{m\ {\rm prime}}$， $D_\beta(m)=(\log m)C_\beta(m)$。取固定有理数

```math
0.08555\le\beta\le0.12495,\qquad 0\le z\le0.0394 .
```

第 123 轮式 (1) 中每一侧都可以独立改用

```math
\mathbf1_{P^-(m)>n^z}\big(P(m)-D_\beta(m)\big).
```

特别地可置 $z=0$。此时标记系数中原来的素数项恰好抵消截断和在素数上的值。

## 配对在什么地方停下

令 $a$ 为正整数 $m$ 的任意素因子， $B$ 为正整数。则

```math
\boxed{\displaystyle
\sum_{\substack{d\mid m\\d\le B}}\mu(d)
=\sum_{\substack{r\mid m,\ a\nmid r\\r\le B < ar}}\mu(r).}
```

将左边分为含 $a$ 和不含 $a$ 两份。前者写成 $ar$，若 $a\mid r$ 则系数为零，否则为 $-\mu(r)$。又 $a\nmid r$ 且 $r\mid m$ 推出 $ar\mid m$。故配对精确到整数截点，即使 $a^2\mid m$ 也成立。

先取 $\beta=0.12495$， $B=\lfloor n^\beta\rfloor$。改变 $z$ 只影响最小素因子 $a\le n^{0.0394}$ 的标记，它们都不是素数。右边每项的指数 $u=\log_n r$ 满足

```math
0.08555=0.12495-0.0394 < u\le0.12495 .
```

把 $m$ 唯一写成 $arw$（给定 $m,a,r$ 后），则 $P^-(r)>a$， $P^-(w)\ge a$，约定一的最小素因子为无穷。反过来这些条件也保证 $a$ 是最小素因子且 $a\nmid r$。因此不需要在内外组之间另测互素性。

## 整段都可删除

回到[第 69 轮](069-twin-marker.md)的计数减密度。两侧模数中取 $r$ 和两枚完整除数作内组。由 $\alpha+\rho\le1.0855$ 及除数上限，

```math
h+0.00005 < u+\xi+i\le0.24995 .
```

按[第 60 轮](060-swap-means.md)分离大小比较，包括最小素因子比较，按[第 114 轮](114-retained-root.md)消去。对侧只需在完整标记上有约数级系数。原权和变更后的权都与两个完整除数无关，可各自去掉密度。

现在改动 $\beta$。差只含上述同一段内的 $r$，写 $m=rw$，两因子各自检查最小素因子限制即可。相同论证也允许在这一段上使用任意约数级的单变量系数替代 $\mu(r)$。

## 双卷积与两项混合和

以下取 $z=0$，写 $\langle A,B\rangle=[\mu(d)\mu(j)A(p)B(q)]$，将任意次对数节省的误差记作 $E_J=O_J(n\log^{-J}(2n))$。有

```math
\begin{aligned}
\langle D_\beta,D_\gamma\rangle&=E_J,\\ \langle D_\beta,P\rangle+\langle P,D_\gamma\rangle&=E_J .
\end{aligned}
```

第一行直接展开两短除数，留下的两个自由整数指数都大于 $0.507-0.12495$。按[第 111 轮](111-oriented-pair.md)选两个求和方向中较小者。外部指数和 $\kappa\le2(0.12495)+0.125=0.3749$，两项平均 $h+\kappa/2\le0.39795$，故非零频的相对指数至多为 $(0.39795-0.5)/2$。第二次零频至多 $n^{0.641+O(\eta)+o(1)}$。两份外系数都是约数级，端点仍为有限个乘积比较。照前去掉密度即可。第二行由第一行和展开两侧差权得到。目前这个推论只给混合和的合计。

## 核验范围

[DivisorPair.lean](../lean/DivisorPair.lean) 的 `B33.dp_pair` 对任意正素因子和自然数截点验证有限除数和等式，另核验素因子乘法、指数窗口、外部长度和混合项代数式。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DivisorPair.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整下界尚未证明。
