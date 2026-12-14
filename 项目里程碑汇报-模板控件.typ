// 在本目录执行 typst compile 项目里程碑汇报-模板控件.typ
// 主题取自 deeplink-technical-brief-theme/examples/themed.typ 的里程碑示例。
// 随稿附上所用的主题源文件，以便在本项目目录中独立编译。
#import "theme/lib.typ" as brief
#import "theme/课题一/导航页.typ" as nav
#import "插图/项目研究方案与课题设置.typ" as scheme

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
#brief.slide([项目背景｜国产芯片与基础软件需要协同攻关])[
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
    caption([涡旋向内盘旋并沿轴向拉伸]), caption([三种格距下的费米子相位修正]), caption([#result-number[书生 S2] 的多轮推演与问题分解]))
  #v(3pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 5pt,
    [OpenAI 内部模型证明，在特定光滑外力作用下，三维不可压缩流体可从静止演化到局部速度无界。],
    [物理学家 Nathaniel Craig 与 GPT-6 Astra 合作，为有限格距上的手征费米子构造了规范不变的测度。连续时空极限仍待研究。],
    [上海 AI 实验室的#result-number[书生 Intern-S2] 分解命题，大湾区大学许地生教授与张洁松筛选思路并反馈，解决了悬而未决 #result-number[30 余年] 的数学难题。])
  #v(1pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 5pt,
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



// 实施方案第 14 页，按项目汇报要求重绘。示范应用方向与国产算力按汇报口径简示。

#brief.slide([课题拆解])[
  #opening[四个研发课题提供预训练、后训练、仿真环境和推理能力，由课题五集成。]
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

// 预训练和统一训推平台共用结论栏、四列指标表和三栏测试记录。
#let progress-page(data, heights, widths: (134,143,248,355), tag: "platform") = nav.shell({
  if tag == "pretrain" { [#metadata(data) <pretrain-progress>] } else { [#metadata(data) <platform-progress>] }
  let u = nav.u
  let navy = rgb("#172071")
  let ink = rgb("#263443")
  let tint = rgb("#F0F3F8")
  let rule = rgb("#D4DCE7")
  let rich(s) = s.split("|").enumerate().map(((i, part)) =>
    if calc.odd(i) { text(fill: rgb("#BC2027"), weight:"bold", part) } else { part }).join()
  let label(x,y,w,h,size,body,centered:false,bg:none,fg:navy,bold:true) = nav.put(x,y,
    block(width:w*u, height:h*u, fill:bg, align((if centered {center} else {left})+horizon,
      text(size:size*u, fill:fg, weight:if bold {"bold"} else {"regular"},body))))
  label(40,17,880,40,28,data.title)
  nav.panel(40,62,880,1.4,rgb("#063893"))
  nav.panel(40,68,880,26,tint)
  nav.panel(40,68,5,26,navy)
  label(53,68,856,26,15,rich(data.summary))
  nav.put(40,98,{
    set par(leading:5*u,justify:false)
    table(columns:widths.map(w => w*u), rows:heights.map(h => h*u),
      inset:(x:6*u,y:2*u), stroke:0.7*u+rule,
      align:(col,row)=>(if col==0 or row==0 {center} else {left})+horizon,
      fill:(col,row)=>if row==0 {navy} else if col==0 {tint} else {white},
      ..data.rows.enumerate().map(((r,row))=>row.enumerate().map(((c,value))=>{
        if value!="" {
          table.cell(rowspan:if (r,c)==(1,0) {data.rows.len() - 1} else {1},
            text(size:(if r==0 or c < 2 {12.5} else {12})*u,
              fill:if r==0 {white} else if c < 2 {navy} else {ink},
              weight:if r==0 or c < 2 {"bold"} else {"regular"},value.split("\n").map(rich).join(linebreak())))
        }
      })).flatten().filter(it=>it!=none))
  })
  nav.put(40,274,rect(width:880*u,height:231*u,radius:3*u,fill:rgb("#F7F9FC"),stroke:0.8*u+rgb("#B7C6E3")))
  label(40,274,880,23,11.5,data.evidence-title,centered:true,bg:rgb("#E8EDF6"))
  for (i,(heading,figures,caption)) in data.tests.enumerate() {
    let x = 47+291*i
    label(x,302,284,21,11.5,heading,centered:true,bg:navy,fg:white)
    if type(figures) == str {
      nav.panel(x,323,284,176,white)
      nav.put(x+16,323,block(width:252*u,height:176*u,align(left+horizon,{
        set text(size:14*u,fill:ink)
        set par(leading:7*u)
        figures.split("\n").map(rich).join(v(12*u))
      })))
    } else {
      for (file,description,y,h) in figures {
        nav.put(x+3,y,image("佐证/"+file,width:278*u,height:h*u,fit:"contain",alt:description))
      }
      label(x,476,284,23,11,rich(caption),centered:true,bg:tint,fg:ink,bold:false)
    }
  }
  nav.put(831,514,block(width:89*u,align(right,text(size:11.5*u,fill:rgb("#586A87"),
    context [#counter(page).display() / #counter(page).final().first()]))))
})

// 项目任务书正文第 6–10 页，课题一第 8、12–15 页。保留原页的两张测试记录。
#let pretrain-progress = (
  title: "项目进展｜大模型预训练",
  summary: "128 卡千亿参数实验中，超稀疏 MoE 模型训练吞吐提升 |26.10%|。",
  rows: (
    ("成果", "指标", "里程碑要求", "完成情况"),
    ("面向国产算力的\n大模型预训练系统", "1.1 模型支持能力",
      "在国产算力上支持 |1 款千亿参数|大语言模型预训练。",
      "曙光 8000 已支持|千亿参数| Intern S2 系列预训练。"),
    ("", "1.2 集群规模与算力效率",
      "完成 MoE 模型关键技术验证。",
      "万亿参数 MoE 在 |12,288| 张国产卡上\n持续超过 |2 EFLOPS|，模型算力利用率（MFU）为 |35%|。"),
    ("", "1.3 稳定性与可靠性",
      "完成快速检查点关键技术研究。",
      "128 卡千亿参数试验中，检查点写出时间缩短 |30.89%|。"),
  ),
  evidence-title: "第三方测试结果",
  tests: (
    ("测试概况", "128 张海光卡上，Intern S2-173B 连续训练 |500 步|无跳步。\n188B 模型检查点写入耗时缩短 |30.89%|。", ""),
    ("Intern S2-173B 训练损失曲线", (("测试记录-预训练损失.png", "Intern S2-173B 连续训练 500 步的损失曲线", 327, 145),), "连续训练 |500 步|无跳步"),
    ("188B 模型检查点写入", (("测试记录-检查点写入.png", "检查点平均写入耗时由 32.434 秒降至 22.416 秒", 327, 145),), "检查点写入耗时 |32.434 秒 → 22.416 秒|"),
  ),
)
#progress-page(pretrain-progress, (25,45,53,45), widths: (134,158,233,355), tag: "pretrain")

// 四列表头居中。保留各课题测试原表和截图的列宽。
#let progress-head(borders) = {
  for (i, name) in ("成果", "指标", "里程碑要求", "完成情况").enumerate() {
    let x = borders.at(i)
    let w = borders.at(i+1) - x
    nav.panel(x, 97.1, w, 23.4, rgb("#172071"))
    if i != 0 {nav.panel(x,97.1,0.55,23.4,rgb("#455089"))}
    nav.put(x,97.1,block(width:w*nav.u,height:23.4*nav.u,align(center+horizon,text(size:12.4*nav.u,weight:"bold",fill:white,name))))
  }
}

// 指标 2.1–2.4 采用课题三的版式。表格和文字在 PowerPoint 第 10、11 页可编辑。
// 佐证取自 STS426342 课题二 12 月 14 日截图补充稿，成本与 MFU 按三次运行统计。
#for n in (1, 2) {
  nav.shell({
    nav.put(0, 0, image("佐证/强化学习后训练-指标验证.pdf", page: n, width: 100%))
    progress-head((40.2,165.4,301.4,555.5,920.1))
    nav.panel(882, 509, 42, 19, white)
    nav.label(868, 508, 51, 20, 11.5, context [#counter(page).display() / #counter(page).final().first()], align-to: right, fill: rgb("#586A87"), bold: false)
  })
}

// 课题三、四的原始 PDF 带有固定页码。保留原稿，用当前页和总页数更新页脚。
#let collaborator-page(index, file: "佐证/智能体仿真环境与科学应用-三页修订.pdf") = nav.shell({
  nav.put(0, 0, image(file, page: index, width: 960*nav.u))
  if index == 1 {progress-head((40.2,174,316.5,564.7,920.1))}
  nav.panel(868, 508, 55, 20, white)
  nav.label(868, 508, 51, 20, 11.5, context [#counter(page).display() / #counter(page).final().first()], align-to: right, fill: rgb("#586A87"), bold: false)
})

// 项目进展｜智能体仿真环境。采用协作者修订页，保留原表格、实证截图及图注。
#collaborator-page(1)

// 底图取自课题四原稿，摘要、4.1 完成情况及页码在此排版。
#nav.shell({
  nav.put(0, 0, image("插图/课题四-指标表与验收记录.pdf", width: 960*nav.u))
  progress-head((40.2,174,316.5,564.7,920.1))
  nav.panel(41,282.2,878,19.7,rgb("#E8EDF6"))
  nav.put(41,282,block(width:878*nav.u,height:20*nav.u,align(center+horizon,text(size:11.5*nav.u,weight:"bold",fill:rgb("#172071"))[第三方验收测试报告及日志截图　｜　B0 为 vLLM 0.18.0，B1 为 DLEngine])))
  nav.put(54,68,block(width:858*nav.u,height:26*nav.u,align(left+horizon,text(size:14*nav.u,weight:"bold",fill:rgb("#172071"))[按主责单位建议选用 Qwen3.5-35B-A3B，在两张昇腾 910B2 上测试，DLEngine #result-number[四项指标均达标]，同工况效率下界为 #result-number[96.47%]。])))
  nav.put(570,121,block(width:344*nav.u,height:36*nav.u,align(left+horizon,text(size:10.9*nav.u,fill:rgb("#263443"))[DLEngine 每卡有效算力下界为 18.657 TFLOP/s，同工况参考上界为 19.340 TFLOP/s。按测试大纲计算，效率下界为 #result-number[96.47%]。])))
  nav.label(868, 508, 51, 20, 11.5, context [#counter(page).display() / #counter(page).final().first()], align-to: right, fill: rgb("#586A87"), bold: false)
})

// 课题五第 5、18 页。两组截图分别摘自第三方验收测试表 4.1.2.5.1-1、4.1.2.5.1-2。
// 指标 5.2 以使用单位的应用证明为依据。
#let platform-progress = (
  title: "项目进展｜统一训推平台",
  summary: "统一训推平台的 |3 个核心模块|均通过 Alpha 内测并在内部开源，已出具 |1 份应用证明|。",
  rows: (
    ("成果", "指标", "里程碑要求", "完成情况"),
    ("面向国产芯片环境的统一训推平台设计", "5.1 开源与生态建设",
      "核心模块完成 Alpha 内测并在内部开源。",
      "通信、存储、调试 |3 个模块|均通过安装和功能测试。\n|3 个仓库|的源码、版本标签和许可证均通过核验。"),
    ("", "5.2 行业落地示范", "启动 |1 个|典型场景的试点验证。", "已出具 |1 份|应用证明。"),
  ),
  evidence-title: "指标 5.1｜第三方测试结果（上为 Alpha 内测，下为内部开源核验）",
  modules: (
    ("Pulsing", "通信", "双向请求与响应测试|通过|"),
    ("Persisting", "存储", "训练轨迹与工具调用查询测试|通过|"),
    ("probing", "调试", "外部表操作与启动自检|通过|"),
  ),
)
#progress-page(platform-progress + (
  tests: platform-progress.modules.map(((name,role,caption)) => (
    role+"模块｜"+name,
    (("平台内测-"+name+".png",name+"内测测试记录",327,77),
     ("平台开源-"+name+".png",name+"开源测试记录",407,65)),
    caption,
  )),
), (25,81,62))

#nav.chapter(2)

// 模型特点与应用见上海人工智能实验室：https://www.shlab.org.cn/news/5444309
// 科研问答据课题四第 13 页；DeepSWE 轨迹吞吐据课题五第 16 页图 5(a)。
#brief.slide([集成成果（一）：书生 A1.5 智能体模型推理])[
  #set par(spacing: 4pt)
  #text(size: 11.65pt, weight: "bold", fill: colors.navy)[书生 A1.5 能把科研问题拆成子任务，让多个智能体并行查阅文献、核验答案。]
  #v(6pt)
  #block(width: 100%, fill: rgb("#EDF3F9"), inset: 0pt)[
    #set text(size: 8.65pt, fill: rgb("#374553"))
    #let heading(t) = text(size: 8.95pt, weight: "bold", fill: colors.navy, t)
    #let divider = 0.6pt + rgb("#C4D3E3")
    #grid(
      columns: (31.1%, 22.8%, 19%, 27.1%),
      rows: (18pt, 14.6pt, 18pt),
      align: (x, y) => (if x == 3 {center} else {left}) + horizon,
      inset: (x, y) => (left: if x == 3 {0pt} else if x == 2 {3.5pt} else {9pt}, top: if y == 0 {2pt} else {0pt}, bottom: if y == 2 {3pt} else {0pt}),
      grid.vline(x: 1, stroke: divider), grid.vline(x: 3, stroke: divider),
      heading[测试环境], heading[开源基线], heading[发布日期], heading[对比测试距基线发布],
      [同一台双卡昇腾 910B2 服务器], [vLLM 0.30.0], link("https://github.com/vllm-project/vllm/releases/tag/v0.30.0")[2026 年 9 月 22 日],
      grid.cell(rowspan: 2, inset: (bottom: 4pt))[#text(weight: "bold", size: 13pt, fill: rgb("#BE2226"))[均不足 3 个月]],
      [BF16 精度，双卡张量并行], [vLLM-Ascend 0.30.0], link("https://github.com/vllm-project/vllm-ascend/releases/tag/v0.30.0")[2026 年 10 月 29 日],
    )
  ]
  #v(6pt)
  #grid(columns: (1.09fr, 1fr), column-gutter: 16pt,
    [
      #text(size: 10.45pt, weight: "bold", fill: colors.navy)[科研问答｜4 路并发吞吐提升 #result-number[24.92%–27.08%]]
      #v(6pt)
      #set par(leading: 3.8pt)
      #set text(size: 11pt)
      #table(
        columns: (0.91fr, 1.15fr, 1fr, 1fr),
        rows: (37pt, 41.5pt, 41.5pt),
        align: center + horizon, inset: 0.5pt,
        fill: (x,y) => if y == 0 { colors.navy } else if x == 3 { rgb("#EFF4F9") } else { white },
        stroke: (x,y) => 0.5pt + rgb("#CAD7E5"),
        ..([输出长度\ （词元）], [vLLM 0.30.0\ （词元/秒）], [DLEngine\ （词元/秒）], [吞吐提升\ （相对 vLLM）]).map(h => text(size:8.85pt,weight:"bold",fill:white,h)),
        [8,192], [124.58], [158.28], [#result-number[+27.08%]],
        [16,384], [117.54], [146.84], [#result-number[+24.92%]],
      )
      #v(6pt)
      #text(size: 7.95pt)[共 38 道题。8,192 词元取两轮增幅的平均值，16,384 词元取首轮增幅。]
    ],
    [
      #text(size: 10.45pt, weight: "bold", fill: colors.navy)[DeepSWE 回放｜8 路并发吞吐提升 #result-number[100.3%]]
      #v(6pt)
      #evidence("DeepSWE-双引擎对照.png", 142pt, "vLLM 0.30.0 与 DLEngine 在 1、2、4、8 路并发下的输出吞吐，取两轮配对均值。")
    ])
]

// 课题二汇报第 22、25、26 页及 Sage S2.1 Flash 技术报告图 1、附录 A。
// PowerPoint 中的头像、署名节选、评测图及框架贡献表可分别编辑。
#nav.shell({
  nav.put(0, 0, image("佐证/书生S2.1-研发与端砚集成.pdf", width: 100%))
  nav.panel(895, 510, 50, 22, white)
  nav.label(893, 510, 48, 16, 11.5, context [#counter(page).display() / #counter(page).final().first()], align-to: right, fill: rgb("#586A87"), bold: false)
})

// 沿用技术成果原稿的三个标签，结论与下方两栏左边缘对齐。
#let badge(y, label) = place(top+left,dy:(y - 132 - 13.8)*0.75*nav.u,
  rect(width:51*nav.u,height:20.7*nav.u,radius:5.8*nav.u,fill:rgb("#EFEFF6"),
    stroke:0.65*nav.u+rgb("#6C70A8"),inset:0pt,
    align(horizon+center,text(size:16.4*nav.u,weight:"bold",fill:rgb("#172071"),label))))
#let intro(x,y,w,body) = place(top+left,dx:x*0.75*nav.u,dy:(y - 132 - 16)*0.75*nav.u,
  block(width:w*0.75*nav.u,height:24*nav.u,align(left+horizon,
    text(size:17.3*nav.u,fill:rgb("#414752"),body))))

// 课题一《课题1-训练部分》第 1 页。八万卡为最大训练规模，性能对比采用 12,288 卡。
#brief.slide([
  技术成果（一）：国产万卡工程实践 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[MoE 训练性能优化]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [MoE 模型各专家的负载随批次变化。固定分配显存，负载轻时会浪费，负载高时又可能溢出。])
  #intro(84, 170.3, 1088, [BaGuaLu-2 按每批训练的实际需求分配激活值显存。相关代码已合入 DeepLink Next。])
  #intro(84, 207.6, 511, [12,288 卡训练的 MFU 从 29.8% 升至 #result-number[34.2%]])
  #intro(600, 207.6, 570, [持续算力达 #result-number[2.012 EFLOPS]])
  #v(41.72pt)
  #v(8pt)
  #set par(leading: 3pt, spacing: 4pt)
  #set block(spacing: 4pt)
  #set text(fill: rgb("#173D5A"), weight: "bold")
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12.5pt,
    row-gutter: 4pt,

    [超稀疏 MoE 模型的多卡训练性能
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
    ],
    [曙光 8000 支撑万亿参数 MoE 训练
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
    ],

    [
      #text(size: 7.4pt)[128 至 12,288 卡的训练总算力对比（BGL 为本项目）]
      #v(2pt)
      #evidence("MoE多卡训练性能对比.png", 132pt, "128 至 12,288 卡下三种训练方案的总算力对比")
    ],
    [
      #text(size: 7.4pt)[12,288 卡训练万亿参数模型，持续算力达 #result-number[2.012 EFLOPS]]
      #v(2pt)
      #evidence("曙光8000集群.jpg", 132pt, "曙光 8000 集群")
    ],
    [#text(size: 7.05pt)[平均训练吞吐量比 Megatron-Kuai（ATC'24）#result-number[高 14%]，#linebreak()比 AdaPipe（ASPLOS'24）#result-number[高 13%]。]],
    [#text(size: 7.4pt)[项目完成#result-number[三次独立万卡实验]，最大训练规模达#result-number[八万卡]。]],
  )
  #v(3pt)
  #text(size: 6.1pt, weight: "regular", fill: rgb("#465D73"))[12,288 卡的模型算力利用率（MFU）以 Megatron 曙光适配版为基线。成果发表于 SC 2026，获 2026 中国算力大会最佳论文奖。]
]

// ATTNChecker 的开销来自该论文的四模型实验，未与本项目做同条件对测。
// 左图取自课题一，右图取自课题五第 9 页。两项工具验证与万卡训练实验独立。
#brief.slide([
  技术成果（一）：国产万卡工程实践 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[训练可靠性保障]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [万卡训练中，单卡算错可能没有告警，单个慢节点又会拖慢整个集群。])
  #intro(84, 170.3, 1088, [比对前向计算与重计算的校验值，检测静默错误。对照各进程的运行记录，定位最先变慢的进程。])
  #intro(84, 207.6, 511, [静默错误检测的平均开销约为 #result-number[2%]])
  #intro(600, 207.6, 570, [14 例训练减速案例中定位 #result-number[12 例]])
  #v(41.72pt)
  #v(8pt)
  #set par(leading: 3pt, spacing: 4pt)
  #set block(spacing: 4pt)
  #set text(size: 9pt, fill: rgb("#18263A"))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12.5pt,
    row-gutter: 4pt,

    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[静默数据损坏检测｜复用训练自带校验点]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      逐位比对前向与重计算的校验值
    ],
    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[慢节点诊断｜区分慢进程与等待进程]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      比对各进程的运行记录，找出最先变慢的进程
    ],

    evidence("静默错误双路径校验.png", 89pt, "逐位比对前向与重计算的校验值"),
    evidence("LOOP在线分布式诊断架构.png", 89pt, "比对各进程的运行记录，找出最先变慢的进程"),

    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[#link("https://www.usenix.org/system/files/osdi26-lei.pdf#page=11")[静默错误检测开销]]
      #v(3pt)
      本项目（OSDI 2026）平均校验开销约 #result-number[2%]。#linebreak()ATTNChecker [1] 平均开销 7%，实验条件不同。
    ],
    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[同组 14 例减速案例的定位结果]
      #v(3pt)
      Greyhound（ATC 2025）[2] 定位 1 例（7.1%）。#linebreak()本项目定位 #result-number[12 例（85.7%）]，多定位 #result-number[11 例]。
    ],
  )
  #v(3pt)
  #set par(leading: 3.5pt)
  #set text(size: 6.1pt, fill: rgb("#465D73"))
  #pdf.attach("diagnosis-cases.png", read("佐证/慢进程诊断案例对照.png", encoding: none),
    mime-type: "image/png",
    description: "课题五第 9 页原图。按列统计 D3 和 D4 即可复核定位数，图顶为减速检出数。")
  #link("https://ppopp25.sigplan.org/details/PPoPP-2025-Main-Conference-1/21/ATTNChecker-Highly-Optimized-Fault-Tolerant-Attention-for-Large-Language-Model-Train")[[1] Yuhang Liang, et al. ATTNChecker: Highly-Optimized Fault Tolerant Attention for Large Language Model Training. PPoPP 2025.] \
  #link("https://www.usenix.org/conference/atc25/presentation/wu-tianyuan")[[2] Tianyuan Wu, et al. GREYHOUND: Hunting Fail-Slows in Hybrid-Parallel Training at Scale. USENIX ATC 2025.]
]

