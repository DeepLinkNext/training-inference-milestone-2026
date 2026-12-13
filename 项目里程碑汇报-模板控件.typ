// 在本目录执行 typst compile 项目里程碑汇报-模板控件.typ
// 主题取自 deeplink-technical-brief-theme/examples/themed.typ 的里程碑示例。
// 随稿附上所用的主题源文件，以便在本项目目录中独立编译。
#import "theme/lib.typ" as brief
#import "theme/课题一/导航页.typ" as nav
#import "插图/项目研究方案与课题设置.typ" as scheme
#import "插图/技术成果布局.typ" as tech

#let colors = brief.color-scheme("pvisor")
#let config = brief.preset(colors: "pvisor", style: "pvisor", control-shape: "rounded", takeaway-position: "inline")
#let config = config + (typography: config.typography + (body-fonts: ("Source Han Sans SC", "PingFang SC", "Noto Sans SC"),),)
#let info = brief.metadata(
  title: [面向国产硬件的软硬协同\ 训推关键技术与系统],
  subtitle: [2026 年度里程碑检查暨第四季度项目推进会],
  author: [项目组汇报初稿],
  date: [2026 年 12 月],
  institution: [新一代人工智能国家科技重大专项],
)
#show: brief.theme.with(config: config, metadata: info)
#set document(title: "面向国产硬件的软硬协同训推关键技术与系统 · 2026 年度里程碑汇报初稿")
#let opening(body) = text(size: 13.2pt, weight: "bold", fill: colors.navy, body)
#let result-number(value) = text(fill: rgb("#B52329"), weight: "semibold", value)
#let evidence(file, height, description) = align(center, image("佐证/" + file, width: 100%, height: height, fit: "contain", alt: description))
#let exhibit(title, file, height, description) = [
  #text(size: 11pt, weight: "semibold", fill: colors.navy, title)
  #v(5pt)
  #evidence(file, height, description)
]
#let tbl(cols, size: 10.4pt, row-height: auto, ..rows) = brief.data-table(rows.pos(), columns: cols, size: size, highlight-last: false, row-height: row-height)

#nav.cover()
#nav.agenda()
#nav.chapter(1)

// 左图取自用户所给参考页的《人民日报》头版剪报，按报纸原版核对报道日期和版次。
#brief.slide([项目背景｜高端芯片与基础软件需要协同攻关])[
  #grid(columns: (0.88fr, 1.25fr), gutter: 11pt, align: horizon,
    [
      #evidence("人民日报20250427头版报道节选.png", 166pt, "2025 年 4 月 27 日《人民日报》头版剪报，含报头、日期及关于中央政治局第二十次集体学习的报道。")
      #v(1pt)
      #align(center)[#text(size: 8.5pt)[《人民日报》2025 年 4 月 27 日，第 1 版（节选）]]
    ],
    brief.callout(accent: colors.navy, fill: rgb("#EAF2F8"), [
      #text(size: 11.6pt, weight: "semibold", fill: colors.navy)[“集中力量攻克高端芯片、基础软件等核心技术，构建自主可控、协同运行的人工智能基础软硬件系统。”]
      #v(1pt)
      #align(right)[#text(size: 8.6pt)[习近平，二十届中央政治局第二十次集体学习，2025 年 4 月 25 日]]
      #v(2pt)
      #line(length: 100%, stroke: 0.45pt + rgb("#A5BDD2"))
      #v(1pt)
      #text(size: 11.6pt, weight: "semibold", fill: colors.navy)[“加快突破人工智能基础理论和核心技术，推进人工智能模型架构改进、算法优化，强化‘模芯云用’协同创新。”]
      #v(1pt)
      #align(right)[#text(size: 9.3pt)[“十五五”规划纲要第四篇，2026 年 3 月]]
    ]))
  #v(1pt)
  #brief.banner(text(size: 10pt)[本项目], text(size: 12pt)[面向国产芯片，贯通模型训练、仿真验证和推理应用。], accent: colors.navy)
]

// 原图来源：上海人工智能实验室 https://www.shlab.org.cn/news/5444307 及 OpenAI 的两篇研究报道。
#brief.slide([OpenAI 与书生模型参与前沿数学证明和理论物理研究])[
  #opening[OpenAI 参与流体与粒子物理研究，许地生团队借助书生证明了三维 Ghys 猜想。]
  #v(6pt)
  #set text(size: 10.2pt)
  #let label(body) = brief.key-term(text(size: 11.2pt, body))
  #let fig(file, description) = align(center, image("插图/" + file, width: 100%, height: 71pt, fit: "contain", alt: description))
  #let caption(body) = align(center, text(size: 8.6pt, body))
  #let date(body) = text(size: 9.3pt, weight: "semibold", fill: colors.navy, body)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 5pt,
    label([数学｜三维流体的奇点形成]),
    label([物理｜标准模型的候选格点定义]),
    label([数学｜三维吉斯猜想获证]),
    fig("OpenAI-Navier-Stokes原图.png", "OpenAI 原图：涡旋向内盘旋并沿轴向拉伸。"),
    fig("OpenAI-标准模型格点原图.png", "OpenAI 原图：三种格距下的费米子相位变化及其修正。"),
    fig("书生S2-Ghys猜想人机协同推演原图.png", "上海人工智能实验室原图，展示多轮人机交互及各轮递归求解结构。"),
    caption([涡旋向内盘旋并沿轴向拉伸]), caption([三种格距下的费米子相位修正]), caption([书生 S2 的多轮推演与问题分解]),
    [OpenAI 内部模型证明，在特定光滑外力作用下，三维不可压缩流体可从静止演化到局部速度无界。],
    [物理学家 Nathaniel Craig 与 GPT-6 Astra 合作，为有限格距上的手征费米子构造了规范不变的测度。连续时空极限仍待研究。],
    [上海 AI 实验室的书生 Intern-S2 分解命题，大湾区大学许地生教授与张洁松筛选思路并反馈，解决了悬而未决 #result-number[30 余年] 的数学难题。],
    date([26年 9 月公开 Lean 证明]), date([26年 11 月公开人机协作的推导过程。]), date([2026 年 10 月公布，已形式化验证。]))
]

