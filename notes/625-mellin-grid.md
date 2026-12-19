# 实际核系数与两个方向的稀疏关系

**第 625 轮，2026-12-19。** 沿用[上轮](624-mellin-pair.md)全部条件。本轮保留行乘子 $`\chi^2(h)`$，将[第 514 轮](514-scale-window.md)的原核平均平方归约到一个带符号的四重和。若改求更强的[第 515 轮](515-four-colours.md)原平方上界，可排除的特征配对较少。

## 系数与矩阵

记 $`N_1=HL^2`$，$`U_*=N_1K^4B^{-p}`$。先对局部平均 $`D_g`$ 用凸性，固定其中的 $`\xi`$。设 $`Z`$ 的行为 $`(h,u,v)`$，列为乘法特征。用上轮的矩阵，置

```math
 Z_{huv,\chi}=\chi^2(h)(A D_1 x_\chi)_h(T D_2 x_\chi)_h .
```

这里 $`D_1,D_2`$ 分别包括两列的局部权，模 $`g`$ 的行相位归入原行权。保留全部有效行和列，禁用位置置零。用 $`Z_h`$ 记固定 $`h`$ 的行块，$`B_h=Z_h^*Z_h`$。尖括号表示素数和除以 $`Q`$ 及局部变量平均。全篇允许选择依赖实际权、素数和局部变量，使用平均上界时仍保持[第 514 轮](514-scale-window.md)规定的共用关系。

在[第 441 轮](441-prime-pair-phase.md)的归一化下，令 $`b_0=b^2/g^2\bmod q`$，则

```math
 \mathcal K_q(b_0/z)=\sum_\chi c_\chi\chi(z),\qquad
 c_\chi=\frac{\overline{\chi(b_0)}}{(q-1)\sqrt q}
 \left(\sum_{x\ne0}\chi(x)e_q(x)\right)^2 .
```

这是在傅里叶系数中令 $`y=b_0/(xz)`$ 的结果。主特征的括号为 $`-1`$，其余的模长是 $`\sqrt q`$。因此 $`|c_\chi|\ll q^{-1/2}`$，$`\|c\|_2\ll1`$。原核的平方按行用柯西后满足

```math
 \langle A_{\rm orig}^2\rangle
 \ll_\circ (N_1K^4)^{-1}\left\langle c^*Z^*Zc\right\rangle . \qquad (1)
```

左边是第 514 轮式 (1) 的左侧。若要估计第 515 轮的 $`W`$，则右侧改为对所有单位向量 $`c`$ 取上确界，由乘法帕塞瓦尔和对偶性成立。

## 两个迹的预算

逐素数有

```math
 \mathrm{tr}(Z^*Z)\ll_\circ QN_1K^2 . \qquad (2)
```

固定行，按 $`kw`$ 合并。因 $`K^2=o(Q)`$，乘积同余必为整数等式，每个乘积只有约数级表示。对特征正交得 (2)。另有

```math
 \left\langle \sum_h\|B_h\|_{\rm HS}^2\right\rangle
 \ll_\circ Q^2\left(HL^2K^4+HL^4K^3\sqrt{Q/H}\right). \qquad (3)
```

为证 (3)，固定 $`h`$，令 $`X_h`$ 的行标为 $`u,v`$，列标为 $`k,w`$，元素为展开 $`Z_h`$ 后未乘特征的系数。按 $`kw`$ 合并的算子范数至多为任意小幂。后续变换是乘法傅里叶变换再乘单位相位。因此

```math
 \|B_h\|_{\rm HS}^2=\|Z_h\|_4^4\ll_\circ Q^2\|X_hX_h^*\|_{\rm HS}^2 .
```