#let reserve-figure(title, file, height, description) = [
  #align(center, brief.key-term(text(size: 10.3pt, title)))
  #v(4pt)
  #evidence(file, height, description)
]

// 课题三动作级调度与课题五沙箱实验分别测量。内存受限时，理论密度比按 65.77 / 36.88 估算。
#brief.slide([
  技术成果（二）：大规模智能体仿真环境服务系统 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[仿真任务并发执行]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [数千个智能体并发执行时，等待模型回复会让算力闲置，沙箱仍持续占用内存。])
  #intro(84, 170.3, 1088, [按工具调用分配算力，调用结束即释放。等待模型回复时按需卸载内存页，收到回复后再恢复。])
  #intro(84, 207.6, 511, [相比 K8s，交互空泡率从 68% 降至 #result-number[31%]])
  #intro(600, 207.6, 570, [平均内存占用比 AgentENV 低 #result-number[43.9%]])
  #v(41.72pt)
  #v(8pt)
  #set par(leading: 3pt, spacing: 4pt)
  #set block(spacing: 4pt)
  #set text(size: 9pt, fill: rgb("#18263A"))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12.5pt,
    row-gutter: 4pt,

    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[集群调度｜仿真环境服务的细粒度资源调度]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      调用工具时分配算力，动作结束后立即归还
    ],
    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[内核运行时｜降低智能体执行的内存开销]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      等待模型回复时按需卸载内存页，回复到达后恢复
    ],

    // 上排为 ARL-Tangram / Paddle 的调度与资源管理示意，下排为轨迹耗时和轨迹放置数据。
    grid(
      columns: (1fr, 1fr),
      column-gutter: 7pt,
      row-gutter: 3pt,
      [
        #set text(size: 7.2pt)
        #text(size: 7.0pt)[ARL-Tangram · 动作级资源复用]
        #v(1pt)
        #evidence("动作级资源复用.png", 43pt, "ARL-Tangram 按动作分配算力的示意图")
      ],
      [
        #set text(size: 7.2pt)
        #text(size: 7.0pt)[Paddle · 轨迹级调度与资源管理]
        #v(1pt)
        #evidence("轨迹级资源管理.png", 43pt, "Paddle 的轨迹级调度与资源管理示意图")
      ],
      [
        #set text(size: 7.2pt)
        #text(size: 6.5pt)[ARL-Tangram · 轨迹耗时分解（归一化）]
        #v(1pt)
        #evidence("轨迹耗时分解.png", 39pt, "AI Coding 等四类任务的轨迹耗时分解")
      ],
      [
        #set text(size: 7.2pt)
        #text(size: 7.0pt)[Paddle · Qwen3-14B 轨迹放置]
        #v(1pt)
        #evidence("轨迹放置吞吐.png", 39pt, "Qwen3-14B 的轨迹放置吞吐")
      ],
    ),
    evidence("pVisor微虚拟机架构.png", 110pt, "等待模型回复时按需卸载内存页，回复到达后恢复"),

    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[交互空泡率从 68% 降至 #result-number[31%]，资源最多节省 #result-number[79%]]
      #v(3pt)
      #text(size: 8.2pt)[相比 K8s，DeepSearch 单步训练速度最高为其 #result-number[1.5 倍]。]
    ],
    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[同等内存下，理论并发密度为原来的 #result-number[1.78 倍]]
      #v(3pt)
      #text(size: 8.2pt)[对比 AgentENV v0.2.0（2026 年 9 月 3 日发布）。]
    ],
  )
  #v(3pt)
  #text(size: 6.1pt, weight: "regular", fill: rgb("#465D73"))[同等并发下，平均内存占用从 65.77 GiB 降至 36.88 GiB。理论并发密度按相同内存容量估算。]
]

