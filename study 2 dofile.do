* 关闭分页显示
set more off

* 设置结果输出路径
global outpath "/Users/eviane/Desktop/人工智能 创业/data/study 3/0206 data/results"

* ============================================================================
* 变量构建
* ============================================================================

di _newline(3) "=============================================="
di "           PART 0: 变量构建"
di "=============================================="

* ----- A6反向计分 -----
gen A6_rev = .
replace A6_rev = 4 if a6 == 1
replace A6_rev = 3 if a6 == 2
replace A6_rev = 2 if a6 == 3
replace A6_rev = 1 if a6 == 4
label var A6_rev "GenAI使用年限(反向)"

* ============================================================
* GenAI依赖量表
* ============================================================

* ----- GenAI依赖 - 主测量 (A9: 12题) -----
* 控制权让渡 (a91-a94: 4题)
egen GenAI_behav = rowmean(a91 a92 a93 a94)
label var GenAI_behav "控制权让渡"

* 认知外包 (a95-a99: 5题)
egen GenAI_cogn = rowmean(a95 a96 a97 a98 a99)
label var GenAI_cogn "认知外包"

* 情感依赖 (a910-a912: 3题)
egen GenAI_affect = rowmean(a910 a911 a912)
label var GenAI_affect "情感依赖"

* GenAI依赖总分 (主测量)
egen GenAI_dep = rowmean(a91 a92 a93 a94 a95 a96 a97 a98 a99 a910 a911 a912)
label var GenAI_dep "GenAI依赖总分(A9)"

* ----- GenAI依赖 - 替代测量1 (A31: Goh2025版本, 11题) -----
egen GenAI_dep_Goh = rowmean(c51 c52 c53 c54 c55 c56 c57 c58 c59 c510 c511)
label var GenAI_dep_Goh "GenAI依赖(Goh2025)"

* ============================================================
* 竞争强度
* ============================================================

* ----- 竞争强度 (A11: 4题) -----
egen Comp_int = rowmean(a101 a102 a103 a104)
label var Comp_int "竞争强度"

* ============================================================
* 效果逻辑 - Brettel版本 (主测量)
* ============================================================

* ----- Effectuation - 主测量 (Brettel版本，反向计分: 8-原值) -----
* 手段导向/实验导向 (6题)
foreach v of varlist c11 c12 c13 c14 c15 c16 {
    gen `v'_r = 8 - `v'
}
egen Eff_exp = rowmean(c11_r c12_r c13_r c14_r c15_r c16_r)
label var Eff_exp "手段导向(Brettel)"

* 可承受损失 (5题)
foreach v of varlist c21 c22 c23 c24 c25 {
    gen `v'_r = 8 - `v'
}
egen Eff_loss = rowmean(c21_r c22_r c23_r c24_r c25_r)
label var Eff_loss "可承受损失(Brettel)"

* 战略联盟/灵活性 (4题)
foreach v of varlist c31 c32 c33 c34 {
    gen `v'_r = 8 - `v'
}
egen Eff_flex = rowmean(c31_r c32_r c33_r c34_r)
label var Eff_flex "战略联盟(Brettel)"

* 利用意外/预承诺 (6题)
foreach v of varlist c41 c42 c43 c44 c45 c46 {
    gen `v'_r = 8 - `v'
}
egen Eff_precom = rowmean(c41_r c42_r c43_r c44_r c45_r c46_r)
label var Eff_precom "利用意外(Brettel)"

* Effectuation总分 (主测量)
egen Effectuation = rowmean(Eff_exp Eff_loss Eff_flex Eff_precom)
label var Effectuation "效果逻辑(Brettel)"

* ============================================================
* 认知灵活性 
* ============================================================

* ----- 反向计分: b2-2, b2-4, b2-7, b2-9, b2-11, b2-17 -----
* 假设为6点量表 (根据实际调整)
foreach v in b22 b24 b27 b29 b211 b217 {
    gen `v'_r = 8 - `v'
}
label var b22_r "b22反向计分"
label var b24_r "b24反向计分"
label var b27_r "b27反向计分"
label var b29_r "b29反向计分"
label var b211_r "b211反向计分"
label var b217_r "b217反向计分"

* ----- 认知灵活性总分 (20题) -----
egen Cog_flex = rowmean(b21 b22_r b23 b24_r b25 b26 b27_r b28 b29_r b210 ///
                        b211_r b212 b213 b214 b215 b216 b217_r b218 b219 b220)
label var Cog_flex "认知灵活性"

* ============================================================
* 创业自我效能 (B1:19题)
* ============================================================

egen Self_eff = rowmean(b11 b12 b13 b14 b15 b16 b17 b18 b19 b110 ///
                        b111 b112 b113 b114 b115 b116 b117 b118 b119)
label var Self_eff "创业自我效能"


