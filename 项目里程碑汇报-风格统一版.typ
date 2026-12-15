// 在本目录执行 typst compile 项目里程碑汇报-风格统一版.typ
// 主题取自 deeplink-technical-brief-theme/examples/themed.typ 的里程碑示例。
// 随稿附上所用的主题源文件，以便在本项目目录中独立编译。
#import "theme/lib.typ" as brief
#import "theme/课题一/导航页.typ" as nav
#import "插图/项目研究方案与课题设置.typ" as scheme

#let colors = brief.color-scheme("pvisor")
#let config = brief.preset(colors: "pvisor", style: "pvisor", control-shape: "rounded", takeaway-position: "inline")
#let config = config + (typography: config.typography + (body-fonts: ("Source Han Sans SC", "PingFang SC"),),)
#let info = brief.metadata(
  title: [面向国产硬件的软硬协同\ 训推关键技术与系统],
  subtitle: [2026 年度里程碑检查暨第四季度项目推进会],
  author: [项目组汇报初稿],
  date: [2026 年 12 月],
  institution: [新一代人工智能国家科技重大专项],
)
#show: brief.theme.with(config: config, metadata: info)
#set document(title: "面向国产硬件的软硬协同训推关键技术与系统 · 2026 年度里程碑汇报")
#let evidence(file, height, description) = align(center, image("佐证/" + file, width: 100%, height: height, fit: "contain", alt: description))
// 统一版所有尺寸按原 960 × 540 母版折算。修改此处不会影响其他版本。
#let u = nav.u
#let navy = rgb("#172873")
#let blue = rgb("#1A4580")
#let ink = rgb("#23354B")
#let muted = rgb("#455D76")
#let red = rgb("#BE232D")
#let light = rgb("#ECF2F9")
#let grid-rule = rgb("#C3D1E1")
#let lead-size = 16.6*u
#let section-size = 19*u
#let detail-size = 15.2*u
#let note-size = 11.3*u
#let result-number(value) = text(fill: red, weight: "bold", value)
#let opening(body) = text(size: 11.6pt, weight: "bold", fill: navy, body)
#let sub(body) = text(size: section-size, weight: "bold", fill: blue, body)
#let note(body) = text(size: note-size, fill: muted, body)
// 正文复用原稿的标题、分隔线和页码。只在正文范围内设置字体、行距和栏宽。
#let sheet(title, body, topic: none) = {
  let heading = if topic == none { title } else {
    [#title #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[#topic]]
  }
  brief.slide(heading)[
    #nav.put(-1, -12, block(width: 880*u, {
      set text(size: 9.5pt, fill: ink)
      set par(leading: 4.3pt, spacing: 5.5pt, justify: false)
      set block(spacing: 5.5pt)
      body
    }))
  ]
}

#let exhibit(title,file,height,description) = [
  #sub(title)
  #v(10pt)
  #evidence(file,height,description)
]
#let tbl(cols,size:10.4pt,row-height:26pt,..rows) = {
  let data=rows.pos()
  table(columns:cols,rows:row-height,align: center+horizon,
    stroke:0.4pt+grid-rule,inset:2pt,
    fill:(_,r)=>if r==0 {navy} else if r==data.len()-1 {rgb("#E3ECF7")} else if calc.odd(r) {rgb("#F4F7FB")} else {white},
    ..data.enumerate().map(((r,row))=>row.map(it=>text(size:size,weight:if r==0 or r==data.len()-1 {"bold"} else {"regular"},fill:if r==0 {white} else if r==data.len()-1 {navy} else {ink},it))).flatten())
}

#nav.cover()
#nav.agenda()
#nav.chapter(1)