// 课题二第 16–17 页。左图为固定参数扫描，右图为注意力转换。训练和单卡推理分别测量。
#brief.slide([
  技术成果（三）：国产芯片的推理采样加速 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[后训练采样加速]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [项目的强化学习实验中，采样占训练用时的 70% 以上，生成长序列还需反复读取大量键值缓存。])
  #intro(84, 170.3, 1088, [按并发量调整投机解码参数，通过逐层蒸馏将 Qwen3-32B 的注意力结构从 GQA 转换为 MLA。])
  #intro(84, 207.6, 511, [昇腾 910C 训练 MFU 从约 21% 升至 #result-number[25%]])
  #intro(600, 207.6, 570, [H200 与 910B 单卡吞吐比由 5.45∶1 降至 #result-number[3.16∶1]])
  #v(41.72pt)
  #v(8pt)
  #set par(leading: 3pt, spacing: 4pt)
  #set block(spacing: 4pt)
  #set text(size: 9pt, fill: rgb("#18263A"))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12.5pt,
    row-gutter: 4pt,

    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[按并发量调整投机解码参数]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      小模型先生成候选词元，大模型一次验证多个词元
    ],
    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[压缩长序列的键值缓存]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      通过逐层蒸馏，将注意力结构从 GQA 转换为 MLA
    ],

    evidence("Rollout推测解码参数实验.png", 109pt, "小模型先生成候选词元，大模型一次验证多个词元"),
    evidence("后训练注意力结构转换.png", 109pt, "通过逐层蒸馏，将注意力结构从 GQA 转换为 MLA"),

    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[32 路并发时，参数选择决定采样能否加速]
      #v(3pt)
      与常规解码相比，最右列慢 24.5%，最左列#result-number[快 11.4%]。
    ],
    [
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[16K 输入与 16K 输出下的吞吐加速比]
      #v(3pt)
      相对 GQA，910B 达 #result-number[4.03 倍]，H200 达 2.67 倍。
    ],

    [#text(size: 6.2pt, fill: rgb("#465D73"))[课题二第 16 页。最右列与最左列的采样加速比分别为 0.755 和 1.114。]],
    [#text(size: 6.2pt, fill: rgb("#465D73"))[Qwen2.5-7B，BF16，128 路并发。910B 使用占位权重和合成输入。]],
  )
  #v(5pt)
  #set text(size: 6.2pt, fill: rgb("#465D73"))
  #text(weight: "bold")[实验口径] #h(4pt) 课题二第 17 页为 910C 训练实验。H200 与 910B 单卡吞吐比按 8K 输入、8K 输出测得。MLAfication（AAAI 2027）表 10、11 按同卡 GQA 归一化。
]

