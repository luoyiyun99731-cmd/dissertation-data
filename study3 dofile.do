*===============================================================
* Stata回归分析代码
* 数据文件: regression_data_complete.dta
*===============================================================

clear all
set more off

*---------------------------------------------------------------
* 读取数据
*---------------------------------------------------------------
* 请根据实际路径修改
use "/Users/eviane/Desktop/人工智能 创业/data/study 4/new/study 3 data.dta", clear


*===============================================================
* 一、变量编码与标签设置
*===============================================================

*---------------------------------------------------------------
* 创业次数 a1
*---------------------------------------------------------------

capture drop a1_num
label define startup_times_lab ///
    1 "0次" ///
    2 "1次" ///
    3 "2次" ///
    4 "3次" ///
    5 "4次" ///
    6 "5次" ///
    7 "6次以上", replace

encode a1, gen(a1_num) label(startup_times_lab)
label variable a1_num "创业次数"


*---------------------------------------------------------------
* 创业阶段 a3
*---------------------------------------------------------------

capture drop a3_num
label define startup_stage_lab ///
    1 "准备期" ///
    2 "初创期" ///
    3 "成长期" ///
    4 "扩张期", replace

encode a3, gen(a3_num) label(startup_stage_lab)
label variable a3_num "创业阶段"


*---------------------------------------------------------------
* 成立时间 a4
*---------------------------------------------------------------

capture drop a4_num
label define firm_age_lab ///
    1 "小于6个月" ///
    2 "6个月-1年" ///
    3 "1-2年" ///
    4 "2-3年" ///
    5 "3-5年" ///
    6 "5年以上", replace

encode a4, gen(a4_num) label(firm_age_lab)
label variable a4_num "成立时间"


*---------------------------------------------------------------
* 员工人数 a5
*---------------------------------------------------------------

capture drop a5_num
label define employee_lab ///
    1 "0-5人" ///
    2 "6-20人" ///
    3 "21-50人" ///
    4 "50人以上", replace

encode a5, gen(a5_num) label(employee_lab)
label variable a5_num "员工人数"


*---------------------------------------------------------------
* 行业变量 a6：手动编码为数值型变量 a6_num
*---------------------------------------------------------------

capture drop a6_num
gen a6_num = .

replace a6_num = 1  if a6 == "制造业"
replace a6_num = 2  if a6 == "建筑业"
replace a6_num = 3  if a6 == "物流交通"
replace a6_num = 4  if a6 == "教育/培训"
replace a6_num = 5  if a6 == "互联网"
replace a6_num = 6  if a6 == "计算机/软件"
replace a6_num = 7  if a6 == "批发和零售"
replace a6_num = 8  if a6 == "住宿餐饮业"
replace a6_num = 9  if a6 == "金融业"
replace a6_num = 10 if a6 == "房地产业"
replace a6_num = 11 if a6 == "出租/租赁"
replace a6_num = 12 if a6 == "专业服务（如法律/咨询服务）"
replace a6_num = 13 if a6 == "科学研究"
replace a6_num = 14 if a6 == "生活服务（如家政/美发类服务）"
replace a6_num = 15 if a6 == "医疗卫生/社会保障"
replace a6_num = 16 if a6 == "文化娱乐"
replace a6_num = 17 if a6 == "政府事业单位"
replace a6_num = 18 if a6 == "农、林、牧、渔业"
replace a6_num = 19 if a6 == "水利环境公共设施管理"
replace a6_num = 20 if a6 == "电力燃气"
replace a6_num = 21 if a6 == "采矿业"
replace a6_num = 22 if a6 == "国际组织"
replace a6_num = 23 if a6 == "其他（请注明）"

label define industry_lab ///
    1  "制造业" ///
    2  "建筑业" ///
    3  "物流交通" ///
    4  "教育/培训" ///
    5  "互联网" ///
    6  "计算机/软件" ///
    7  "批发和零售" ///
    8  "住宿餐饮业" ///
    9  "金融业" ///
    10 "房地产业" ///
    11 "出租/租赁" ///
    12 "专业服务（如法律/咨询服务）" ///
    13 "科学研究" ///
    14 "生活服务（如家政/美发类服务）" ///
    15 "医疗卫生/社会保障" ///
    16 "文化娱乐" ///
    17 "政府事业单位" ///
    18 "农、林、牧、渔业" ///
    19 "水利环境公共设施管理" ///
    20 "电力燃气" ///
    21 "采矿业" ///
    22 "国际组织" ///
    23 "其他（请注明）", replace

label values a6_num industry_lab
label variable a6_num "行业"


*---------------------------------------------------------------
* AI开始使用年份 a7
*---------------------------------------------------------------