* ============================================================
* 风险倾向 (C6: 5题)
* ============================================================

egen Risk_propensity = rowmean(c61 c62 c63 c64 c65)
label var Risk_propensity "风险倾向"


* ============================================================
* 行业与创业经验分类
* ============================================================

* ----- 行业分类 (A30) -----
* 1-7为高科技行业，8-20为传统行业
gen is_hightech = (b3 >= 1 & b3 <= 7) if !missing(b3)
label var is_hightech "高科技行业(1=是)"
label define hightech_lbl 0 "传统行业" 1 "高科技行业"
label values is_hightech hightech_lbl

* ----- 创业经验分类 (A1) -----
gen is_serial = (a1 > 1) if !missing(a1)
label var is_serial "连续创业者(1=是)"
label define serial_lbl 0 "新手创业者" 1 "连续创业者"
label values is_serial serial_lbl

* ============================================================
* 控制变量标签
* ============================================================

label var a1 "创业次数"
label var a2 "创业年限"
label var a3 "创业阶段"
label var a4 "企业成立时长"
label var a5 "员工人数"
label var A6_rev "GenAI使用年限(反向)"
label var a7 "GenAI使用频率"
label var a8 "GenAI使用时长"
label var a11 "性别"
label var a12 "年龄"
label var a13 "学历"

* ----- 定义控制变量 -----
global control "a1 a2 a3 a4 a5 A6_rev a7 a8 a11 a12 a13"
global control_robust "a1 a2 a3 a4 a5 A6_rev a7 a8 a11 a12 a13 Risk_propensity"

* ============================================================
* 均值中心化与交互项
* ============================================================

* ----- GenAI依赖中心化 (主测量) -----
sum GenAI_dep
gen GenAI_c = GenAI_dep - r(mean)
gen GenAI_sq = GenAI_c^2
label var GenAI_c "GenAI依赖(中心化)"
label var GenAI_sq "GenAI依赖²"

* ----- 替代测量中心化: Goh2025 -----
sum GenAI_dep_Goh
gen GenAI_Goh_c = GenAI_dep_Goh - r(mean)
gen GenAI_Goh_sq = GenAI_Goh_c^2
label var GenAI_Goh_c "GenAI依赖Goh(中心化)"
label var GenAI_Goh_sq "GenAI依赖Goh²"

* ----- 竞争强度中心化 -----
sum Comp_int
gen Comp_c = Comp_int - r(mean)
label var Comp_c "竞争强度(中心化)"

* ----- 自我效能中心化 -----
sum Self_eff
gen Self_c = Self_eff - r(mean)
label var Self_c "自我效能(中心化)"

* ----- 认知灵活性中心化 -----
sum Cog_flex
gen Cog_c = Cog_flex - r(mean)
label var Cog_c "认知灵活性(中心化)"

* ----- 生成交互项: 竞争强度 -----
gen GenAI_Comp = GenAI_c * Comp_c
gen GenAIsq_Comp = GenAI_sq * Comp_c
label var GenAI_Comp "GenAI×竞争强度"
label var GenAIsq_Comp "GenAI²×竞争强度"

* ----- 生成交互项: 自我效能 -----
gen GenAI_Self = GenAI_c * Self_c
gen GenAIsq_Self = GenAI_sq * Self_c
label var GenAI_Self "GenAI×自我效能"
label var GenAIsq_Self "GenAI²×自我效能"

* ----- 替代测量交互项: Goh -----
gen GenAI_Goh_Comp = GenAI_Goh_c * Comp_c
gen GenAI_Gohsq_Comp = GenAI_Goh_sq * Comp_c
gen GenAI_Goh_Self = GenAI_Goh_c * Self_c
gen GenAI_Gohsq_Self = GenAI_Goh_sq * Self_c

* ============================================================================
* PART 1: 描述性统计与相关性分析
* ============================================================================

di _newline(3) "=============================================="
di "     PART 1: 描述性统计与相关性分析"
di "=============================================="

* ----- 1.1 描述性统计 -----
di _newline ">>> 1.1 描述性统计"

outreg2 using "$outpath/描述性统计.doc", replace sum(log) ///
    keep(Effectuation GenAI_dep Comp_int Self_eff $control) ///
    title("Table 1: Descriptive Statistics")

* ----- 1.2 相关性分析 -----
di _newline ">>> 1.2 相关性分析"

logout, save("$outpath/Table1_corr") excel replace: ///
    pwcorr_a GenAI_dep Effectuation Cog_flex Comp_int Self_eff $control
	
* ============================================================================
* 层级回归分析（主模型）
* ============================================================================

di _newline(3) "=============================================="
di "     PART 3: 层级回归分析（主模型）"
di "=============================================="

* ----- 3.1 主效应与中介效应模型 -----
di _newline ">>> 3.1 主效应与中介效应模型"