// 课题四。左图据 SC 2026 图 3 及 VI-E，右表据《中兴通讯技术》表 3。
#brief.slide([
  技术成果（三）：国产芯片的推理采样加速 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[BidKV 高并发推理调度]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [KV 缓存满时，如何用尽量少的重算换取足够的缓存空间？])
  #intro(84, 170.3, 1088, [BidKV 按可释放的缓存量与暂停代价的比值排序，优先暂停比值最高的请求。])
  #intro(84, 207.6, 1088, [接入 BidKV 后，vLLM 和 SGLang 在 GPU 上的 P95 首词时延较各自原生策略分别缩短 #result-number[90.7%] 和 #result-number[94.6%]。])
  #v(41.72pt)
  #v(8pt)
  #set par(leading: 3pt, spacing: 4pt)
  #set block(spacing: 4pt)
  #set text(size: 9pt, fill: rgb("#18263A"))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 12.5pt,
    row-gutter: 4pt,

    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[#link("https://sc26.conference-program.com/presentation/?id=pap1108&sess=sess210")[vLLM 的缓存回收效率]]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      单卡 RTX A6000，平均每秒 3.8 个请求
    ],
    [
      #text(size: 10.8pt, weight: "bold", fill: rgb("#173D5A"))[#link("https://www.zte.com.cn/china/about/magazine/zte-communications/2026/cn202604/specialtopic/cn202604002.html")[昇腾双卡的推理性能]]
      #line(length: 100%, stroke: 0.5pt + rgb("#9AAEBB"))
      #v(4pt)
      两张昇腾 910B2，平均每秒 3.8 个请求
    ],


    context {
      let u = nav.u * 0.75
      let label(x, y, w, h, s, msg, bold: false, color: "#173D5A") = place(top+left,dx:x*u,dy:y*u,block(width:w*u,height:h*u,
        align(horizon+center,text(size:s*u,weight:if bold {"bold"} else {"regular"},fill:rgb(color),msg))))
      block(width:100%,height:129pt)[
        #for (x,w,txt) in ((0,199,"回收次数 ↓"),(200,158,"调度策略"),(359,212,"每次释放量（词元）↑")) {
          place(top+left,dx:x*u,dy:5*u,rect(width:w*u,height:39*u,fill:rgb("#E9F1F8"),stroke:none))
          label(x,5,w,39,17.6,txt,bold:true)
        }
        #let metrics = (("PE（默认）",247,794),("PE-SJF",336,1087),("Static-Random",329,269),("Largest-First",296,1100),("BidKV",181,1398))
        #for (i,row) in metrics.enumerate() {
          let y = 47 + i*46
          let color = if i==4 {"#00776F"} else {"#173D5A"}
          let bar = rgb(if i==4 {"#00776F"} else {"#85A7C1"})
          let w = 144*row.at(1)/336
          place(top+left,dx:(195 - w)*u,dy:(y+13)*u,rect(width:w*u,height:18*u,fill:bar,stroke:none))
          place(top+left,dx:365*u,dy:(y+13)*u,rect(width:144*row.at(2)/1398*u,height:18*u,fill:bar,stroke:none))
          label(-3,y,50,43,19.5,str(row.at(1)),bold:i==4,color:color)
          label(200,y,158,43,18.4,row.at(0),bold:i==4,color:color)
          label(511,y,63,43,19.3,if row.at(2)>=1000 {"1,"+str(row.at(2)).slice(1)} else {str(row.at(2))},bold:i==4,color:color)
        }
      ]
    },
    context {
      let u = nav.u * 0.75
      let rows = (
        ([调度策略],[首词时延 P95 \ (毫秒)],[首词达标率 \ (≤300 毫秒)],[逐词时延 P95 \ (毫秒)],[吞吐量 \ (请求/秒)]),
        ("PE（默认）","10,945.3","46.80%","208.4","1.768"),
        ("PE-SJF","869.7","74.35%","199.4","1.848"),
        ("Static-Random","2,113.2","64.22%","196.1","1.800"),
        ("Largest-First","617.2","66.30%","198.5","1.796"),
        ("BidKV","631.8","72.00%","198.8","1.806"),
      )
      block(width:100%,height:129pt)[
        #set par(leading:1pt)
        #set text(size: 8pt,fill:rgb("#173D5A"))
        #place(top+left,dy:5*u,table(
          columns:(144fr,110fr,114fr,117fr,85fr),
          rows:(50*u,46*u,46*u,46*u,46*u,46*u),
          align:(x,y)=> if x==0 {left+horizon} else {center+horizon},
          fill:(x,y)=> if y==0 {rgb("#E9F1F8")} else if y==5 {rgb("#E5F4F0")} else {white},
          stroke:0.4pt+rgb("#C9D9E4"),inset:(x:1.5pt,y:0pt),
          ..rows.enumerate().map(it => {
            let (y, row) = it
            row.enumerate().map(cell=>{
              let (x, v) = cell
              let strong = y==0 or y==5 or (y==4 and x==1) or (y==2 and x in (2,4)) or (y==3 and x==3)
              text(size:if y==0 {6.8pt} else if x==0 {7.15pt} else {7.9pt},weight:if strong {"bold"} else {"regular"},
                  fill:if y==5 {rgb("#00776F")} else {rgb("#173D5A")},v)
            })
          }).flatten()
        ))
      ]
    },
    [#v(3pt)
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[BidKV 回收次数最少，每次释放的缓存最多]],
    [#v(3pt)
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[仅 BidKV 的首词时延、达标率和吞吐量均居前二]],
  )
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