capture drop a7_num
label define ai_start_year_lab ///
    1 "2022年" ///
    2 "2023年" ///
    3 "2024年" ///
    4 "2025年", replace

encode a7, gen(a7_num) label(ai_start_year_lab)
label variable a7_num "AI开始使用年份"

capture drop AI_years
gen AI_years = 2026 - (2021 + a7_num)
label variable AI_years "AI使用年限"


*---------------------------------------------------------------
* 使用频率 a8
*---------------------------------------------------------------

capture drop a8_num
label define use_frequency_lab ///
    1 "1-2次" ///
    2 "3-5次" ///
    3 "6-10次" ///
    4 "10次以上", replace

encode a8, gen(a8_num) label(use_frequency_lab)
label variable a8_num "AI使用频率"


*---------------------------------------------------------------
* 使用时长 a9
*---------------------------------------------------------------

capture drop a9_num
label define use_duration_lab ///
    1 "5分钟以内" ///
    2 "5-15分钟" ///
    3 "15-30分钟" ///
    4 "30分钟-1小时" ///
    5 "1小时以上", replace

encode a9, gen(a9_num) label(use_duration_lab)
label variable a9_num "AI使用时长"


*---------------------------------------------------------------
* 注意力检测题 a10
*---------------------------------------------------------------

capture drop a10_num
label define fruit_lab ///
    1 "苹果" ///
    2 "橘子" ///
    3 "葡萄" ///
    4 "香蕉" ///
    5 "西瓜", replace

encode a10, gen(a10_num) label(fruit_lab)
label variable a10_num "注意力检测题"


*---------------------------------------------------------------
* 性别
*---------------------------------------------------------------

capture drop posttest_gender_num
label define gender_lab ///
    1 "男" ///
    2 "女", replace

encode posttest_gender, gen(posttest_gender_num) label(gender_lab)
label variable posttest_gender_num "性别"


*---------------------------------------------------------------
* 年龄
*---------------------------------------------------------------

capture drop posttest_age_num
label define age_lab ///
    1 "18-25岁" ///
    2 "26-30岁" ///
    3 "31-35岁" ///
    4 "36-40岁" ///
    5 "41-45岁" ///
    6 "46-50岁" ///
    7 "51-55岁" ///
    8 "56-60岁" ///
    9 "60岁以上", replace

encode posttest_age, gen(posttest_age_num) label(age_lab)
label variable posttest_age_num "年龄"


*---------------------------------------------------------------
* 学历
*---------------------------------------------------------------

capture drop posttest_education_num
label define edu_lab ///
    1 "小学及以下" ///
    2 "初中" ///
    3 "普高/中专/技校/职高" ///
    4 "专科" ///
    5 "本科" ///
    6 "硕士" ///
    7 "博士", replace

encode posttest_education, gen(posttest_education_num) label(edu_lab)
label variable posttest_education_num "学历"


*===============================================================
* 二、检查编码结果
*===============================================================

tab a1 a1_num, missing
tab a3 a3_num, missing
tab a4 a4_num, missing
tab a5 a5_num, missing
tab a6 a6_num, missing
tab a7 a7_num, missing
tab a8 a8_num, missing
tab a9 a9_num, missing
tab a10 a10_num, missing

tab posttest_gender posttest_gender_num, missing
tab posttest_age posttest_age_num, missing
tab posttest_education posttest_education_num, missing

* 检查行业是否有未成功编码
list a6 if missing(a6_num)
count if missing(a6_num)


*===============================================================
* 三、因变量：效果逻辑及四个维度
*===============================================================

*---------------------------------------------------------------
* 整体效果逻辑
*---------------------------------------------------------------

capture drop effect_logic
egen effect_logic = rowmean(b1_rev b2_rev b3_rev b4_rev b5_rev b6_rev b7_rev ///
                            b8_rev b9_rev b10_rev b11_rev b12_rev ///
                            b13_rev b14_rev b15_rev b16_rev ///
                            b17_rev b18_rev b19_rev b20_rev b21_rev b22_rev)
label variable effect_logic "Effectuation logic / 效果逻辑"


*---------------------------------------------------------------
* 四个维度
*---------------------------------------------------------------

capture drop means_orientation
egen means_orientation = rowmean(b1_rev b2_rev b3_rev b4_rev b5_rev b6_rev b7_rev)
label variable means_orientation "Means orientation / 手段导向"

capture drop affordable_loss
egen affordable_loss = rowmean(b8_rev b9_rev b10_rev b11_rev b12_rev)
label variable affordable_loss "Affordable loss / 可承受损失"