// 左图取自用户所给参考页的《人民日报》头版剪报，按报纸原版核对报道日期和版次。
#sheet([项目背景｜国产芯片与基础软件需要协同攻关])[
  #grid(columns: (0.88fr, 1.25fr), gutter: 11pt, align: horizon,
    [
      #evidence("人民日报20250427头版报道节选.png", 179pt, "2025 年 4 月 27 日《人民日报》头版剪报，含报头、日期及关于中央政治局第二十次集体学习的报道。")
      #v(6pt)
      #align(center)[#text(size: 8.5pt)[《人民日报》2025 年 4 月 27 日，第 1 版（节选）]]
    ],
    brief.callout(accent: navy, fill: rgb("#EAF2F8"), [
      #text(size: 10.85pt, weight: "semibold", fill: navy)[“集中力量攻克高端芯片、基础软件等核心技术，构建自主可控、协同运行的人工智能基础软硬件系统。”]
      #v(6pt)
      #align(right)[#text(size: 8.6pt)[习近平，二十届中央政治局第二十次集体学习，2025 年 4 月 25 日]]
      #v(6pt)
      #line(length: 100%, stroke: 0.45pt + rgb("#A5BDD2"))
      #v(6pt)
      #text(size: 10.85pt, weight: "semibold", fill: navy)[“加快突破人工智能基础理论和核心技术，#linebreak()推进人工智能模型架构改进、算法优化，#linebreak()强化‘模芯云用’协同创新。”]
      #v(6pt)
      #align(right)[#text(size: 8.6pt)[“十五五”规划纲要第四篇，2026 年 3 月]]
    ]))
  #v(6pt)
  #brief.banner(text(size: 10pt)[本项目], text(size: 12pt)[面向国产芯片，贯通模型训练、仿真验证和推理应用。], accent: navy)
]

// 原图来源：上海人工智能实验室 https://www.shlab.org.cn/news/5444307 及 OpenAI 的两篇研究报道。
#sheet([OpenAI 与书生模型参与前沿数学证明和理论物理研究])[
  #opening[OpenAI 参与流体与粒子物理研究，许地生团队借助书生证明了三维 Ghys 猜想。]
  #v(13pt)
  #set text(size: 9.65pt)
  #let label(body) = sub(body)
  #let fig(file, description) = align(center, image("插图/" + file, width: 100%, height: 81pt, fit: "contain", alt: description))
  #let caption(body) = align(center, text(size: 8.6pt, body))
  #let date(body) = text(size: 8.6pt, weight: "semibold", fill: navy, body)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 7pt,
    label([数学｜三维流体的奇点形成]),
    label([物理｜标准模型的候选格点定义]),
    label([数学｜三维吉斯猜想获证]),
    fig("OpenAI-Navier-Stokes原图.png", "OpenAI 原图：涡旋向内盘旋并沿轴向拉伸。"),
    fig("OpenAI-标准模型格点原图.png", "OpenAI 原图：三种格距下的费米子相位变化及其修正。"),
    fig("书生S2-Ghys猜想人机协同推演原图.png", "上海人工智能实验室原图，展示多轮人机交互及各轮递归求解结构。"),
    caption([涡旋向内盘旋并沿轴向拉伸]), caption([三种格距下的费米子相位修正]), caption([#result-number[书生 S2] 的多轮推演与问题分解]))
  #v(8pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 7pt,
    [OpenAI 内部模型证明，在特定光滑外力作用下，三维不可压缩流体可从静止演化到局部速度无界。],
    [物理学家 Nathaniel Craig 与 GPT-6 Astra 合作，为有限格距上的手征费米子构造了规范不变的测度。连续时空极限仍待研究。],
    [上海 AI 实验室的#result-number[书生 Intern-S2] 分解命题，大湾区大学许地生教授与张洁松筛选思路并反馈，解决了悬而未决 #result-number[30 余年] 的数学难题。])
  #v(13pt)
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 7pt,
    date([26年 9 月公开 Lean 证明]), date([26年 11 月公开人机协作的推导过程。]), date([2026 年 10 月公布，已形式化验证。]))
]

// 左栏两张架构图来自上海人工智能实验室新闻稿 https://www.shlab.org.cn/news/5444288 和 https://www.shlab.org.cn/news/5444298 。
// 中栏上图取自 3 月 20 日实施方案评审稿第 10 页，下图取自 9 月 13 日端砚发布稿 https://www.shlab.org.cn/news/5444294 。右图取自实施方案评审稿第 11 页。
#sheet([科学智能训推系统面临三项挑战])[
  #v(7pt)
  #let heading(s) = align(center, brief.key-term(text(size: section-size,fill:blue,s)))
  #let chip(name, file) = stack(dir: ttb, spacing: 2pt,
    evidence(file, 34pt, "实施方案中的厂商芯片示意图"), align(center, text(size: 8pt, name)))
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 12pt, row-gutter: 11pt,
    heading([科学基座模型结构新要求]), heading([科学发现研究新范式]), heading([国产架构落地新挑战]),
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: navy)[Mobius｜各推理层共用一个记忆池]
      #align(center, image("插图/Mobius架构-上海AI实验室新闻原图.png", width: 100%, height: 64pt, fit: "contain",
        alt: "左为各层分别存储知识的 Transformer，右为各推理层共享记忆池的 Mobius。"))
      #v(7pt)
      #text(size: 9.4pt, weight: "semibold", fill: navy)[NCP｜先预测概念，再生成词元]
      #image("插图/NCP架构-上海AI实验室新闻原图.png", width: 100%, height: 60pt, fit: "contain",
        alt: "NCP 架构中，概念模块位于词元编码器和解码器之间，预测跨词元的概念来指导生成。")
      #v(6pt)
      #text(size: 9.1pt)[共享记忆增加访存与通信压力，概念预测则改变了词元的生成流程。]
    ],
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: navy)[3 月｜项目提出科学发现流程]
      #evidence("实施方案-科学发现流程.png", 64pt, "3 月实施方案评审原图，智能体参与文献调研、提出假设和实验验证，并根据结果迭代。")
      #v(7pt)
      #link("https://discovery.intern-ai.org.cn/chat",
        text(size: 9.4pt, weight: "semibold", fill: navy)[9 月｜书生·端砚全面开放])
      #image("插图/书生端砚-科研工作台官方截图.png", width: 100%, height: 60pt, fit: "contain",
        alt: "上海人工智能实验室公开发布的书生·端砚科研工作台首页。")
      #v(6pt)
      #text(size: 9.1pt)[在蛋白质进化研究中，端砚用实验结果指导下一轮计算设计。]
    ],
    grid.cell(rowspan: 2, align: top)[
      #text(size: 9.4pt, weight: "semibold", fill: navy)[通用 GPU 架构（GPGPU）]
      #block(width: 100%, height: 64pt, align(horizon, grid(columns: (1fr, 1fr), column-gutter: 4pt,
        chip([海光 BW1000], "实施方案-海光.jpeg"), chip([沐曦 C500/C550], "实施方案-沐曦.png"))))
      #v(7pt)
      #text(size: 9.4pt, weight: "semibold", fill: navy)[AI 加速架构（NPU / XPU）]
      #block(width: 100%, height: 60pt, align(horizon, grid(columns: (1fr, 1fr), column-gutter: 4pt,
        chip([昇腾 910B/910C], "实施方案-昇腾.jpeg"), chip([昆仑芯 P800], "实施方案-昆仑芯.png"))))
      #v(6pt)
      #text(size: 9.1pt)[上层共用训推框架，底层按芯片架构适配算子库和通信库。]
    ])
]