// 原图取自课题组的生命科学计算页。红框对应 AMix-2 表 1 和 Trion-1 表 4 中的 ProDVa 行。
#let protein-fig(name, width: 100%, height: auto) = image(
  "佐证/蛋白质模型评测/" + name + ".png", width: width, height: height, fit: "contain", alt: name)
#brief.slide([科学领域应用｜蛋白质生成模型与评测基准])[
  #set par(leading: 4pt, spacing: 0pt)
  #set block(spacing: 0pt)
  #text(size: 10.3pt, weight: "bold", fill: rgb("#181F6D"))[浦江国家实验室的 #result-number[AMix-2] 和 #result-number[Trion-1] 均以 ProDVa 为对照模型，并采用 PDFBench 的评测方法。]
  #v(9pt, weak: false)
  #set text(size: 9.3pt, fill: rgb("#29374A"))
  #let caption(t) = align(center, text(size: 8.6pt, weight: "bold", fill: rgb("#181F6D"), t))
  #let paper(name, data, offset, mark-height) = grid(
    rows: (auto, auto, auto), row-gutter: 1pt,
    protein-fig(name + "论文"),
    protein-fig(data + "表头"),
    block(width: 100%, height: if name == "AMix-2" { 40.4pt } else { 41.9pt })[
      #protein-fig(data + "数据")
      #place(top + center, dy: offset, rect(width: 99%, height: mark-height, stroke: 0.8pt + rgb("#E1181E")))
    ],
  )
  #grid(
    columns: (181pt, 1fr, 1fr), column-gutter: 12pt, align: horizon,
    grid(columns: (1fr,), row-gutter: 8pt,
      [#text(size: 10pt, weight: "bold", fill: rgb("#174995"))[#result-number[PDFBench]　评测基准（ICML 2026）]],
      [ProteinBench 覆盖多类任务，PDFBench 聚焦功能引导的蛋白质设计。],
      [团队用 16 项指标评测 8 个模型。AMix-2 借鉴其任务和指标，Trion-1 用其代码评估序列可折叠性。],
    ),
    [#protein-fig("关键词引导", height: 88pt)
     #v(3pt, weak: false)
     #caption[关键词引导]],
    [#protein-fig("功能描述引导", height: 88pt)
     #v(3pt, weak: false)
     #caption[功能描述引导]],
  )
  #v(6pt, weak: false)
  #line(length: 100%, stroke: 0.55pt + rgb("#B8C8DC"))
  #v(6pt, weak: false)
  #grid(
    columns: (181pt, 1fr, 1fr), column-gutter: 12pt, align: horizon,
    grid(columns: (1fr,), row-gutter: 8pt,
      [#text(size: 10pt, weight: "bold", fill: rgb("#174995"))[#result-number[ProDVa]　生成模型（NeurIPS 2025）]],
      [项目团队提出动态蛋白质词表，让模型根据功能描述生成候选蛋白质序列。],
      [同类模型包括 ProteinDT 和 Pinal。右图红框标出两项研究中 ProDVa 的序列重复率。],
    ),
    paper("AMix-2", "AMix-2表1", 18.4pt, 8.9pt),
    paper("Trion-1", "Trion-1表4", 26.6pt, 6.4pt),
  )
]

// 1CRN 和 1UBQ 为公开参考结构。材料实验保留协作者提供的界面和指标。
#brief.slide([科学领域应用｜生命科学与材料科学])[
  #set par(leading: 3pt, spacing: 0pt)
  #set block(spacing: 0pt)
  #set text(size: 8.5pt, fill: rgb("#29374A"))
  #let heading(body) = align(center, text(size: 11.5pt, weight: "bold", fill: rgb("#174995"), body))
  // 保留原稿左栏的同卡与跨平台两组实测，右栏沿用本地材料实验。
  #place(top + left, dx: -2 * nav.u, dy: -8 * nav.u)[
    #block(width: 430 * nav.u, height: 397 * nav.u, clip: true)[
      #place(top + left, dx: -39 * nav.u, dy: -129 * nav.u,
        image("佐证/生命科学与人才培养.pdf", page: 1, width: 960 * nav.u, height: 540 * nav.u))
    ]
  ]
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 8pt,
    [], heading[高能电池材料实验],
    [], [项目组与 #text(weight: "bold")[防化研究院] 合作，开展高通量闭环物性数据生成。],
    [],
    [
      #image("佐证/高能电池材料智能实验界面.png", width: 100%, alt: "高能电池材料智能实验界面")
      #v(9pt)
      #grid(columns: (1fr, 1fr), align: center, row-gutter: 5pt,
        [环境创建效率], [预热命中率],
        [#text(size: 13pt)[#result-number[≥1,000 实例/s]]],
        [#text(size: 13pt)[#result-number[>90%]]],
      )
    ],
  )
]