// 左栏两张架构图来自上海人工智能实验室新闻稿 https://www.shlab.org.cn/news/5444288 和 https://www.shlab.org.cn/news/5444298 。
// 中栏上图取自 3 月 20 日实施方案评审稿第 10 页，下图取自 9 月 13 日端砚发布稿 https://www.shlab.org.cn/news/5444294 。右图取自实施方案评审稿第 11 页。
#brief.slide([科学智能训推系统面临三项挑战])[
  #v(14pt)
  #let heading(s) = align(center, brief.key-term(text(size: 12.8pt, s)))
  #let chip(name, file) = stack(dir: ttb, spacing: 2pt,
    evidence(file, 34pt, "实施方案中的厂商芯片示意图"), align(center, text(size: 8pt, name)))
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 10pt, row-gutter: 8pt,
    heading([科学基座模型结构新要求]), heading([科学发现研究新范式]), heading([国产架构落地新挑战]),
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: colors.navy)[Mobius｜各推理层共用一个记忆池]
      #align(center, image("插图/Mobius架构-上海AI实验室新闻原图.png", width: 100%, height: 61pt, fit: "contain",
        alt: "左为各层分别存储知识的 Transformer，右为各推理层共享记忆池的 Mobius。"))
      #v(4pt)
      #text(size: 9.4pt, weight: "semibold", fill: colors.navy)[NCP｜先预测概念，再生成词元]
      #image("插图/NCP架构-上海AI实验室新闻原图.png", width: 100%, height: 56pt, fit: "contain",
        alt: "NCP 架构中，概念模块位于词元编码器和解码器之间，预测跨词元的概念来指导生成。")
      #v(2pt)
      #text(size: 9.6pt)[共享记忆增加访存与通信压力，概念预测则改变了词元的生成流程。]
    ],
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: colors.navy)[3 月｜项目提出科学发现流程]
      #evidence("实施方案-科学发现流程.png", 61pt, "3 月实施方案评审原图，智能体参与文献调研、提出假设和实验验证，并根据结果迭代。")
      #v(4pt)
      #link("https://discovery.intern-ai.org.cn/chat",
        text(size: 9.4pt, weight: "semibold", fill: colors.navy)[9 月｜书生·端砚全面开放])
      #image("插图/书生端砚-科研工作台官方截图.png", width: 100%, height: 56pt, fit: "contain",
        alt: "上海人工智能实验室公开发布的书生·端砚科研工作台首页。")
      #v(2pt)
      #text(size: 9.6pt)[在蛋白质进化研究中，端砚用实验结果指导下一轮计算设计。]
    ],
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: colors.navy)[通用 GPU 架构（GPGPU）]
      #block(width: 100%, height: 61pt, align(horizon, grid(columns: (1fr, 1fr), column-gutter: 4pt,
        chip([海光 BW1000], "实施方案-海光.jpeg"), chip([沐曦 C500/C550], "实施方案-沐曦.png"))))
      #v(4pt)
      #text(size: 9.4pt, weight: "semibold", fill: colors.navy)[AI 加速架构（NPU / XPU）]
      #block(width: 100%, height: 56pt, align(horizon, grid(columns: (1fr, 1fr), column-gutter: 4pt,
        chip([昇腾 910B/910C], "实施方案-昇腾.jpeg"), chip([昆仑芯 P800], "实施方案-昆仑芯.png"))))
      #v(2pt)
      #text(size: 9.6pt)[上层共用训推框架，底层按芯片架构适配算子库和通信库。]
    ])
]



// 实施方案第 14 页，按项目汇报要求重绘。六类应用为规划方向。

#brief.slide([课题拆解])[
  #opening[四个研发课题提供预训练、后训练、仿真和推理能力，由课题五集成。]
  #v(6pt)
  #scheme.diagram()
]

