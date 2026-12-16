# 相邻分数上的共同整数坐标

**第 406 轮，2026-12-17。** [第 404 轮](404-ray-fourier.md)回到了三阶和平方。[上轮](405-sparse-ray.md)说明逐对只改非单位频率不能缩短整数窗。现在保留全部素数同时出现时的分数位置。取[第 338 轮](338-prime-triangle.md)的中心邻域， $H=Q/j$， $M=wj^3P$， $P=\lfloor B^{41.7}\rfloor$。以下记

```math
L=PT_0,\quad C=\lfloor\sqrt L\rfloor,\quad Z=Q/C,\quad
J=Q^2/L,\quad \mathcal B=Q^3/j.
```

中心指数分别为 $153.7,76.85,8.15,16.3,244$。目标是比 $\mathcal B$ 省 $B^{5.05}$，足以超过[第 337 轮](337-prime-gap-trace.md)所需的 $T_0/(Qj^2)\le B^{5.001}$。

## 实轴局部平方

固定 $\sigma=\pm1$， $A=\sigma n/M$ 在各允许素数处按模逆解释。取非负光滑紧支 $\Phi$，积分一，支集在零附近充分小，使 $W(t)\ll|\widehat\Phi(t)|^2$。这由 $W$ 的固定紧支性及 $|e(z)-1|\le2\pi |z|$ 得到。对单位类 $e_0\bmod j$，写

```math
S_{e_0}(\theta)=\sum_{u\equiv e_0\bmod j}
 \frac{\gamma_u}{\sqrt u}\sum_{\substack{h\in\mathbb Z\\ u\nmid h}}
 \mathcal K_u(A/h)\Phi(L(\theta-h/u)).
```

这里 $\mathcal K_u$ 是归一化二阶和， $Q < u\le 2Q$ 为允许素数， $|\gamma_u|\le1$。由[第 337 轮式 (1)](337-prime-gap-trace.md)的有限变换，按 $e(l\theta)$ 积分得到 $L^{-1}\widehat\Phi(-l/L)\sum_u\gamma_u K_u(Al)$。因此由[第 339 轮](339-prime-shear.md)的保留采样平方和 Parseval，

```math
E_j\ll L^2\int_0^1\sum_{e_0}|S_{e_0}(\theta)|^2d\theta .\qquad (1)
```

此处包含同素数项。因 $L\gg Q$，每个 $u$ 同时至多一个 $h$，由素模 Weil 界，同素数部分至多 $O(QL)\ll\mathcal B B^{-5.29}$。两端点 $0,1$ 的极近邻没有贡献，非零分数与它们至少相距 $1/(2Q)$。

## 删除小分母区间

将 $[0,1]$ 按分母不超过 $C$ 的既约分数分割。相邻两项 $a/c < b/d$ 满足 $bc-ad=1$， $c+d>C$。这可由从 $0/1,1/1$ 起递增阶数插入中项得到。行列式为一时，内部的分数是两列的正整数线性组合，最小分母只能来自两列之和。

取 $C_0=CB^{-5.18}$。断言 $\min(c,d)\le C_0$ 的区间对 (1) 右端的贡献为 $O(\mathcal B B^{-5.17})$。只需看左端为小分母，右端的证明交换端点。此时 $d>C/2$。若两个不同素数 $u,p$ 对应的 $h/u,h'/p$ 同时有贡献，写

```math
p=u+jv,\quad t=ch-au,\quad k=hp-h'u .
```

则 $0 < |v|\ll H$， $0 < |t|\ll Z$， $0 < |k|\ll J$。第二个上界用 $|\theta-a/c|\le1/(cd)$，第三个用 $|h/u-h'/p|\ll1/L$。非零来自既约性和分母不同。关键恒等式为

```math
jvt-ck=u\big(c(h'-h)-ajv\big).
```

若左边非零，固定 $c,v,t,k$，由约数界至多 $B^{o(1)}$ 种 $u$。若为零，则 $j\mid ck$，对 $c,k$ 按乘积计数，至多 $B^{o(1)}C_0J/j$ 对。给定它们后， $vt=ck/j$ 的分解也只需 $B^{o(1)}$，此时保留 $O(Q)$ 个 $u$。在两种情形中， $a$ 由 $au\equiv-t\bmod c$ 确定，端点至多两种， $h,h'$ 随之确定。同一分数在该侧只有一个相邻区间。于是总数至多

```math
B^{o(1)}(C_0HZJ+C_0JQ/j)\ll B^{-5.18+o(1)}QHJ.
```

每项含权积分至多 $O(L/Q)$，又 $QHJ L/Q=\mathcal B$。加回同素数项即得断言。

## 其余区间

置 $\theta=(1-x)a/c+x b/d$， $0\le x\le1$。使用整数坐标

```math
s=bu-dh,\quad t=ch-au,\qquad u=cs+dt,\quad h=as+bt .
```

这是双射。保持 $u$ 为允许素数且 $cs+dt\equiv e_0\bmod j$。在支集内， $|s|\ll Q/c$， $|t|\ll Q/d$，均小于 $B^{13.34}$。两者都非零，允许负数。由 $ch\equiv t$ 和 $dh\equiv-s\bmod u$，

```math
\mathcal K_u(A/h)=\mathcal K_u(Ac/t)=\mathcal K_u(-Ad/s),\qquad
 L(\theta-h/u)=\frac{L(xcs-(1-x)dt)}{cdu}.
```

两分数行列式是 $k=ts'-t's$，积分测度为 $dx/(cd)$。因此仅需对这些区间的变换后平方证明 $O(\mathcal B B^{-5.05})$。短坐标还受模 $j$ 的线性条件约束。下一步先把该条件并入格，再估计各方向的长度。

[FareyFrame.lean](../lean/FareyFrame.lean) 的 `B33.fry_coords`、`B33.fry_inverse`、`B33.fry_det`、`B33.fry_divisor`、`B33.fry_angle`、`B33.fry_area`、`B33.fry_budget` 核验共用基的两次换元、行列式、整除式、角度分子、尺度及误差预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FareyFrame.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