// // 执行报告（第 4 版）“与小米合作、字节跳动开展合作”，报告图及课题一生产检测曲线。
// #brief.slide([企业落地与应用])[
//   #opening[长序列优化用于小米模型预训练，静默错误检测用于字节跳动生产训练。]
//   #v(6pt)
//   #brief.columns((1fr, 1fr), gap: 13pt,
//     [#reserve-figure([小米 · MiMo-V2-Flash 长序列训练], "小米MiMo技术报告与署名.png", 125pt, "小米模型技术报告与署名页，截自项目执行报告原图。")
//      #text(size: 11pt)[项目成员参与长序列训练优化，使 MiMo-V2-Flash 的预训练能够使用更长的语料序列，并在模型技术报告中署名。]],
//     [#reserve-figure([字节跳动 · 生产训练静默错误检测], "静默数据损坏生产检测曲线.png", 125pt, "生产训练中累积检出的静默错误事件。")
//      #text(size: 11pt)[生产运行中检出 #result-number[18 次]静默错误，定位 #result-number[13 张]故障 GPU，平均检测开销为 #result-number[0.86%]。]])
// ]

// 执行报告（第 4 版）“人才培养”，复旦超算队材料与课题一第 22 页。
#nav.shell({
  nav.put(0, 0, image("佐证/生命科学与人才培养.pdf", page: 2, width: 100%))
  nav.panel(895, 510, 50, 22, white)
  nav.label(893, 510, 48, 16, 11.5, context [#counter(page).display() / #counter(page).final().first()], align-to: right, fill: rgb("#586A87"), bold: false)
})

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