capture drop partnership
egen partnership = rowmean(b13_rev b14_rev b15_rev b16_rev)
label variable partnership "Partnership / 合作伙伴"

capture drop contingency
egen contingency = rowmean(b17_rev b18_rev b19_rev b20_rev b21_rev b22_rev)
label variable contingency "Contingency / 接纳意外"


*===============================================================
* 四、任务投入度
*===============================================================

capture drop ti_mean
egen ti_mean = rowmean(task_involvement_1 task_involvement_2 task_involvement_3 task_involvement_4)
label variable ti_mean "任务投入度均值"


*===============================================================
* 五、自变量：GenAI使用/依赖程度
*===============================================================

*---------------------------------------------------------------
* g1-g12 的均值
*---------------------------------------------------------------

capture drop genai
egen genai = rowmean(g1 g2 g3 g4 g5 g6 g7 g8 g9 g10 g11 g12)
label variable genai "GenAI reliance mean of g1-g12"


*---------------------------------------------------------------
* 中心化 GenAI
*---------------------------------------------------------------

capture drop genai_c
summarize genai, meanonly
gen genai_c = genai - r(mean)
label variable genai_c "Centered GenAI reliance"


*---------------------------------------------------------------
* 中心化平方项
*---------------------------------------------------------------

capture drop genai_c2
gen genai_c2 = genai_c^2
label variable genai_c2 "Squared centered GenAI reliance"


*===============================================================
* 六、交互项生成
*===============================================================

*---------------------------------------------------------------
* 调节变量1：交互顺序 interaction_order
*---------------------------------------------------------------

capture drop order_x_genai_c
gen order_x_genai_c = interaction_order * genai_c
label variable order_x_genai_c "Interaction order × Centered GenAI"

capture drop order_x_genai_c2
gen order_x_genai_c2 = interaction_order * genai_c2
label variable order_x_genai_c2 "Interaction order × Squared centered GenAI"


*---------------------------------------------------------------
* 调节变量2：AI可解释性 ai_reasoner
*---------------------------------------------------------------

capture drop reasoner_x_genai_c
gen reasoner_x_genai_c = ai_reasoner * genai_c
label variable reasoner_x_genai_c "AI reasoner × Centered GenAI"

capture drop reasoner_x_genai_c2
gen reasoner_x_genai_c2 = ai_reasoner * genai_c2
label variable reasoner_x_genai_c2 "AI reasoner × Squared centered GenAI"


*===============================================================
* 七、定义控制变量与固定效应
*===============================================================

global controls "ti_mean a1_num a2 a3_num a4_num a5_num AI_years a8_num a9_num posttest_gender_num posttest_age_num posttest_education_num"

global industry_fe "i.a6_num"


*===============================================================
* 八、描述性统计与相关性分析
*===============================================================

*---------------------------------------------------------------
* 8.1 描述性统计变量
* 行业为类别变量，可以放入描述性统计，但不建议放入相关性矩阵
*---------------------------------------------------------------

global desc_vars effect_logic means_orientation affordable_loss partnership contingency ///
                 genai genai_c genai_c2 ///
                 interaction_order ai_reasoner ///
                 ti_mean a1_num a2 a3_num a4_num a5_num a6_num AI_years a8_num a9_num ///
                 posttest_gender_num posttest_age_num posttest_education_num

summarize $desc_vars

tabstat $desc_vars, ///
    statistics(n mean sd min max) ///
    columns(statistics)


*---------------------------------------------------------------
* 8.2 导出描述性统计
*---------------------------------------------------------------

estpost tabstat $desc_vars, ///
    statistics(n mean sd min max) ///
    columns(statistics)

esttab using "/Users/eviane/Desktop/人工智能 创业/data/study 4/descriptive_statistics.rtf", ///
    cells("count(fmt(0)) mean(fmt(3)) sd(fmt(3)) min(fmt(3)) max(fmt(3))") ///
    title("描述性统计") ///
    replace


*---------------------------------------------------------------
* 8.3 相关性分析变量
* 不建议将行业类别变量 a6_num 放入相关性矩阵
*---------------------------------------------------------------

global corr_vars genai effect_logic  ///
                 interaction_order ai_reasoner ///
                 a1_num a2 a3_num a4_num a5_num AI_years a8_num a9_num ///
                 posttest_gender_num posttest_age_num posttest_education_num

pwcorr $corr_vars, sig star(0.05)


*---------------------------------------------------------------
* 8.4 导出相关性矩阵
*---------------------------------------------------------------

estpost correlate $corr_vars, matrix