相同小模数对贡献至多 $`O_\circ(L^2 K^4)`$。异对的内积是两列短和的乘积。平方后对第二列用 $`K^2`$，第一列按第 514 轮异对二矩处理。确切地说，第一列平方合计再除以 $`HL^4K^2`$，素数平均后至多 $`O_\circ(\sqrt{Q/H}/K)`$，因为 $`u,i`$ 固定时列权不含 $`v,r,h`$。第一列只保留 $`h`$ 与 $`ui`$ 互素的限制，舍去其他行限制在取模方后可行。代回即为 (3)。

## 分别选择两类关系

以下次数上界都同时约束每个首端和每个末端。先看 (1) 的实际核，使用全部特征。逐 $`h`$ 可任取次数至多 $`D_\chi=B^{52.8}`$ 的特征对集合。把 $`B_h`$ 对应的项置零，记剩余矩阵为 $`C_h`$。再逐特征对 $`(\chi,\psi)`$ 任取次数至多 $`D_h=B^{8.8}`$ 的有符号行对集合。记

```math
 R=\sum_{\chi,\psi}\sum_{h,l}^{\rm remaining}
 C_h(\chi,\psi)\overline{C_l(\chi,\psi)} .
```

内和只去掉第二种关系。则有

```math
 \boxed{\langle A_{\rm orig}^2\rangle
 \ll_\circ\frac{\langle |R|^{1/2}\rangle}{N_1K^4}+B^{-p-0.09}.} \qquad (4)
```

第一步用 $`|B_h(\chi,\psi)|\le\sqrt{B_h(\chi,\chi)B_h(\psi,\psi)}`$。两倍乘积至多为平方和，故 (1) 分子中删去项的绝对成本至多

```math
 D_\chi\sum_\chi |c_\chi|^2\|Z_{\cdot,\chi}\|^2
 \ll_\circ D_\chi N_1 K^2 ,
```

此处用了 (2)。除以 $`U_*`$ 后省超过 $`0.19`$ 次幂。余项用 $`\|\sum_h C_h\|_{\rm HS}`$。其平方展开后，用同一双侧次数不等式，删去行对的绝对成本至多 $`D_h\sum_h\|B_h\|_{\rm HS}^2`$，因为第一步只逐元素置零。由 (3)，平均后除以 $`U_*^2`$ 的两项指数为

```math
 8.8+2x+2p-d-2\ell-4\kappa<-0.18,\qquad
 8.8+5x/2+2p-3d/2-5\kappa<-1.18 .
```

开根用柯西得 (4)。两类关系都可含对角与其他重复。第一种选择逐 $`h`$ 共用同一个小模数对之和，不能在形成 $`B_h`$ 前逐小模数对任意删点。

## 要求所有单位向量时

先对每个局部变量单独移出列能量最大的至多 $`B^{52.8}`$ 个特征。上轮证明在对局部变量用凸性之后，所有界对局部变量一致，因而这些列在原投影平方中合计至多 $`O_\circ(B^{-p-0.19})`$。再对余列用对偶性和行柯西。由 (2)，每个余列的能量至多 $`O_\circ(QN_1K^2 B^{-52.8})`$。把第一种关系的次数改为 $`B^{20.6}`$，则第一步相对于 $`U_*`$ 的指数为

```math
 p+x+20.6-52.8-2\kappa<-0.19 .
```

(3) 对特征子矩阵仍有效，第二步不变。因此 (4) 也给出对 $`W`$ 的上界，右侧使用删列后相应的 $`R`$，并对允许权取上确界。

两版都还需要 $`\langle |R|^{1/2}\rangle`$ 比 $`U_*`$ 小固定幂。这只是充分条件。下一步先不删特征对，把行块变回整数乘积列，检查哪些行比可由支撑交叠直接排除。

[MellinGridB.lean](../lean/MellinGridB.lean) 的 `B33.bmelgrid_gauss`、`B33.bmelgrid_orth`、`B33.bmelgrid_pair`、`B33.bmelgrid_degree`、`B33.bmelgrid_cost`、`B33.bmelgrid_window` 核验高斯和换元、迹归一化、有限加权双侧次数不等式、单行成本及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MellinGridB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
