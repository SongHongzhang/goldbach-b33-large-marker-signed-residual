# 补齐分子后每条边只留一个中心代表

**第 707 轮，2026-12-20。** 本轮从[第 696 轮](696-shift-buckets.md)的逐位置乘子表开始。对同一位置的所有分子用相同的乘子权，名单也只依赖位置和频率。这样可以把一整组列的内积算出来。代价是放弃第 697 轮依赖单个分子的相位限制。

## 多加一份几何和

记 $`m_*=qu`$，原分子满足 $`0 < c_1\le i/u\le c_2`$。取固定 $`\sigma>\max(8,6c_2)`$，$`D=\lfloor q/\sigma\rfloor`$。在全部模 $`m_*`$ 的分子上取平方权

```math
 W_i=C_*\left|1-e_{m_*}(Di)\right|^2
 \left|\frac1D\sum_{j=0}^{D-1} e_{m_*}(ji)\right|^4 .
```

由[第 640 轮](640-row-lift.md)的原段下界，固定 $`C_*`$ 可使原分子上 $`W_i\ge1`$。取 $`T(s)=(1-|s|/D)_+`$，令

```math
 P_0(s)=2T(s)-T(s-D)-T(s+D),\qquad
 P(s)=D^{-1}\sum_y T(y)P_0(s-y).
```

几何和模平方按差计数，得到

```math
 \sum_i W_i e_{m_*}(is)=\frac{C_*m_*}{D} P(s).
```

右侧按模周期化。$`P`$ 实偶、有界，总和为零，仅在 $`|s|<3D<q/2`$ 有贡献。总和为零也由 $`W_0=0`$ 看出。以 $`i`$ 的中心代表计，几何和给出

```math
 W_i/L\ll \min(1/L,L^3/|i|^4),\qquad
 \sum_{|i|>LB^6}W_i/L\ll B^{-18}.
```

后式按倍增段合计。下面以 $`Z_h`$ 记乘 $`\sqrt{W_i/L}`$ 的全部相位列。固定 $`u,h`$，原矩阵只启用部分列，故在原和的柯西平方中用此矩阵支配原矩阵有效。必须对扩大的矩阵重算分母。

## 同乘子块的非既约碰撞

沿用[第 688 轮](688-mode-limit.md)的 $`J=K/L`$（该轮记为 $`M`$）、$`\Lambda,\delta',\nu`$。同一余类的完整 $`G_z`$ 为所有位置的 $`Z_h Z_h^*`$ 之和。保留余类中位置数至多 $`O_\circ(R_0)`$，长分子部分的算子范数由迹控制，至多

```math
 O_\circ(R_0 K B^{-18})\ll_\circ\Lambda ,
```

因为 $`\ell+\delta'<18`$。对短分子部分，按[第 686 轮](686-joint-cuts.md)将同一非零整数 $`h^2w`$ 的不同表示分配到不同颜色，只用约数级种颜色。

在同色同余类中，若 $`i/h=j/l\bmod qu`$，两分子非零且绝对值至多 $`LB^6`$。因 $`HLB^6=o(q)`$，必有 $`il=jh`$。由 $`h^2w=l^2v\bmod q`$ 得 $`i^2w=j^2v\bmod q`$。又因 $`K(LB^6)^2=o(q)`$，这也是整数等式。因此

```math
 i^2 h^2 w=j^2 h^2 v=i^2 l^2 v,\qquad h^2w=l^2v .
```

分色迫使两位置相同。这一步不用 $`(i,h)=1`$。全窗 $`d\le54,\ \kappa\le40.02,\ \ell\le11,\ x\ge84.99`$，两个高度条件成立。

## 重做平均与抽取

行内列格拉姆矩阵的对角至多 $`O_\circ(J)`$。完整非对角平方和开根仍记 $`E_h`$。因 $`W_i/L`$ 的总和有界且受[第 680 轮式 (2)](680-column-mode.md)的包络支配，非零差上的自相关也受同一包络的常数倍支配。用该式于倒数指数和的模平方，结合该轮完整四矩，逐保留素数仍有 $`(HL)^{-1}\sum_{h,u} E_h^2\ll_\circ KY`$。