// 左图为项目组提供的超智融合平台（4.0）总体设计图。右图为课题五第 12 页的联调流程原图。
#brief.slide([集成目标])[
  #opening[“高原出高峰”——集成国产算力与科学基础模型，支撑各领域取得科学突破。]
  #v(8pt)
  #brief.columns((1fr, 1.18fr), gap: 13pt,
    [
      #exhibit([算力平台总体设计], "超智融合平台总体设计.png", 106pt, "训推系统、科学仿真平台与外部协同项目群支撑超智融合平台（4.0），上接端砚平台及算网融合、算电协同。")
      #v(7pt)
      下一阶段，计划将预训练、后训练、推理和环境服务接入超智融合平台（4.0），支撑端砚科学发现任务。
    ], [
      #exhibit([项目内部集成], "统一平台联调流程.png", 106pt, "项目内部各课题与统一训推平台的联调流程。")
      #v(7pt)
      先完成项目内部集成，再按实验室算力总体布局，推进训推系统与算力平台集成。
    ])
]

// “成果”列沿用项目任务书的成果名称。同页相邻指标共享成果单元格。
#let test-extract(conclusion, first-label, second-label, first, second) = {
  v(6pt)
  grid(columns: (1.04fr, 2fr), column-gutter: 13pt, align: left + horizon,
    grid(columns: (1fr,), row-gutter: 4pt, align: left + top,
      text(size: 10pt, weight: "semibold", fill: colors.navy)[第三方测试结果],
      text(size: 9.2pt, conclusion)),
    grid(columns: (1fr, 1fr), column-gutter: 10pt, row-gutter: 3pt, align: center + horizon,
      first, second,
      ..(first-label, second-label).map(label => text(size: 8.5pt, fill: rgb("#41536B"), label))))
}
#let milestone-table(row-padding, body-size: 9.5pt, widths: (1.07fr, 0.99fr, 1.76fr, 2.05fr), ..cells) = {
  set text(size: body-size)
  set par(leading: 0.36em)
  block(width: 100%, radius: 5pt, clip: true, stroke: 0.4pt + colors.border, table(columns: widths,
    align: left + horizon, inset: (x: 4pt, y: row-padding),
    stroke: 0.4pt + colors.border,
    fill: (x,y) => if y == 0 { colors.navy } else if x == 0 { colors.pale },
    table.header(..([成果], [指标], [里程碑要求], [完成情况]).map(it =>
      table.cell(inset: (x: 4pt, y: 3pt), text(fill: white, weight: "bold", it)))),
    ..cells.pos()))
}
#let outcome(n, name) = table.cell(rowspan: n, text(weight: "medium", fill: colors.navy, name))
#let pretrain = [面向国产算力的大模型预训练系统]
#let rl = [面向国产算力的大模型强化学习后训练框架]
#let env = [面向多模态与智能体的大模型后训练仿真环境服务系统]
#let inference = [面向国产硬件极致性能优化的推理引擎]
#let platform = [面向国产芯片环境的统一训推平台设计]

// 依据：项目任务书正文第 6–10 页，课题一第 8、12–15 页。
#brief.slide([项目进展｜大模型预训练])[
  #text(size: 11.4pt, weight: "bold", fill: colors.navy)[国产算力支持千亿参数 Intern S2 预训练，万卡 MoE 训练持续超过 2 EFLOPS。]
  #v(8pt)
  #milestone-table(7pt,
    outcome(3, pretrain), [1.1 模型支持能力], [在国产算力上支持 #result-number[1 款千亿参数]大语言模型预训练。], [曙光 8000 已支持#result-number[千亿参数] Intern S2 系列预训练。],
    [1.2 集群规模与算力效率], [完成 MoE 模型关键技术验证。], [万亿参数 MoE 在 #result-number[12,288] 张国产卡上持续超过 #result-number[2 EFLOPS]，模型算力利用率（MFU）为 #result-number[35%]。],
    [1.3 稳定性与可靠性], [完成快速检查点关键技术研究。], [128 卡千亿参数试验中，检查点写出时间缩短 #result-number[30.89%]。],
  )
  #test-extract([128 张海光卡上，Intern S2-173B 连续训练 500 步无跳步。188B 模型检查点写入耗时缩短 #result-number[30.89%]。],
    [Intern S2-173B 训练损失曲线], [检查点写入 · 32.434 秒 → 22.416 秒],
    evidence("测试记录-预训练损失.png", 49pt, "Intern S2-173B 连续训练 500 步的损失曲线"),
    evidence("测试记录-检查点写入.png", 49pt, "检查点平均写入耗时由 32.434 秒降至 22.416 秒"))
]