// 实施方案第 14 页，按项目汇报要求重绘。示范应用方向与国产算力按汇报口径简示。

#sheet([课题拆解])[
  #opening[四个研发课题提供预训练、后训练、仿真环境和推理能力，由课题五集成。]
  #v(13pt)
  #scheme.diagram()
]

// 左图为项目组提供的超智融合平台（4.0）总体设计图。右图为课题五第 12 页的联调流程原图。
#sheet([集成目标])[
  #opening[“高原出高峰”——集成国产算力与科学基础模型，支撑各领域取得科学突破。]
  #v(15pt)
  #set text(size: 10.4pt)
  #brief.columns((1fr, 1fr), gap: 13pt,
    [
      #exhibit([算力平台总体设计], "超智融合平台总体设计.png", 125pt, "训推系统、科学仿真平台与外部协同项目群支撑超智融合平台（4.0），上接端砚平台及算网融合、算电协同。")
      #v(10pt)
      下一阶段，计划将预训练、后训练、推理和环境服务接入超智融合平台（4.0），支撑端砚科学发现任务。
    ], [
      #exhibit([项目内部集成], "统一平台联调流程.png", 125pt, "项目内部各课题与统一训推平台的联调流程。")
      #v(10pt)
      先完成项目内部集成，再按实验室算力总体布局，推进训推系统与算力平台集成。
    ])
]