esttab using "/Users/eviane/Desktop/人工智能 创业/data/study 4/correlation_matrix.rtf", ///
    unstack not noobs compress ///
    b(%9.3f) ///
    title("相关性分析矩阵") ///
    replace


*===============================================================
* 九、主回归分析：以 effect_logic 为因变量
* 加入行业固定效应
*===============================================================

*---------------------------------------------------------------
* 模型1：基准模型，仅控制变量 + 行业固定效应
*---------------------------------------------------------------

reg effect_logic $controls $industry_fe
est store m1


*---------------------------------------------------------------
* 模型2：倒U型检验
*---------------------------------------------------------------

reg effect_logic genai_c genai_c2 $controls $industry_fe
est store m2


*---------------------------------------------------------------
* 模型3：交互顺序调节效应
*---------------------------------------------------------------

reg effect_logic genai_c genai_c2 interaction_order ///
    order_x_genai_c order_x_genai_c2 ///
    $controls $industry_fe
est store m3


*---------------------------------------------------------------
* 模型4：AI可解释性调节效应
*---------------------------------------------------------------

reg effect_logic genai_c genai_c2 ai_reasoner ///
    reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store m4


*---------------------------------------------------------------
* 模型5：两个调节变量同时进入
*---------------------------------------------------------------

reg effect_logic genai_c genai_c2 ///
    interaction_order order_x_genai_c order_x_genai_c2 ///
    ai_reasoner reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store m5


*===============================================================
* 十、主回归结果输出
*===============================================================

esttab m1 m2 m3 m4 m5 using "/Users/eviane/Desktop/人工智能 创业/data/study 4/regression_results.rtf", ///
    b(%9.3f) se(%9.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    r2 ar2 ///
    drop(*.a6_num) ///
    title("主回归分析结果") ///
    mtitles("基准模型" "倒U型" "交互顺序调节" "AI可解释性调节" "双调节模型") ///
    addnotes("行业固定效应：是") ///
    replace


*===============================================================
* 十一、四个维度分维度检验
*===============================================================

*---------------------------------------------------------------
* 维度1：手段导向 means_orientation
*---------------------------------------------------------------
reg means_orientation genai_c genai_c2 interaction_order ///
    order_x_genai_c order_x_genai_c2 ///
    $controls $industry_fe
est store mo3

reg means_orientation genai_c genai_c2 ai_reasoner ///
    reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store mo4

*---------------------------------------------------------------
* 维度2：可承受损失 affordable_loss
*---------------------------------------------------------------


reg affordable_loss genai_c genai_c2 interaction_order ///
    order_x_genai_c order_x_genai_c2 ///
    $controls $industry_fe
est store al3

reg affordable_loss genai_c genai_c2 ai_reasoner ///
    reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store al4

*---------------------------------------------------------------
* 维度3：合作伙伴 partnership
*---------------------------------------------------------------
reg partnership genai_c genai_c2 interaction_order ///
    order_x_genai_c order_x_genai_c2 ///
    $controls $industry_fe
est store ps3

reg partnership genai_c genai_c2 ai_reasoner ///
    reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store ps4

*---------------------------------------------------------------
* 维度4：接纳意外 contingency
*---------------------------------------------------------------
reg contingency genai_c genai_c2 interaction_order ///
    order_x_genai_c order_x_genai_c2 ///
    $controls $industry_fe
est store ct3

reg contingency genai_c genai_c2 ai_reasoner ///
    reasoner_x_genai_c reasoner_x_genai_c2 ///
    $controls $industry_fe
est store ct4


*---------------------------------------------------------------
* 四个维度交互顺序调节模型比较
*---------------------------------------------------------------

esttab mo3 al3 ps3 ct3 using "/Users/eviane/Desktop/人工智能 创业/data/study 4/dimension_order_moderation_comparison.rtf", ///
    b(%9.3f) se(%9.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    r2 ar2 ///
    drop(*.a6_num) ///
    title("四个维度交互顺序调节检验比较") ///
    mtitles("手段导向" "可承受损失" "合作伙伴" "接纳意外") ///
    addnotes("行业固定效应：是") ///
    replace


*---------------------------------------------------------------
* 四个维度AI可解释性调节模型比较
*---------------------------------------------------------------

esttab mo4 al4 ps4 ct4 using "/Users/eviane/Desktop/人工智能 创业/data/study 4/dimension_reasoner_moderation_comparison.rtf", ///
    b(%9.3f) se(%9.3f) ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    r2 ar2 ///
    drop(*.a6_num) ///
    title("四个维度AI可解释性调节检验比较") ///
    mtitles("手段导向" "可承受损失" "合作伙伴" "接纳意外") ///
    addnotes("行业固定效应：是") ///
    replace