// 依据：项目任务书正文第 6–14 页，课题二第 5–14 页。
#brief.slide([项目进展｜强化学习后训练])[
  #text(size: 11.4pt, weight: "bold", fill: colors.navy)[后训练框架已适配 4 种算法、6 款模型，并在国产千卡集群上运行了数学和代码任务。]
  #v(8pt)
  #milestone-table(2pt,
    outcome(4, rl), [2.1 后训练算法国产适配], [适配 #result-number[≥4 种]主流强化学习算法和 #result-number[≥6 款]基础模型，选型须经主责单位认可。], [#result-number[4 种]算法和 #result-number[6 款]模型已在 3 种硬件配置上完成 #result-number[72 组]测试。],
    [2.2 训练效果与开源], [在认可任务上达到业界公开可复现最高水平，核心功能在国家级人工智能开源社区开源。], [数学答对 #result-number[22/30] 题、代码答对 #result-number[18/100] 题，均超过三种对照框架的最佳值。DLRL 核心功能已在 DeepLink 开源。],
    [2.3 国产芯片强化学习训推加速], [支持 #result-number[>2 类]认可国产芯片。典型任务训练成本较 H100 降低 #result-number[≥30%]，MFU #result-number[>20%]，成本按认可场景的日志核算。], [同精度训练算力预算（FLOPs）较 H100 降低 #result-number[42.1%]，MFU 为 #result-number[21.81%]。],
    [2.4 国产千卡规模典型强化学习后训练验证], [在主责单位真实场景中#result-number[千卡]稳定运行，有效训练时长达到同期同类框架最高水平，验证 #result-number[≥2 类]任务。], [昇腾 910C 千卡数学、代码作业分别运行 #result-number[10 小时 18 分]、#result-number[10 小时 51 分]。],
  )
  #test-extract([昇腾 910C 上，DLRL 在数学和代码两项评测中均提高了答对题数。],
    [数学 AIME · 训前与训后答对题数], [代码 TACO · 训前与训后答对题数],
    text(size: 13pt)[5/30 → #result-number[22/30]],
    text(size: 13pt)[13/100 → #result-number[18/100]])
]

// 项目进展｜智能体仿真环境。采用协作者修订页，保留原表格、实证截图及图注。
#nav.shell(image("佐证/智能体仿真环境与科学应用-三页修订.pdf", page: 1, width: 100%))

// 依据：项目任务书正文第 10–17 页，课题四第 7–11、38 页。
#brief.slide([项目进展｜国产硬件推理引擎])[
  #text(size: 11.4pt, weight: "bold", fill: colors.navy)[采用主责单位建议的 Qwen3.5-35B-A3B，DLEngine 单卡效率下界为 96.47%，达到里程碑门槛。]
  #v(3pt)
  #text(size: 9.2pt)[同机对照：vLLM 0.18.0 → DLEngine（双卡昇腾 910B2）。4.3 为 DLEngine 不同输入长度的对照。]
  #v(4pt)
  #milestone-table(3.2pt, body-size: 9.2pt, widths: (0.82fr, 0.9fr, 1.65fr, 2.66fr),
    outcome(4, inference), [4.1 有效算力], [#result-number[至少 1 类]国产芯片、#result-number[1 个]代表性 #result-number[7B–13B] 模型，单芯片有效算力达理论峰值的 #result-number[≥50%]。], [每卡有效算力下界：vLLM 0.18.0 为 #result-number[6.331]，DLEngine 为 #result-number[18.657] #box[TFLOP/s/卡]。DLEngine 同工况参考上界为 #result-number[19.340] #box[TFLOP/s/卡]，实测下界占该上界的 #result-number[96.47%]。],
    [4.2 吞吐与时延], [在认可场景较基准引擎吞吐提升 #result-number[≥10%]，首词、逐词时延优化 #result-number[5%–8%]，形成可复现大纲及脚本。], [五项任务均达标。MMLU-Pro 输出吞吐由 538.82 增至 1,495.80 词元/秒（#result-number[+177.61%]）。平均首词时延 516.99 → 144.20 秒（−72.1%），逐词时延 40.23 → 21.22 毫秒（−47.3%）。],
    [4.3 长上下文], [#result-number[16K] 稳定推理，吞吐与 #result-number[4K] 同量级，首词和逐词时延 #result-number[P95/P99] 无异常陡升。], [输入由 4K 增至 16K，吞吐由 263.566 降至 159.316 词元/秒，保持率 #result-number[60.45%]（门槛 50%）。首词、逐词 P99 时延分别为 4K 的 2.589、1.584 倍，均在 3 倍、2 倍上限内。],
    [4.4 单位成本], [代表性场景单位词元成本降低 #result-number[≥10%]，高负载芯片利用率优于基线。], [MMLU-Pro 每百万输出词元成本由 2.685 降至 0.967 元（#result-number[−63.98%]）。双卡 AI Core 利用率由 35.71% 升至 77.98%（#result-number[+42.27 个百分点]）。],
  )
]

// 依据：项目任务书正文第 14–17 页，课题五第 5、18 页。
#brief.slide([项目进展｜统一训推平台])[
  #text(size: 11.4pt, weight: "bold", fill: colors.navy)[平台 3 个核心模块已通过 Alpha 内测并在内部开源，已出具 1 份应用证明。]
  #v(8pt)
  #milestone-table(12pt,
    outcome(2, platform), [5.1 开源与生态建设], [核心模块完成 Alpha 版本内测，并在内部开源。], [#result-number[3 个]核心模块通过 Alpha 内测及内部开源核验。],
    [5.2 行业落地示范], [启动 #result-number[1 个]典型场景的试点验证。], [已出具\ #result-number[1 份]应用证明。],
  )
  #test-extract([Pulsing、Persisting 和 probing 均成功安装，并通过 Alpha 功能测试。],
    [通过安装测试的核心模块], [三个模块的安装与 Alpha 功能测试记录],
    text(size: 13pt)[#result-number[3/3] 个模块],
    evidence("测试记录-平台内测.png", 45pt, "三个模块的安装与功能测试结果均为 PASS"))
]

#nav.chapter(2)

// 模型特点与应用见上海人工智能实验室：https://www.shlab.org.cn/news/5444309
// 科研问答据课题四第 13 页；DeepSWE 轨迹吞吐据课题五第 16 页图 5(a)。
#brief.slide([集成成果（一）：书生 A1.5 智能体模型推理])[
  #set par(spacing: 4pt)
  #text(size: 12pt, weight: "bold", fill: colors.navy)[书生 A1.5 能将科研问题拆成子任务，调度多个智能体并行调研，再核验结果。]
  #v(3pt)
  #text(size: 10.8pt)[面向文献调研、科学问答等多步任务，本次用长回答和软件任务轨迹回放测试推理性能。]
  #v(6pt)
  #text(size: 10pt, fill: colors.navy)[同机对照：vLLM 0.30.0 与 DLEngine，双卡昇腾 910B2，BF16，双卡张量并行。]
  #v(8pt)
  #grid(columns: (1fr, 1fr), column-gutter: 13pt,
    [
      #text(size: 11pt, weight: "bold", fill: colors.navy)[科研问答｜38 道题，并发 4]
      #v(5pt)
      #text(size: 9.5pt)[不同回答长度下的输出吞吐（词元/秒）]
      #v(4pt)
      #tbl((1.04fr, 1.12fr, 1.04fr), size: 10pt, row-height: (25pt, 25pt, 25pt),
        ([输出词元], [vLLM 0.30.0], [DLEngine]),
        ([8,192], [124.58], [#result-number[158.28]]),
        ([16,384], [117.54], [#result-number[146.84]]))
      #v(4pt)
      #text(size: 9pt)[8K 两次对照平均提高 27.08%，16K 首次对照提高 24.92%。]
    ],
    [
      #text(size: 11pt, weight: "bold", fill: colors.navy)[软件任务｜DeepSWE 多轮轨迹回放]
      #v(4pt)
      #evidence("DeepSWE-双引擎对照.png", 125pt, "vLLM 0.30.0 与 DLEngine 在 1、2、4、8 路并发下的输出吞吐，取两轮配对均值。")
    ])
  #v(5pt)
  #block(width: 100%, height: 33pt, fill: rgb("#EEF4F7"), inset: (x: 9pt, y: 5pt),
    grid(columns: (1fr, 1.22fr, 1.45fr), column-gutter: 7pt,
      [#text(size: 8.8pt, fill: colors.navy)[DeepSWE 回放规模] \ #text(size: 10.5pt, weight: "bold")[113 条轨迹 · 并发 8]],
      [#text(size: 8.8pt, fill: colors.navy)[全部轨迹回放用时（分钟）] \ #text(size: 13pt, weight: "bold")[9.60 → #result-number[4.78]]],
      [#text(size: 8.8pt, fill: colors.navy)[后续轮次首词时延中位数（毫秒）] \ #text(size: 13pt, weight: "bold")[1,381 → #result-number[475]]]))
]

// 依据：书生联合研发、架构图、评测与仓库贡献取自课题二第 20–23 页。
#brief.slide([集成成果（二）：支持书生 S2.1 Flash模型研发工作])[
  #opening[项目组参与书生联合研发，320B 模型已接入端砚，下载超过 #result-number[4,000 次]。]
  #v(7pt)
  #brief.columns((1fr, 1fr), gap: 12pt,
    exhibit([模型如何处理科学数据], "课题二-书生S2.1模型架构.png", 125pt, "Sage S2.1 的科学感知、语言与视觉模块，以及科学预测任务。"),
    exhibit([两项模型整体评测], "书生S2.1整体评测.png", 125pt, "课题二原图中的 MLE-bench Lite 与 Terminal-Bench 2.1 两个子图，蓝柱为 Sage S2.1 Flash。"))
  #v(9pt)
  #text(size: 10.7pt)[模型在 MLE-bench Lite 和 Terminal-Bench 2.1 分别得 #result-number[90.3]、#result-number[87.9] 分。项目组另向三个实验室框架提交 104 次变更，已合并 #result-number[58 次]。]
]



#let reserve-summary(problem, method, finding) = {
  let tag(label) = brief.chip(label, accent: colors.navy, size: 9.5pt)
  set text(size: 10.8pt)
  grid(columns: (auto, 1fr), column-gutter: 7pt, row-gutter: 2pt, align: left + horizon,
    tag([难点]), problem, tag([方法]), method,
    grid.cell(align: left + top, tag([结论])), finding)
  v(5pt)
}

#let reserve-figure(title, file, height, description) = [
  #align(center, brief.key-term(text(size: 10.3pt, title)))
  #v(4pt)
  #evidence(file, height, description)
]

#let technical-result(title, summary, columns, split:145) = {
  let highlight(line) = line.split("|").enumerate().map(((i,t)) =>
    if calc.odd(i) { result-number(t) } else { t }).join()
  brief.slide(title)[
    #reserve-summary(..summary.map(highlight))
    #v(4pt)
    #tech.panels(title, summary, columns, split:split)
  ]
}

// 两次独立验证。课题一第 8、12–14 页，课题五第 8 页。
#technical-result("技术成果（一）：国产万卡MoE模型性能优化", (
  "万卡训练中，专家负载波动推高显存峰值，慢卡延长同步等待。",
  "按专家负载动态重算或卸载激活值，按设备拓扑调度万卡作业并诊断慢卡。",
  "两次独立验证：12,288 卡 MoE 训练持续超过 |2 EFLOPS|，万卡训练场通过稳定性验收。",
), (
  ("曙光 8000 · 万亿参数 MoE 训练",
    ("效果","12,288 卡实测 · 模型算力利用率 |35%|",
      ("../佐证/万卡MoE训练效率曲线.png","不同专家负载下的 MoE 训练效率曲线"))),
  ("万卡训练场 · 稳定性验收",
    ("效果","线性加速比 |92%|，有效训练时长占比 |100%|",
      ("../佐证/万卡训练场验收指标.png","万卡训练场三项稳定性验收指标"))),
))

// SDC 架构及检测曲线取自课题一第 17–18 页，LOOP 取自课题五第 9 页。
#technical-result("技术成果（二）：国产万卡静默错误与慢节点诊断", (
  "万卡训练中，计算出错可能没有告警，一个慢进程就能拖慢整组训练。",
  "比对前向计算与重计算的校验值发现静默错误，跨进程查询运行记录定位慢节点。",
  "70B、268B MoE 平均校验开销 |2.35%|；|14/14| 例减速均检出，|12 例|定位到进程或主机。",
), (
  ("静默数据损坏检测",
    ("方法","前向计算与激活重计算双路径校验",
      ("../佐证/静默错误双路径校验.png","前向与重计算路径分别记录校验值并逐位对比")),
    ("效果","生产运行中累计检出的静默错误",
      ("../佐证/静默数据损坏生产检测曲线.png","生产运行中的累计静默错误检出曲线"))),
  ("慢进程诊断",
    ("方法","分布式采集运行记录，跨进程查询",
      ("../佐证/LOOP在线分布式诊断架构.png","训练进程记录、采集与查询的系统架构")),
    ("效果","14 例减速案例的诊断深度对照",
      ("../佐证/慢进程诊断案例对照.png","课题五原图：每个案例定位到的诊断层级"))),
), split: 126)

// 课题二第 16–17 页。采样热图与注意力转换来自两组独立实验。
#technical-result("技术成果（三）：国产芯片的后训练加速技术（@ jitao）", (
  "采样并发变化会使推测解码变慢，训练阶段的注意力计算也难以用足国产卡算力。",
  "采样时按并发选择草稿模型配置，训练时用逐层蒸馏将 GQA 注意力结构转为 MLA。",
  "适配 |4 种算法、6 款模型|。并发 2 时采样达基线的 |1.46 倍|，训练 MFU 从 |21% 升至 25%|。",
), (
  ("采样加速 · 推测解码配置",
    ("方法","依据运行时并发量选择草稿模型配置",
      ("../佐证/后训练采样并发波动.png","强化学习采样过程中并发量随时间变化")),
    ("效果","同一配置：并发 2 为 |1.46 倍|，并发 64 为 0.45 倍",
      ("../佐证/Rollout推测解码参数实验.png","不同并发和草稿模型配置下的采样性能热图"))),
  ("训练优化 · 注意力结构转换",
    ("方法","通过逐层蒸馏将 GQA 转换为 MLA",
      ("../佐证/后训练注意力结构转换.png","GQA、MLA 预填充与解码的注意力结构对照")),
    ("效果","昇腾 910C · 训练模型算力利用率（MFU）",
      (names: ("转换前","转换后"), values: (21,25), unit: "%"))),
), split: 142)

// 沿用协作者修订稿第 2 页的六张原图及各组实验口径。
#technical-result("技术成果（四）：大规模智能体仿真环境服务系统", (
  "新任务的仿真环境开发效率低，智能体多轮调用工具时交互效率低。",
  "复用数据、工具和评分组件构造任务，按轨迹长度安排推理，按动作需求分配算力。",
  "构建环境的代码工作量节省约 |88%|，训练步最高加速 |1.5 倍|。",
), (
  ("仿真环境的组件化模型与自动构造",
    ("方法","基于逆向工程自动构造仿真环境",("../佐证/仿真环境逆向构造.png","基于逆向工程自动构造仿真环境")),
    ("效果","环境版本化拆解管理使代码工作量节省约 |88%|",("../佐证/仿真环境构造工作量.png","不同环境构造方式的代码工作量对照"))),
  ("仿真环境服务的细粒度资源调度",
    ("方法","动作级弹性分配与轨迹级调度",(pairs:(
      ("../佐证/动作级资源复用.png","ARL-Tangram · 动作级资源复用"),
      ("../佐证/轨迹级资源管理.png","Paddle · 轨迹级调度与资源管理")))),
    ("效果","训练步最高加速 |1.5 倍|，放置吞吐达 |1.2–1.5 倍|",(pairs:(
      ("../佐证/轨迹耗时分解.png","ARL-Tangram · 轨迹耗时分解"),
      ("../佐证/轨迹放置吞吐.png","Paddle · Qwen3-14B 轨迹放置"))))),
), split:135)