// 预训练和统一训推平台共用结论栏、四列指标表和三栏测试记录。
#let progress-page(data, heights, widths: (134,143,248,355), tag: "platform") = nav.shell({
  if tag == "pretrain" { [#metadata(data) <pretrain-progress>] } else { [#metadata(data) <platform-progress>] }
  let u = nav.u
  let navy = rgb("#172873")
  let ink = rgb("#263443")
  let tint = rgb("#F0F3F8")
  let rule = rgb("#D4DCE7")
  let rich(s) = s.split("|").enumerate().map(((i, part)) =>
    if calc.odd(i) { text(fill: red, weight:"bold", part) } else { part }).join()
  let label(x,y,w,h,size,body,centered:false,bg:none,fg:navy,bold:true) = nav.put(x,y,
    block(width:w*u, height:h*u, fill:bg, align((if centered {center} else {left})+horizon,
      text(size:size*u, fill:fg, weight:if bold {"bold"} else {"regular"},body))))
  label(40,17,880,40,28,data.title,fg:rgb("#172071"))
  nav.panel(40,62,880,1.4,rgb("#063893"))
  nav.panel(40,68,880,26,tint)
  nav.panel(40,68,5,26,navy)
  label(53,68,856,26,14,rich(data.summary))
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
  label(40,274,if tag=="platform" {605} else {880},23,11.5,data.evidence-title,centered:true,bg:rgb("#E8EDF6"))
  for (i,(heading,figures,caption)) in data.tests.enumerate() {
    let col = if tag=="platform" {193} else {284}
    let x = 47+(if tag=="platform" {199} else {291})*i
    label(x,302,col,21,11.5,heading,centered:true,bg:navy,fg:white)
    if type(figures) == str {
      nav.panel(x,323,284,176,white)
      nav.put(x+16,323,block(width:252*u,height:176*u,align(left+horizon,{
        set text(size:14*u,fill:ink)
        set par(leading:7*u)
        figures.split("\n").map(rich).join(v(12*u))
      })))
    } else {
      for (file,description,y,h) in figures {
        nav.put(x+3,y,image("佐证/"+file,width:(col - 6)*u,height:h*u,fit:"contain",alt:description))
      }
      label(x,476,col,23,11,rich(caption),centered:true,bg:tint,fg:ink,bold:false)
    }
  }
  if tag=="platform" {
    label(650,274,270,23,11.5,[指标 5.2｜行业应用证明（节选）], centered:true,bg:rgb("#E8EDF6"))
    nav.panel(650,299,269,204,white)
    for (file,y,h) in (("标题",302,30),("示范内容",336,78),("盖章",417,81)) {
      nav.put(665,y,image("佐证/课题五-应用证明-"+file+".png",width:240*u,height:h*u,fit:"contain",alt:"应用示范证明"+file))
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
      "128 卡千亿参数实验中，超稀疏 MoE 模型训练吞吐提升 |26.10%|。"),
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
    // 仅强调正文的千卡验证，页眉仍用原稿。
    if n == 2 {
      nav.panel(786.9,71,28.2,21,rgb("#F0F3F8"))
      nav.label(787,71,29,21,14,[千卡],align-to:left,fill:rgb("#C00000"))
    }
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
  nav.label(54, 68, 858, 26, 14, [按主责单位建议选用 Qwen3.5-35B-A3B，在两张昇腾 910B2 上测试，DLEngine #result-number[四项指标均达标]。], align-to: left, fill: rgb("#172071"))
  nav.label(570, 122, 344, 37, 11.4, [DLEngine 每卡有效算力下界为 18.657 TFLOP/s，同工况参考上界为 19.340 TFLOP/s。], align-to: left, fill: rgb("#263443"), bold: false)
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
    ("", "5.2 行业落地示范", "启动 |1 个|典型场景的试点验证。", "江苏皓鸣与百度合作，依托千帆算力基座完成钢帘线设备运维专家模型的预训练和后训练。江苏皓鸣已出具 |1 份应用证明|。"),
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
#sheet([集成成果（一）：书生 A1.5 智能体模型推理])[
  #set par(spacing: 4pt)
  #text(size: 11.6pt, weight: "bold", fill: navy)[书生 A1.5 能把科研问题拆成子任务，让多个智能体并行查阅文献、核验答案。]
  #v(6pt)
  #block(width: 100%, fill: rgb("#EDF3F9"), inset: 0pt)[
    #set text(size: 8.65pt, fill: rgb("#374553"))
    #let heading(t) = text(size: 8.95pt, weight: "bold", fill: navy, t)
    #let divider = 0.6pt + rgb("#C4D3E3")
    #grid(
      columns: (31.1%, 22.8%, 19%, 27.1%),
      rows: (18pt, 14.6pt, 18pt),
      align: (x, y) => (if x == 3 {center} else {left}) + horizon,
      inset: (x, y) => (left: if x == 3 {0pt} else if x == 2 {3.5pt} else {9pt}, top: if y == 0 {2pt} else {0pt}, bottom: if y == 2 {3pt} else {0pt}),
      grid.vline(x: 1, stroke: divider), grid.vline(x: 3, stroke: divider),
      heading[测试环境], heading[开源基线], heading[发布日期], heading[对比测试距基线发布],
      [同一台双卡昇腾 910B2 服务器], [vLLM 0.30.0], link("https://github.com/vllm-project/vllm/releases/tag/v0.30.0")[2026 年 9 月 22 日],
      grid.cell(rowspan: 2, inset: (bottom: 4pt))[#text(weight: "bold", size: 13pt, fill: red)[均 3 个月以内]],
      [BF16 精度，双卡张量并行], [vLLM-Ascend 0.30.0], link("https://github.com/vllm-project/vllm-ascend/releases/tag/v0.30.0")[2026 年 10 月 29 日],
    )
  ]
  #v(6pt)
  #grid(columns: (1.09fr, 1fr), column-gutter: 16pt,
    [
      #text(size: 10.4pt, weight: "bold", fill: blue)[科研问答｜4 路并发吞吐提升 #result-number[24.92%–27.08%]]
      #v(6pt)
      #set par(leading: 3.8pt)
      #set text(size: 11pt)
      #table(
        columns: (0.91fr, 1.15fr, 1fr, 1fr),
        rows: (37pt, 39pt, 39pt),
        align: center + horizon, inset: 0.5pt,
        fill: (x,y) => if y == 0 { navy } else if x == 3 { rgb("#EFF4F9") } else { white },
        stroke: (x,y) => 0.5pt + rgb("#CAD7E5"),
        ..([输出长度\ （词元）], [vLLM 0.30.0\ （词元/秒）], [DLEngine\ （词元/秒）], [吞吐提升\ （相对 vLLM）]).map(h => text(size:8.85pt,weight:"bold",fill:white,h)),
        [8,192], [124.58], [158.28], [#result-number[+27.08%]],
        [16,384], [117.54], [146.84], [#result-number[+24.92%]],
      )
      #v(6pt)
      #text(size: 8.0pt)[共 38 道题。8,192 词元取两轮增幅的平均值，16,384 词元取首轮增幅。]
    ],
    [
      #text(size: 10.4pt, weight: "bold", fill: blue)[DeepSWE 回放｜8 路并发吞吐提升 #result-number[100.3%]]
      #v(6pt)
      #evidence("DeepSWE-双引擎对照.png", 136pt, "vLLM 0.30.0 与 DLEngine 在 1、2、4、8 路并发下的输出吞吐，取两轮配对均值。")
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
  #intro(84, 133, 1088, [针对国产万卡训练面临#result-number[静默数据损坏]（模型跑飞）、#result-number[慢节点]（训练降速）两大可靠性挑战，])
  #intro(84, 170.3, 1088, [项目研发了低开销静默错误检测和慢节点精准诊断技术。])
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
  #align(center, sub(title))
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
      #text(size: 10.2pt, weight: "bold", fill: rgb("#173D5A"))[交互空泡率降至 #result-number[31%]，资源最多节省 #result-number[79%]]
      #v(3pt)
      #text(size: 8.2pt)[AI Coding 中，工具调用和奖励计算从 211 秒缩短至 49 秒。]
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

// 课题二采样实测使用原始图表，页眉与页码由主稿生成。
#brief.slide([
  技术成果（三）：国产芯片的推理采样加速 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[后训练采样加速]
])[
  #nav.put(-41,-22,block(width:960*nav.u,height:463*nav.u,clip:true)[
    #nav.put(0,-77,image("佐证/后训练采样加速.pdf",width:960*nav.u,height:540*nav.u))
    #nav.panel(892,437,65,24,white)
    #nav.put(41,439,link("https://www.usenix.org/system/files/nsdi26-gao-wei.pdf#page=4",
      box(width:212*nav.u,height:19*nav.u)))
  ])
]