// 课题一、三、四、五的到位金额按各课题提供的数据，课题二到位金额取执行报告第 4 版。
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
        [1,896], [1,477.65], [16,000], [3,484.31], [17,896], [4,961.96],
        [1,724], [1,343.60], [5,000], [1,928.42], [6,724], [3,272.02],
        [2,020], [1,574.29], [6,000], [1,323.09], [8,020], [2,897.38],
        [2,120], [1,652.23], [8,000], [3,047.80], [10,120], [4,700.03],
        [2,120], [872.88], [8,000], [532.62], [10,120], [1,405.50])))
]

// 项目累计支出沿用执行报告第 4 版第三章第 2 节。课题一国拨支出单独说明，不再加计。
#brief.slide([项目预算执行情况])[
  #opening[项目总预算 52,880 万元，其中中央财政 9,880 万元，其他来源 43,000 万元。]
  #v(8pt)
  #tbl((1.25fr, 1fr, 1.04fr), size: 12pt, row-height: (23pt, 29pt, 29pt, 29pt),
    ([资金来源], [预算（万元）], [累计支出（万元）]),
    ([中央财政], [9,880.00], [1,809.82]),
    ([其他来源], [43,000.00], [9,034.93]),
    ([合计], [52,880.00], [#result-number[10,844.75]]))
  #v(8pt)
  #text(size: 11pt)[课题一中央财政资金已到账 1,477.65 万元，累计支出 #result-number[426 万元]。]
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