异行只用短分子。上节已排除同色块的模零差，其他差可放宽到全部行对。[第 685 轮](685-phase-groups.md)的非零差重数证明本就允许非既约分子，取 $`O(H^2)`$ 个行对并用相同的公共包络。非零模差权的平方和平均至多 $`O_\circ(H^4/(QL))`$。据此重新按第 688 轮剔除第二批素数，保留者的异行非零差平方范数合计按小分母平均至多 $`O_\circ(KH^2 B^{\nu/2})`$。这里用的是合并后的差权与完整四矩的柯西。

于是第 686 轮同色对角及小重数块、第 687 轮大重数块的证明适用。具体地，取 $`F_0=B^{\max(0,\delta'+b_0)},\ U=F_0 B^{\delta'}`$。短分子部分的平均算子范数除以 $`R_0J`$ 至多任意小幂乘

```math
 F_0/\sqrt{R_0}+B^{b_0}/F_0+\sqrt{U B^{-A'}}+F_0/U
 \ll B^{-\delta'} .
```

加回长分子得到所需的 $`\Lambda`$ 预算。以上只在保留余类上合计。用[第 706 轮](706-position-blocks.md)的 $`\lambda_P`$，完整位置组的算子范数平方、行质量及组内单行质量仍满足该轮上界，最后一项用 $`\sum_i W_i\ll L`$。同乘子块仍有界，因为新的分母不小于完整 $`G_z`$ 的算子范数。

列数现在超过了该轮所用的组列数界，但抽取后迹的证明只需每组的迹除以组抽取概率至多 $`O_\circ(M)`$，此处 $`M=B^{p+0.10}`$。先抽列组再抽行。单组迹由单行界合计至多 $`O_\circ(L B^{\delta'}/R_0)`$，除以抽取概率至多 $`O_\circ(L)`$。再抽行时每项为单行外积，按第 706 轮的抽后行质量界即可。其余证明用算子范数及多项式维数，无须原列数界。

## 循环中的实际条件

取 $`b=A/C`$ 如[第 638 轮](638-packed-rows.md)。固定基点、位置组 $`(a,h,w)`$ 与两端频率 $`r,r'`$。设 $`z=h^2w=a^2t\bmod q`$。以 $`s`$ 为下式模素数的中心代表，定义整数 $`n_h`$，

```math
 s\equiv\frac{A(r'-r)}{Cghrr'}\pmod q,\qquad
 n_h=\frac{A(r'-r)-Cghrr's}{q}.
```

由于 $`3D<q/2`$，合计所有分子和标签后，该位置对 $`FF^*(r,r')`$ 的贡献为

```math
 \frac{Nc_a(P) C_*m_*}{L\lambda_P D}
 \mathcal K_q(\alpha^2/(zr))\mathcal K_q(\alpha^2/(zr'))
 \mathbf1_{r\equiv r'\bmod g}\,P(s)\,\mathbf1_{u\mid n_h}.
```

这里 $`P(s)`$ 表示上面的实偶函数，$`c_a(P)`$ 中 $`P=(h,w)`$ 是位置。分子和不再依赖单列掩码。将这些贡献沿环相乘，只保留乘子全异且未命中位置及频率名单的项，便是[第 705 轮](705-clean-cycle.md)所需的另一种循环和。其平均实部上界仍待证明。

有限核对用 $`(q,u)=(41,3),(61,4),(103,5)`$、$`D=\lfloor q/10\rfloor`$、$`C_*=1`$，在 882 个余类上比较变换及中心代表，最大绝对偏差小于 $`1.2\cdot10^{-12}`$。另取 $`q=307`$，$`1\le h,l\le16`$，$`1\le i,j\le5`$，$`1\le w,v\le6`$，核对 512 个满足两个等式条件的元组。实验只核有限恒等式。下一步处理整数商为零的例外。

[SmoothLiftB.lean](../lean/SmoothLiftB.lean) 的 `B33.bsmoothlift_support`、`B33.bsmoothlift_mass`、`B33.bsmoothlift_rigidity`、`B33.bsmoothlift_tail`、`B33.bsmoothlift_range`、`B33.bsmoothlift_center` 核验卷积支撑、零和、整数乘积等式、分段尾权、全窗高度余量与中心尺度。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SmoothLiftB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
