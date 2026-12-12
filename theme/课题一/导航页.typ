// 课题一 PPT 的原画布为 960 × 540 pt。所有对象按同一比例映射至正文 16:9 画布。
// 封面标志、底纹直接来自原稿的第二套母版。标题、提纲、章名和子目均为原生文字。
#import "@preview/touying:0.7.3": touying-slide-wrapper, touying-slide, config-page
#let u = 19.2cm / 960
#let navy = rgb("#002E75")
#let accent = rgb("#156082")
#let chapters = (
  (number: [一], name: [总体进展情况], x: 312, topics: ([项目概要与预期目标], [项目总体进展情况])),
  (number: [二], name: [重要进展成果], x: 0, topics: ()),
  (number: [三], name: [社会经济效益], x: 329, topics: ([开源社区建设], [科学领域应用], [企业落地与应用], [人才培养与队伍建设])),
  (number: [四], name: [人员资金投入], x: 266, topics: ([财务管理制度建设及资金使用监督管理情况], [经费实际调整与人员变动情况], [人员投入、资金到位与预算执行情况])),
  (number: [五], name: [组织管理情况], x: 329, topics: ([实施方案评审与季度推进], [双周闭环与三线保障])),
)
#let put(x, y, content) = place(top + left, dx: x*u, dy: y*u, content)
#let panel(x, y, w, h, fill) = put(x,y,rect(width: w*u, height: h*u, stroke: none, fill: fill))
#let label(x,y,w,h,sz,body,align-to: center, fill: black, bold: true) = put(x,y,
  block(width: w*u, height: h*u, align(align-to + horizon,
    text(font: "Source Han Sans SC", size: sz*u, weight: if bold { "bold" } else { "regular" }, fill: fill, body))))
#let shell(body) = touying-slide-wrapper(self => touying-slide(self: self,
  config: config-page(margin: 0pt, header: none, footer: none, foreground: none, background: none, fill: white),
  ..(block(width: 960*u, height: 540*u, body),)))
#let number-mark() = label(914,522,38,16,12,context counter(page).display(),align-to:right,bold:false)
#let meeting-head() = {
  label(0,18,960,32,20,[新一代人工智能国家科技重大专项])
  label(0,52,960,32,20,[《面向国产硬件的软硬协同训推关键技术与系统》])
  // label(0,86,960,32,20,[2026 年度里程碑检查暨第四季度项目推进会])
}
#let project-info() = {
  label(62,337,860,29,20,[项目负责人：金海], align-to: left)
  label(62,371,860,29,20,[项目牵头单位：浦江国家实验室], align-to: left)
  label(62,405,860,29,20,[课题承担单位：清华大学、复旦大学、北京大学、华中科技大学、浦江国家实验室], align-to: left)
  label(62,439,860,29,20,[汇报时间：2026 年 12 月], align-to: left)
}
#let cover-frame() = {
  panel(0,0,960,540,gradient.linear(white,rgb("#F6F8FC"),angle: 35deg))
  put(880,10.6,image("母版标志.png",width:67.2*u,height:42.5*u))
  put(0,524.8,image("母版底纹.png",width:960*u,height:4.3*u,fit:"stretch"))
  panel(0,524.8,960,4.3,white.transparentize(20%))
  put(0,528.7,image("母版底纹.png",width:960*u,height:11.3*u,fit:"stretch"))
  label(16,510,100,12,7,[www.shlab.org.cn],align-to:left,bold:false)
  label(898,510,35,12,7,[Page #context counter(page).display()],align-to:right,bold:false)
}
#let cover() = shell({
  cover-frame()
  meeting-head()
  label(55,219,850,68,40,[项目里程碑汇报])
  project-info()
})
#let agenda() = shell({
  panel(0,21.8,960,79.5,navy)
  label(0,21.8,960,79.5,44,[汇报提纲],fill:white)
  for (i,ch) in chapters.enumerate() {
    let y = 150.8 + i*68.52
    panel(338.4,y,448.4,47.1,gradient.linear(rgb("#F1F1F2"),rgb("#E9E9E9"),white))
    put(298.7,y+0.9,polygon(fill: navy,stroke:none,
      (0pt,0pt),(47.4*u,0pt),(68*u,20.6*u),(47.4*u,41.2*u),(0pt,41.2*u)))
    label(298.7,y,49,43,28,ch.number,fill:white)
    label(385,y,390,47,26,ch.name,align-to:left)
  }
  number-mark()
})
#let chapter(index) = shell({
  let ch = chapters.at(index - 1)
  panel(0,113.6,960,117.3,rgb("#8AB0C1"))
  panel(52.3,132.5,855.3,79.5,navy)
  label(52.3,132.5,855.3,79.5,44,[#ch.number、#ch.name],fill:white)
  for (i,topic) in ch.topics.enumerate() {
    let y = 263 + i*43.5
    put(ch.x,y+10,polygon(fill:accent,stroke:none,(0pt,15*u),(8*u,0pt),(16*u,15*u)))
    label(ch.x+28,y,960 - ch.x - 38,35,24,topic,align-to:left,fill:rgb("#0E2841"))
  }
  number-mark()
})
#let closing() = shell({
  cover-frame()
  meeting-head()
  label(40,150,880,96,66,[请各位专家批评指正！])
  label(55,265,850,53,30,[项目里程碑汇报])
  project-info()
})