// 课题五第 10–11 页：两组不同负载的独立回放。架构原图沿用论文名 RoostVM。
#technical-result("技术成果（五）：智能体沙箱内存优化技术", (
  "智能体等待模型回复时，沙箱仍占用内存，限制单机可并发执行的任务数。",
  "宿主机代收模型回复，内存紧张时卸载空闲沙箱，回复到达后恢复执行。",
  "80 条轨迹并发回放时平均内存降低 |43.9%|；另在 32 GiB 下回放 60 个任务，吞吐提高 |16.0%|。",
), (
  ("pVisor · 沙箱卸载与恢复",
    ("方法","宿主机代理 I/O，协调虚拟机暂停与恢复",
      ("../佐证/pVisor微虚拟机架构.png","pVisor（论文名 RoostVM）完整架构图"))),
  ("并发沙箱 · 内存与吞吐实测",
    ("内存","独立实验：96–128 个并发沙箱的内存占用",
      ("../佐证/pVisor并发内存实验.png","多个并发规模下的内存用量与 128 个沙箱的内存变化曲线")),
    ("吞吐","32 GiB · 60 个任务全部通过校验",
      (names: ("基线耗时","主动调度"), values: (54.51,47.01), unit: " 分钟"))),
), split: 190)

// 机制图参考 BidKV 原稿图 2 及 DiffSpec SC26 作者报告第 6–8 页。两图下方使用课题四国产算力实测数据。
// 课题四第 17–18 页。两项实验使用不同硬件配置、负载及基线。
#brief.slide([技术成果（六）：面向国产硬件的极致推理性能优化])[
  #reserve-summary(
    [KV 缓存不足时，恢复请求需要重算。长上下文逐词解码需要反复运行目标模型。],
    [BidKV 按释放空间和中断代价选择请求。DiffSpec 筛选相关 KV，在易拒绝处增加分支。],
    [BidKV 四卡输出吞吐比原生抢占提高 #result-number[13.83%]。DiffSpec 单卡解码吞吐达到直接解码的 #result-number[4.26 倍]。])
  #v(4pt)
  #grid(columns: (1fr, 1fr), column-gutter: 12pt,
    image("插图/BidKV-四卡输出吞吐.svg", width: 100%, alt: "BidKV 按可释放缓存与中断代价排序，经引擎抢占选中请求并重新入队。BidKV 两轮四卡输出吞吐分别由 35.37 提至 41.42、由 35.97 提至 39.80 词元/秒。"),
    image("插图/DiffSpec-单卡解码吞吐.svg", width: 100%, alt: "相关 KV 块参与构造草稿，验证器反馈的拒绝深度决定分支位置。DiffSpec 在单张昇腾 910B2 上的解码吞吐为 52.08 词元/秒，直接解码为 12.22 词元/秒。"))
]