* Model 1: 仅控制变量
reg Effectuation $control, robust
est store m1

* Model 2: 主效应模型
reg Effectuation GenAI_c GenAI_sq $control, robust
est store m2

* Model 3: 中介路径模型（认知灵活性为因变量）
reg Cog_c GenAI_c GenAI_sq $control, robust
est store m3

* Model 4: 全模型（包含中介变量）
reg Effectuation GenAI_c GenAI_sq Cog_c $control, robust
est store m4

* 导出结果
esttab m1 m2 m3 m4 using "$outpath/reg_main_effects.rtf", replace ///
    b(%6.3f) se(%6.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    ar2(3) ///
    compress nogap ///
    mtitles("Model1" "Model2" "Model3" "Model4") ///
    title("Table 2: Main Effects and Mediation") ///
    order(GenAI_c GenAI_sq Cog_c) ///
    note("注: 括号内为稳健标准误; * p<0.1, ** p<0.05, *** p<0.01")

* ----- 3.2 调节效应模型 -----
di _newline ">>> 3.2 调节效应模型"

* Model 5: 认知灵活性模型
reg Effectuation GenAI_c GenAI_sq Cog_c $control, robust
est store m5

* Model 6: 环境竞争强度调节
reg Cog_c GenAI_c GenAI_sq GenAI_Comp GenAIsq_Comp Comp_c $control, robust
est store m6

* Model 7: 自我效能调节
reg Cog_c GenAI_c GenAI_sq GenAI_Self GenAIsq_Self Self_c $control, robust
est store m7

* Model 8: 全调节模型
reg Effectuation GenAI_c GenAI_sq Cog_c GenAI_Comp GenAIsq_Comp ///
    Comp_c GenAI_Self GenAIsq_Self Self_c $control, robust
est store m8

* 导出结果
esttab m5 m6 m7 m8 using "$outpath/reg_moderation.rtf", replace ///
    b(%6.3f) se(%6.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    ar2(3) ///
    compress nogap ///
    mtitles("Model5" "Model6" "Model7" "Model8") ///
    title("Table 3: Moderation Effects") ///
    order(GenAI_c GenAI_sq Cog_c Comp_c GenAI_Comp GenAIsq_Comp ///
          Self_c GenAI_Self GenAIsq_Self) ///
    note("注: 括号内为稳健标准误; * p<0.1, ** p<0.05, *** p<0.01")


* ============================================================================
* PART 4: 可视化
* ============================================================================

di _newline(3) "=============================================="
di "     PART 4: 可视化"
di "=============================================="

* ----- 4.1 调节效应图 -----
di _newline ">>> 4.1 调节效应合并图"

* 环境竞争强度调节效应图
quietly reg Cog_c c.GenAI_c##c.GenAI_c##c.Comp_c $control, robust
quietly sum Comp_c
local comp_low = r(mean) - r(sd)
local comp_high = r(mean) + r(sd)
quietly margins, at(GenAI_c=(-2(0.5)2) Comp_c=(`comp_low' `comp_high'))

marginsplot, ///
    title("环境竞争强度调节", size(medium)) ///
    xtitle("GenAI依赖 (标准化)") ///
    ytitle("认知灵活性") ///
    legend(order(1 "低竞争强度 (-1SD)" 2 "高竞争强度 (+1SD)") ///
           size(small) position(5) ring(0)) ///
    plot1opts(lcolor(blue) lpattern(solid) lwidth(thick)) ///
    plot2opts(lcolor(red) lpattern(dash) lwidth(thick)) ///
    ci1opts(color(blue%20)) ///
    ci2opts(color(red%20)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    name(fig_comp, replace) ///
    nodraw

* 自我效能调节效应图
quietly reg Cog_c c.GenAI_c##c.GenAI_c##c.Self_c $control, robust
quietly sum Self_c
local self_low = r(mean) - r(sd)
local self_high = r(mean) + r(sd)
quietly margins, at(GenAI_c=(-2(0.5)2) Self_c=(`self_low' `self_high'))

marginsplot, ///
    title("自我效能调节", size(medium)) ///
    xtitle("GenAI依赖 (标准化)") ///
    ytitle("认知灵活性") ///
    legend(order(1 "低自我效能 (-1SD)" 2 "高自我效能 (+1SD)") ///
           size(small) position(5) ring(0)) ///
    plot1opts(lcolor(green) lpattern(solid) lwidth(thick)) ///
    plot2opts(lcolor(orange) lpattern(dash) lwidth(thick)) ///
    ci1opts(color(green%20)) ///
    ci2opts(color(orange%20)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    name(fig_self, replace) ///
    nodraw

* 合并图
graph combine fig_comp fig_self, ///
    rows(1) ///
    graphregion(color(white)) ///
    xsize(12) ysize(5) ///
    imargin(medium) ///
    name(combined_fig, replace)

graph export "$outpath/Fig4_combined_final.png", replace width(2000)

di "✓ 最终合并图已保存: $outpath/Fig4_combined_final.png"
di "  - 白色背景"
di "  - 有表头"
di "  - 子图有标题"

* 清理临时图形
graph drop fig_comp fig_self combined_fig


* ============================================================================
* 稳健性检验
* ============================================================================

di _newline(3) "=============================================="
di "     PART 5: 稳健性检验"
di "=============================================="

* ----- 稳健性检验1：更换为Goh（2025）的测量 -----
* ----- Model 1: 仅控制变量 -----
di _newline ">>> Model 1: 仅控制变量"
reg Effectuation $control i.region_num, robust
est store m1

* ----- Model 2: + GenAI依赖 + GenAI² -----
di _newline ">>> Model 2: + GenAI依赖 + GenAI²"
reg Effectuation GenAI_Goh_c GenAI_Goh_sq $control, robust
est store m2

* ----- Model 3: + Cog_c为因变量 -----

reg Cog_c GenAI_Goh_c GenAI_Goh_sq $control, robust
est store m3

* ----- Model 4: + 中介效应全模型 -----

reg Effectuation GenAI_Goh_c GenAI_Goh_sq Cog_c $control, robust
est store m4

* ----- Model 7: + 调节变量（环境竞争强度） -----

reg Cog_c GenAI_Goh_c GenAI_Goh_sq GenAI_Goh_Comp GenAI_Gohsq_Comp Comp_c $control, robust
est store m5

* ----- Model 8: + 调节变量（创业者自我效能感） -----

reg Cog_c GenAI_Goh_c GenAI_Goh_sq GenAI_Goh_Self GenAI_Gohsq_Self Self_c $control, robust
est store m6

* ----- Model 9: + 全模型 -----

reg Effectuation GenAI_Goh_c GenAI_Goh_sq Cog_c GenAI_Goh_Comp GenAI_Gohsq_Comp Comp_c GenAI_Goh_Self GenAI_Gohsq_Self Self_c $control, robust
est store m7

* ----- 导出回归结果 -----
esttab m1 m2 m3 m4 m5 m6 m7 using "$outpath/reg_robust1_changeIV1.rtf", replace ///
    b(%6.3f) se(%6.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    ar2(3) ///
    compress nogap ///
    mtitles("Model1" "Model2" "Model3" "Model4" "Model5") ///
    title("Table 2: Hierarchical Regression Results") ///
    order(GenAI_c GenAI_sq Comp_c GenAI_Comp GenAIsq_Comp Self_c GenAI_Self GenAIsq_Self) ///
    note("注: 括号内为稳健标准误; * p<0.1, ** p<0.05, *** p<0.01")
	
	
* ----- 稳健性检验2：增加风险承担水平控制变量 -----
di _newline ">>> 稳健性检验：增加风险承担水平"

* 使用扩展的控制变量集
reg Effectuation $control_robust, robust
est store robust_risk1

* 主效应
reg Effectuation GenAI_c GenAI_sq $control_robust, robust
est store robust_risk2

* 中介路径
reg Cog_c GenAI_c GenAI_sq $control_robust, robust
est store robust_risk3

* 全模型
reg Effectuation GenAI_c GenAI_sq Cog_c $control_robust, robust
est store robust_risk4

* 调节模型
reg Cog_c GenAI_c GenAI_sq GenAI_Comp GenAIsq_Comp Comp_c $control_robust, robust
est store robust_risk5

reg Cog_c GenAI_c GenAI_sq GenAI_Self GenAIsq_Self Self_c $control_robust, robust
est store robust_risk6

reg Effectuation GenAI_c GenAI_sq Cog_c GenAI_Comp GenAIsq_Comp ///
    Comp_c GenAI_Self GenAIsq_Self Self_c $control_robust, robust
est store robust_risk7

* 导出结果
esttab robust_risk1 robust_risk2 robust_risk3 robust_risk4 robust_risk5 ///
	robust_risk6 robust_risk7 ///
    using "$outpath/robustness_risk.rtf", replace ///
    b(%6.3f) se(%6.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    ar2(3) compress nogap ///
    title("Table 5: Robustness Check - Risk Propensity Control")
	

* ============================================================================
* 稳健性检验3：permute检验
* ============================================================================
* ----- 稳健性检验3：permute检验 -----

set seed 20240315

* 对GenAI_c做检验
permute GenAI_c _b[GenAI_c], reps(1000): ///
    reg Effectuation GenAI_c GenAI_sq $control
    
* 对GenAI_sq做检验
permute GenAI_sq _b[GenAI_sq], reps(1000): ///
    reg Effectuation GenAI_c GenAI_sq $control



* 保存数据集
save "$outpath/final_dataset.dta", replace