// 课题四。左图据 SC 2026 图 3 及 VI-E，右表据《中兴通讯技术》表 3。
#brief.slide([
  技术成果（三）：国产芯片的推理采样加速 #h(1fr) #text(size: 10.8pt, fill: rgb("#173D5A"))[高并发推理与缓存回收]
])[
  #set text(size: 10.8pt)
  #set par(leading: 7pt)

  #badge(133, [难点])
  #badge(170.3, [方法])
  #badge(207.6, [结论])
  #intro(84, 133, 1088, [KV 缓存满时，如何用尽量少的重算换取足够的缓存空间？])
  #intro(84, 170.3, 1088, [BidKV 按可释放的缓存量与暂停代价的比值排序，优先暂停比值最高的请求。])
  #intro(84, 207.6, 1088, [GPU 实测中，vLLM 和 SGLang 的 P95 首词时延较各自原生策略分别缩短 #result-number[90.7%] 和 #result-number[94.6%]。])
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
#sheet([开源社区建设])[
  #opening[研究团队可从 DeepLink Next 社区获取预训练、后训练、仿真环境与推理工具。]
  #v(15pt)
  #brief.columns((1fr, 1fr), gap: 12pt,
    [#reserve-figure([社区入口], "DeepLinkNext社区首页.jpeg", 134pt, "DeepLink Next 社区首页。")
     #v(6pt)
     #align(center)[#link("https://deeplinknext.github.io")[社区主页]　·　#link("https://github.com/DeepLinkNext")[代码仓库]]],
    [#reserve-figure([从模型训练到部署评测], "开源项目与集成平台.png", 134pt, "DLTrain、DLRL、DLEnv、DLEngine 与集成平台的组件关系。")
     #v(6pt)
     #text(size: 10.4pt)[DLTrain 和 DLRL 支撑模型训练，DLEnv 提供仿真环境，DLEngine 提供推理部署和评测工具。]])
]



// 原图取自课题组的生命科学计算页。红框对应 AMix-2 表 1 和 Trion-1 表 4 中的 ProDVa 行。
#let protein-fig(name, width: 100%, height: auto) = image(
  "佐证/蛋白质模型评测/" + name + ".png", width: width, height: height, fit: "contain", alt: name)
#sheet([科学领域应用｜蛋白质生成模型与评测基准])[
  #set par(leading: 4pt, spacing: 0pt)
  #set block(spacing: 0pt)
  #text(size: 10.3pt, weight: "bold", fill: navy)[浦江国家实验室的 #result-number[AMix-2] 和 #result-number[Trion-1] 均以 ProDVa 为对照模型，并采用 PDFBench 的评测方法。]
  #v(13pt, weak: false)
  #set text(size: 9.1pt, fill: ink)
  #let caption(t) = align(center, text(size: 8.6pt, weight: "bold", fill: navy, t))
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
      [#text(size: 10pt, weight: "bold", fill: blue)[#result-number[PDFBench]　评测基准（ICML 2026）]],
      [ProteinBench 覆盖多类任务，PDFBench 聚焦功能引导的蛋白质设计。],
      [#result-number[项目团队]用 16 项指标评测 8 个模型。AMix-2 借鉴其任务和指标，Trion-1 用其代码评估序列可折叠性。],
    ),
    [#protein-fig("关键词引导", height: 88pt)
     #v(3pt, weak: false)
     #caption[关键词引导]],
    [#protein-fig("功能描述引导", height: 88pt)
     #v(3pt, weak: false)
     #caption[功能描述引导]],
  )
  #v(8pt, weak: false)
  #line(length: 100%, stroke: 0.55pt + rgb("#B8C8DC"))
  #v(8pt, weak: false)
  #grid(
    columns: (181pt, 1fr, 1fr), column-gutter: 12pt, align: horizon,
    grid(columns: (1fr,), row-gutter: 8pt,
      [#text(size: 10pt, weight: "bold", fill: blue)[#result-number[ProDVa]　生成模型（NeurIPS25 Spotlight）]],
      [#result-number[项目团队]提出动态蛋白质词表，让模型根据功能描述生成候选蛋白质序列。],
      [同类模型包括 ProteinDT 和 Pinal。右图红框标出两项研究中 ProDVa 的序列重复率。],
      [ProDVa2正基于#result-number[昇腾算力]训练。],
    ),
    paper("AMix-2", "AMix-2表1", 18.4pt, 8.9pt),
    paper("Trion-1", "Trion-1表4", 26.6pt, 6.4pt),
  )
]

// 1CRN 和 1UBQ 为公开参考结构。右栏按最新 PPT 第 27 页的左半页同步：
// DLEnv 环境开发工时与 MD-Code-4B 的 LAMMPS-CodeGenEval 评测。
#sheet([科学领域应用｜生命科学与分子动力学])[
  #set par(leading: 3pt, spacing: 0pt)
  #set block(spacing: 0pt)
  #set text(size: 8.5pt, fill: ink)
  #let heading(body) = align(center, text(size: 10.6pt, weight: "bold", fill: blue, body))
  #let subhead(body) = text(size: 8.65pt, weight: "bold", fill: blue, body)
  #let th(body) = text(size: 6.2pt, fill: white, weight: "bold", body)
  #let td(body) = text(size: 6.6pt, body)
  // 左栏保留原稿的同卡与跨平台两组实测。
  #place(top + left, dx: -1 * nav.u, dy: -9 * nav.u)[
    #block(width: 430 * nav.u, height: 397 * nav.u, clip: true)[
      #place(top + left, dx: -39 * nav.u, dy: -129 * nav.u,
        image("佐证/生命科学与人才培养.pdf", page: 1, width: 960 * nav.u, height: 540 * nav.u))
    ]
  ]
  #nav.panel(0,18,260,69,white)
  #nav.put(1,28,block(width:258*u)[
    #set text(size:13.45*u,fill:ink)
    #set par(leading:6.5*u)
    #result-number[项目团队]在昇腾 910B2 上完成#linebreak()
    #result-number[101 项任务]验证，涵盖序列分析、#linebreak()
    序列生成和蛋白质结构预测。
  ])
  #grid(
    columns: (1fr, 1fr), column-gutter: 14pt,
    [],
    [
      #heading[分子动力学计算]
      #v(5pt)
      #text(size: 7.05pt)[#result-number[项目团队]与#text(weight: "bold")[防化研究院]合作，研发分子动力学代码生成与仿真求解大模型 #box[#text(weight: "bold")[MD-Code-4B]]。]

      #v(7pt)
      #subhead[使用 DLEnv 后，环境开发工时减少约 60%]
      #v(5pt)
      #table(
        columns: (0.95fr, 2.25fr, 0.55fr, 0.55fr),
        inset: (x: 1.6pt, y: 2.2pt),
        stroke: 0.3pt + rgb("#C5D2E3"),
        align: (col, row) => if col <= 1 { left + horizon } else { center + horizon },
        fill: (_, row) => if row < 2 { navy } else if row == 4 { rgb("#EEF4FB") } else { white },
        table.cell(rowspan: 2)[#th[开发任务]],
        table.cell(rowspan: 2)[#th[使用 DLEnv 前后的开发方式]],
        table.cell(colspan: 2)[#th[工时（人日）]],
        [#th[使用前]],
        [#th[使用后]],
        [#td[RL 轨迹#linebreak()清洗转 SFT]],
        [#td[手写脚本解析日志、校验轨迹完整性 → 批量校验并导出轨迹]],
        [#td[5]],
        [#td[2]],
        [#td[RL 题目#linebreak()筛选与扩增]],
        [#td[手写脚本调度仿真、汇总每题得分 → 调用批量评测接口]],
        [#td[3]],
        [#td[1]],
        [#td[合计]],
        [#td[工时减少约 60%]],
        [#td[8]],
        [#td[3]],
      )

      #v(7pt)
      #subhead[MD-Code-4B 代码生成与多轮仿真求解]
      #v(5pt)
      #text(size: 7.05pt)[
        与 Qwen3.5-4B 相比，单轮和多轮正确率分别提高 6.96 和 10.35 个百分点。\
        MD-Code-4B 的单轮正确率和执行率均居首位，超过 Qwen3.5-9B。
      ]

      #v(5pt)
      #text(size: 6.8pt)[LAMMPS-CodeGenEval 仿真评测（100 个任务，每题尝试 3 次）]
      #v(5pt)
      #table(
        columns: (1.60fr, 1fr, 0.88fr, 0.88fr, 1fr, 0.88fr, 0.88fr),
        inset: (x: 1.2pt, y: 2.1pt),
        stroke: 0.3pt + rgb("#C5D2E3"),
        align: (col, row) => if col == 0 { left + horizon } else { center + horizon },
        fill: (_, row) => if row < 2 { navy } else if row == 5 { rgb("#EEF4FB") } else { white },
        table.cell(rowspan: 2)[#th[模型]],
        table.cell(colspan: 3)[#th[单轮生成（w/o harness）]],
        table.cell(colspan: 3)[#th[多轮求解（with harness）]],
        [#th[正确率]], [#th[Exec\@3]], [#th[Succ\@3]],
        [#th[正确率]], [#th[Exec\@3]], [#th[Succ\@3]],
        [#td[Qwen3.8-27B]], [#td[27.26%]], [#td[1%]], [#td[1%]], [#td[37.26%]], [#td[27%]], [#td[24%]],
        [#td[Qwen3.5-9B]], [#td[25.54%]], [#td[2%]], [#td[2%]], [#td[24.61%]], [#td[12%]], [#td[11%]],
        [#td[Qwen3.5-4B]], [#td[22.82%]], [#td[3%]], [#td[3%]], [#td[17.85%]], [#td[6%]], [#td[6%]],
        [#td[MD-Code-4B (Ours)]], [#td[29.78%]], [#td[13%]], [#td[13%]], [#td[28.20%]], [#td[17%]], [#td[16%]],
      )

      #v(5pt)
      #text(size: 5.85pt)[
        Exec\@3 为 3 次尝试中至少 1 次正常退出的任务占比。#linebreak()
        Succ\@3 为 3 次尝试中至少 1 次达到 RuntimeScore = 1 的任务占比。
      ]
    ],
  )
]

// // 执行报告（第 4 版）“与小米合作、字节跳动开展合作”，报告图及课题一生产检测曲线。
// #sheet([企业落地与应用])[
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
#sheet([项目人员投入])[
  #text(size: 10.55pt,weight:"bold",fill:navy)[参与人数合计 261 人，累计投入 1,705 人月，其中高级职称 17 人，中级职称 10 人，其余 234 人。]
  #v(22pt)
  #tbl((0.94fr, 1.05fr, 1.16fr, 0.84fr, 0.84fr, 0.84fr), size: 10.3pt,
    ([研究方向], [参与人数], [投入（人月）], [高级], [中级], [其他]),
    ([训练], [45], [360], [1], [4], [40]),
    ([后训练], [53], [329], [2], [2], [49]),
    ([环境], [51], [340], [2], [1], [48]),
    ([推理], [96], [580], [12], [1], [83]),
    ([平台], [16], [96], [0], [2], [14]),
    ([合计], [261], [#result-number[1,705]], [17], [10], [234]))
]

// 课题一、三、四、五的到位金额按各课题提供的数据，课题二到位金额取执行报告第 4 版。
#sheet([项目预算与到位情况])[
  #opening[五个课题总预算 #result-number[52,880 万元]，其中中央财政 9,880 万元，其他来源 43,000 万元。]
  #v(10pt)
  #align(right, text(size: 9.4pt)[单位：万元])
  #v(6pt)
  #set text(size: 9.8pt)
  #table(
    columns: (0.58fr,1.12fr,1.12fr,1.12fr,1.12fr,0.94fr,0.94fr),
    rows: 30pt, inset: 1pt, align: center+horizon, stroke: 0.4pt+grid-rule,
    fill: (_,r)=> if r==0 {navy} else if calc.odd(r) {rgb("#F4F7FB")} else {white},
    table.header(..([课题], [中央财政预算], [中央财政到位], [其他来源预算], [其他来源到位], [总预算], [总到位]).map(it => text(size: 9.4pt, weight: "bold", fill: white, it))),
    [一], [1,896], [1,477.65], [16,000], [3,484.31], [17,896], [4,961.96],
    [二], [1,724], [1,343.60], [5,000], [1,928.42], [6,724], [3,272.02],
    [三], [2,020], [1,574.29], [6,000], [1,323.09], [8,020], [2,897.38],
    [四], [2,120], [1,652.23], [8,000], [3,047.80], [10,120], [4,700.03],
    [五], [2,120], [872.88], [8,000], [532.62], [10,120], [1,405.50],
  )
]

// 项目累计支出沿用执行报告第 4 版第三章第 2 节。课题一国拨支出单独说明，不再加计。
#sheet([项目预算执行情况])[
  #opening[项目总预算 52,880 万元，其中中央财政 9,880 万元，其他来源 43,000 万元。]
  #v(22pt)
  #tbl((1.25fr, 1fr, 1.04fr), size: 10.3pt, row-height: (30pt, 35pt, 35pt, 35pt),
    ([资金来源], [预算（万元）], [累计支出（万元）]),
    ([中央财政], [9,880.00], [1,809.82]),
    ([其他来源], [43,000.00], [9,034.93]),
    ([合计], [52,880.00], [#result-number[10,844.75]]))
]

#nav.chapter(5)

// 正文沿用原稿，主标题和页码使用总稿模板。
#for (n, title) in (
  (1, [实施方案评审定方向，季度推进会抓协同、促落地]),
  (2, [双周闭环与三线保障，推动里程碑成果落地验收]),
) {
  sheet(title)[
    #align(center, image("佐证/项目管理举措V1-正文.pdf", page: n, width: 100%))
  ]
}

#nav.closing()