#nav.chapter(3)

// 执行报告（第 4 版）“开源社区建设”及项目总体进展。
#brief.slide([开源社区建设])[
  #opening[研究团队可从 DeepLink Next 社区获取预训练、后训练、仿真环境与推理工具。]
  #v(9pt)
  #brief.columns((1fr, 1fr), gap: 12pt,
    [#reserve-figure([社区入口], "DeepLinkNext社区首页.jpeg", 112pt, "DeepLink Next 社区首页。")
     #align(center)[#link("https://deeplinknext.github.io")[社区主页]　·　#link("https://github.com/DeepLinkNext")[代码仓库]]],
    [#reserve-figure([从模型训练到部署评测], "开源项目与集成平台.png", 112pt, "DLTrain、DLRL、DLEnv、DLEngine 与集成平台的组件关系。")
     #text(size: 10.5pt)[DLTrain 和 DLRL 支撑模型训练，DLEnv 提供仿真环境，DLEngine 提供推理部署和评测工具。]])
]


// scientist-lightweight-vllm ab105ee：ESMFold 接入验收和 1CRN / 1UBQ 公开参考坐标。三款表征模型的同机对照由课题四里程碑汇报第 22 页核对。
#brief.slide([科学领域应用｜生命科学计算])[
  #image("插图/生信推理应用.svg", width: 100%, alt: "DLEngine 搭配 Bio 插件。ESMFold 验收和两组公开参考结构；三款生物序列表征模型在单张昇腾 910B2 上与作者 PyTorch 实现的单请求耗时对照。")
]

