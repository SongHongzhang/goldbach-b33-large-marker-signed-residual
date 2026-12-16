# 用多组倍数同时检验三次迹

**第 241 轮，2026-12-16。** [第 239 轮](239-prefix-collisions.md)的反射差估计成立。于是存在固定 $\delta,\gamma>0$，逐个充分大的整数 $n$ 有

```math
 \boxed{\mathcal E([1,n^{6/7+\delta}])\ll n^{1-\gamma}.}
```

这里使用[第 94 轮](094-odd-projection.md)的全部原权和全部导子类型。以下为纸面推导，使用 Chen、Gupta、Li 的三次迹估计。原题的剩余奇能量还须与系数为一的对角量比较。

## 要排除的情形

设 $q\to\infty$。不可能有一组不同的模 $q$ 本原特征 $W$，大小 $R=q^{2/3+o(1)}$，以及与特征无关的系数 $|a_j|\le q^{o(1)}$，使得

```math
 H=q^{7/18+o(1)},\qquad
 \left|\sum_{1\le j\le H} a_j\chi(j)\right|\ge q^{5/18-o(1)}
 \quad(\chi\in W).
 \qquad (1)
```

无需规定奇偶性。对共同前缀取 $a_j=1$ 并只用奇特征，就排除了第 239 轮式 (3)。由该轮的等价性及其从光滑自由商到前缀的归约，得到开头的结论。[前一轮](240-signed-rays.md)说明了为何不能在固定四个整数因子后分别取绝对值。

将 (1) 中的和平方，按乘积指标切成 $O(\log q)$ 个区间 $[X,1.1X)$。系数是约数级，每个特征有一段的模长至少为 $q^{5/9-o(1)}$。保留有相同区间的一组特征，仍记为 $W$，大小指数不变。系数除以不小于一的共同上界后得到

```math
 |b_m|\le 1,\qquad
 \left|\sum_{X\le m< 1.1X} b_m\chi(m)\right|\ge V,
 \qquad V=q^{5/9+o(1)} .
```

可以调低门槛使其恰有这个指数。由 $X\le H^2 < q/2$ 和全特征正交， $RV^2\ll qX$，故 $X=q^{7/9+o(1)}$。

## 需要的外部上界

记 $L=q^{1/144}$， $N=\lfloor 4LX/5\rfloor$。取 [Chen、Gupta、Li 第二版第 3 节](https://arxiv.org/pdf/2507.08296v2#page=8)的光滑权 $w$，支在 $[1,2]$，在 $[6/5,9/5]$ 上等于一。定义

```math
 M_{\chi,j}=w(j/N)\chi(j),\quad N< j\le 2N,\qquad
 G=MM^*,\quad D=\sum_{(j,q)=1} w(j/N)^2 .
```

这里 $D$ 是矩阵的共同对角元，仅在本文使用。高度取一，所有频率取零，特征互异故间隔条件自动成立。令 $V=N^\sigma$，有

```math
 N=q^{113/144+o(1)},\qquad
 q^{2/3}< N< q,\qquad \sigma=80/113+o(1)\in[7/10,4/5].
```

对于每个 $L\le h\le 1.1L$ 且 $(h,q)=1$，将原系数 $b_m$ 放到列 $j=hm$，其余填零，记向量为 $b^{(h)}$。因为 $hm/N$ 在 $[5/4,1.5125]$ 内至多有 $o(1)$ 的端点偏移，故权恰为一。输出仅乘 $\chi(h)$，模长仍至少为 $V$。取其中任何一组即满足文献中所需的共同系数条件。

由该文[引理 4.4、4.5](https://arxiv.org/pdf/2507.08296v2#page=13)和[式 (5.2)、命题 5.1、6.1](https://arxiv.org/pdf/2507.08296v2#page=15)，再用[命题 11.1](https://arxiv.org/pdf/2507.08296v2#page=47)，得到

```math
 \begin{aligned}
 \Delta&=\mathrm{tr}(G^3)-R D^3=S_1+S_2+S_3+O(q^{-100}),\\[2pt]
 \Delta&\ll q^{o(1)}
 \left(q^2 R^{3/2}+
 qR N^3/V^2+
 qR^2 N^{3/2}/V+
 q^{9/8}R^{29/16} N^{3/2}/V\right).
 \end{aligned}
 \qquad (2)
```

减掉的是三行完全相同的部分，正是 $R D^3$。四项指数依次为 $3,419/144,851/288,851/288$，故 $\Delta\le q^{3+o(1)}$。这里需要文中的迹展开和各分项上界，单用其最终的大值个数界会失去下节的增益。

## 用所有向量给同一个迹作下界

容斥给出所选乘子个数 $J=L\varphi(q)/(10q)+O(\tau(q))=q^{1/144+o(1)}$。把每个 $b^{(h)}$ 单位化为 $u_h$。平方范数在单位化前至多 $2X$，于是

```math
 \|Mu_h\|^2\ge RV^2/(2X)=q^{1+o(1)}.
```

任给列空间向量 $v$，在各自支集上使用柯西，得到

```math
 \sum_h |\langle v,u_h\rangle|^2
 \le\sum_h \sum_{j:\ h\mid j}|v_j|^2
 \le B\|v\|^2,\qquad B=\max_{1\le j\le2N}\tau(j)=q^{o(1)}.
 \qquad (3)
```

不同向量不必正交。取 $G$ 的 $R$ 个特征值 $\lambda_i$，包括零，和为 $RD$。对每个正特征值取对应的右奇异单位向量 $v_i$，重根时取正交基。置 $s_i=\sum_h|\langle v_i,u_h\rangle|^2$，零特征值处设 $s_i=0$。由 (3)、正交投影和奇异值分解，

```math
 0\le s_i\le B,\qquad \sum_i s_i\le J,\qquad
 \sum_i s_i\lambda_i=\sum_h\|Mu_h\|^2\ge J(D+r),
 \quad r=RV^2/(2X)-D.
```

因 $D\ll N$，有 $r=q^{1+o(1)}>0$。对 $x\ge0$ 记 $P(x)=(x-D)^2(x+2D)$，则

```math
 \sum_i P(\lambda_i)=\Delta,\qquad
 P(x)\ge 3r^2(x-D)-2r^3 .
```

当 $x\le D$ 时右侧非正。其余情形令 $t=x-D$，用 $P(x)\ge t^3$ 和 $(t-r)^2(t+2r)\ge0$。所以

```math
 B\Delta\ge\sum_i s_i P(\lambda_i)
 \ge 3r^2 J(D+r)-(3r^2D+2r^3)J=Jr^3.
 \qquad (4)
```

这一步只在行空间计入对角量，列空间额外的零特征值没有计入。由 (4) 得 $\Delta\ge q^{3+1/144-o(1)}$，与 (2) 矛盾。若只取一个向量，下界指数为三，就看不到矛盾。

## 核验范围

[ManyDilates.lean](../lean/ManyDilates.lean) 核验标量不等式、迹的有限求和恒等式、给定上述谱权约束后推出 (4)、支集重数的求和步骤，以及文献参数范围和指数差。奇异值分解的应用、文献解析输入、渐近推导与完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ManyDilates.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