// 科学领域应用。采用协作者修订页，保留原表格、实证截图及图注。
#nav.shell(image("佐证/智能体仿真环境与科学应用-三页修订.pdf", page: 3, width: 100%))

// 执行报告（第 4 版）“与小米合作、字节跳动开展合作”，报告图及课题一生产检测曲线。
#brief.slide([企业落地与应用])[
  #opening[长序列优化用于小米模型预训练，静默错误检测用于字节跳动生产训练。]
  #v(6pt)
  #brief.columns((1fr, 1fr), gap: 13pt,
    [#reserve-figure([小米 · MiMo-V2-Flash 长序列训练], "小米MiMo技术报告与署名.png", 125pt, "小米模型技术报告与署名页，截自项目执行报告原图。")
     #text(size: 11pt)[项目成员参与长序列训练优化，使 MiMo-V2-Flash 的预训练能够使用更长的语料序列，并在模型技术报告中署名。]],
    [#reserve-figure([字节跳动 · 生产训练静默错误检测], "静默数据损坏生产检测曲线.png", 125pt, "生产训练中累积检出的静默错误事件。")
     #text(size: 11pt)[生产运行中检出 #result-number[18 次]静默错误，定位 #result-number[13 张]故障 GPU，平均检测开销为 #result-number[0.86%]。]])
]

// 执行报告（第 4 版）“人才培养”，复旦超算队材料与课题一第 22 页。
#brief.slide([人才培养与队伍建设])[
  #opening[学生在真实集群上开展高性能计算与 AI 系统实践，并在国际赛场检验成果。]
  #v(5pt)
  #brief.columns((1fr, 1fr), gap: 12pt,
    [#reserve-figure([复旦大学超算队 · ASC26], "ASC26现场合影.png", 101pt, "复旦大学超算队 ASC26 总决赛现场合影。")
     #text(size: 10.4pt)[OpenMOSS 实验室支持 #result-number[28 名]学生参与实践（4 名研究生、24 名本科生）。团队获总决赛一等奖、应用创新奖和最佳人气奖。]],
    [#reserve-figure([清华大学超算队 · ASC26、ISC26], "清华超算队竞赛现场.png", 101pt, "执行报告所附清华大学学生超算竞赛现场照片。")
     #text(size: 10.4pt)[学生团队在 ASC26 和 ISC26 国际超算竞赛中均获#result-number[亚军]。]])
  #v(3pt)
  #text(size: 10pt)[青年科研骨干培养方面，项目骨干获 2026 华为昇腾杰出青年科学家奖。]
]

#nav.chapter(4)

// 《项目里程碑执行报告_整合版 (3)》第三章，第1节人员投入表。
#brief.slide([项目人员投入])[
  #opening[参与人数合计 261 人，累计投入 1,705 人月，其中高级职称 17 人，中级职称 10 人，其余 234 人。]
  #v(7pt)
  #tbl((0.94fr, 1.05fr, 1.16fr, 0.84fr, 0.84fr, 0.84fr), size: 10.7pt,
    ([研究方向], [参与人数], [投入（人月）], [高级], [中级], [其他]),
    ([训练], [45], [360], [1], [4], [40]),
    ([后训练], [53], [329], [2], [2], [49]),
    ([环境], [51], [340], [2], [1], [48]),
    ([推理], [96], [580], [12], [1], [83]),
    ([平台], [16], [96], [0], [2], [14]),
    ([合计], [261], [#result-number[1,705]], [17], [10], [234]))
]

// 预算与自筹构成按用户提供的五课题预算表，到款与转拨取执行报告第 4 版。
#brief.slide([项目预算与到位情况])[
  #opening[五个课题总预算 #result-number[52,880 万元]，其中中央财政 9,880 万元，其他来源 43,000 万元。]
  #v(5pt)
  #align(right, text(size: 9.4pt)[单位：万元])
  #v(2pt)
  #let row-h = 18pt
  #grid(columns: (33pt, 1fr), column-gutter: 3pt, align: top,
    grid(columns: (1fr,), rows: row-h, align: center + horizon,
      ..([课题], [一], [二], [三], [四], [五]).map(it => text(size: 10pt, weight: "medium", it))),
    block(width: 100%, radius: 4pt, clip: true,
      table(columns: (1fr,) * 6, rows: row-h, align: center + horizon,
        inset: 2pt, stroke: 0.4pt + white,
        fill: (x,y) => if y == 0 { colors.navy } else if calc.odd(y) { colors.pale } else { white },
        table.header(..([中央财政预算], [中央财政到位], [其他来源预算], [其他来源到位], [总预算], [总到位]).map(it => text(size: 10pt, weight: "bold", fill: white, it))),
        [1,896], [1,477.65], [16,000], [—], [17,896], [—],
        [1,724], [1,343.60], [5,000], [—], [6,724], [—],
        [2,020], [—], [6,000], [—], [8,020], [—],
        [2,120], [—], [8,000], [—], [10,120], [—],
        [2,120], [—], [8,000], [—], [10,120], [—])))
]

// 同报告第三章第2节项目预算和支出汇总表。表列执行率取整合版口径。
#brief.slide([项目预算执行情况])[
  #opening[项目总预算 52,880 万元，其中中央财政 9,880 万元，其他来源 43,000 万元。]
  #v(8pt)
  #tbl((1.25fr, 1fr, 1.04fr), size: 12pt, row-height: (23pt, 29pt, 29pt, 29pt),
    ([资金来源], [预算（万元）], [累计支出（万元）]),
    ([中央财政], [9,880.00], [1,809.82]),
    ([其他来源], [43,000.00], [9,034.93]),
    ([合计], [52,880.00], [#result-number[10,844.75]]))
  #v(8pt)
]

#nav.chapter(5)

// 正文沿用原稿，主标题和页码使用总稿模板。
#for (n, title) in (
  (1, [实施方案评审定方向，季度推进会抓协同、促落地]),
  (2, [双周闭环与三线保障，推动里程碑成果落地验收]),
) {
  brief.slide(title)[
    #align(center, image("佐证/项目管理举措V1-正文.pdf", page: n, width: 100%))
  ]
}

#nav.closing()
