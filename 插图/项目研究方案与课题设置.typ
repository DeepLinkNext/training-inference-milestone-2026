// 作为模块导入时调用 diagram()。直接编译本文件可单独导出矢量图。
// 各层沿同一中轴对齐，向上的箭头表示算力支撑、成果集成与示范应用。
#let diagram() = layout(area => {
  let u = area.width / 500
  let navy = rgb("#173361")
  let blue = rgb("#24559C")
  let slate = rgb("#465D73")
  let edge = rgb("#97A9BD")
  let teal = rgb("#186A69")
  let ink = rgb("#20344D")
  let pale = rgb("#F3F6FA")
  let xput(x, y, item) = place(top + left, dx: x*u, dy: y*u, item)
  let box-at(x, y, w, h, fill, border: none, radius: 3) = xput(x,y,
    rect(width: w*u,height: h*u,fill: fill,stroke: border,radius: radius*u))
  let label(x,y,w,h,body,size:9,color:ink,weight:"regular",a:center) = xput(x,y,
    block(width:w*u,height:h*u,align(a + horizon,text(size:size*u,fill:color,weight:weight,body))))
  let arrow-up(x, bottom, top) = {
    xput(x,bottom,line(end:(0pt,(top - bottom + 3)*u),stroke:1.15*u+edge))
    xput(x - 3,top,polygon((0pt,4.5*u),(3*u,0pt),(6*u,4.5*u),fill:edge,stroke:none))
  }
  let card(x,w,stage,topic,product,detail) = {
    box-at(x,85,w,68,pale,border:0.65*u+rgb("#CCD7E5"))
    label(x,88,w,14,stage,size:8.5,weight:"semibold",color:slate)
    label(x,103,w,17,topic,size:11.4,weight:"bold",color:navy)
    label(x,120,w,14,product,size:9.2,weight:"medium",color:blue)
    label(x,136,w,12,detail,size:8.3,color:slate)
  }
  block(width:area.width,height:196*u,[
    // 上层的应用是实施方案中的规划方向。
    #box-at(0,0,500,22,rgb("#EEF5F5"))
    #label(6,0,72,22,[示范应用方向],size:9.4,weight:"bold",color:teal,a:left)
    #for (i,name) in ([在线教育],[绿色能源],[智能工厂],[智慧医疗],[公共安全],[科学计算]).enumerate() {
      let x=76+i*70
      if i > 0 { xput(x,6,line(end:(0pt,10*u),stroke:0.55*u+rgb("#B9D1D1"))) }
      label(x,0,70,22,name,size:9.2,color:ink)
    }
    #arrow-up(250,34,23)
    #box-at(0,34,500,35,navy)
    #label(9,35,47,32,[课题五],size:11.5,weight:"bold",color:white)
    #xput(59,41,line(end:(0pt,20*u),stroke:0.7*u+rgb("#6F8CAF")))
    #label(66,34,345,35,[国产软硬协同算力训推系统的集成平台建设与示范应用],size:11.6,weight:"bold",color:white,a:left)
    #label(402,34,90,35,[浦江国家实验室],size:9.4,color:white,a:right)
    #for x in (61,187,313,439) { arrow-up(x,85,70) }
    #for (i,entry) in (
      ([课题一 · 清华大学],[面向国产算力软硬协同大模型训练系统],[模型预训练]),
      ([课题二 · 复旦大学],[面向国产算力的大模型强化学习后训练框架设计与优化],[强化学习后训练]),
      ([课题三 · 北京大学],[面向多模态与智能体的大模型后训练仿真环境服务系统],[智能体仿真环境]),
      ([课题四 · 华中科技大学],[面向国产硬件极致性能优化的推理引擎],[推理加速]),
    ).enumerate() {
      let x = i*126
      box-at(x,85,122,68,pale,border:0.65*u+rgb("#CCD7E5"))
      label(x+2,88,118,14,entry.at(0),size:9.1,weight:"bold",color:navy)
      label(x+4,102,114,34,entry.at(1),size:8.7,weight:"medium",color:ink)
      label(x+2,138,118,12,entry.at(2),size:8,color:teal)
    }
    #for x in (64,250,436) { arrow-up(x,167,154) }
    #box-at(0,167,500,29,rgb("#E9EEF5"))
    #label(8,167,61,29,[国产算力],size:10,weight:"bold",color:navy,a:left)
    // 参与关系据项目里程碑执行报告（整合版 4）的分课题预算说明。
    #for (i,entry) in (
      ([华为昇腾], [参与课题一]),
      ([沐曦 曦云], [参与课题二、三]),
      ([百度昆仑芯], [参与课题五]),
      ([海光 DCU], [参与课题一、三]),
      ([派欧云], [参与课题四]),
    ).enumerate() {
      let x=71+i*85
      xput(x,172,line(end:(0pt,19*u),stroke:0.65*u+rgb("#B8C5D5")))
      label(x,168,85,15,entry.at(0),size:10,color:ink,weight:"semibold")
      label(x,183,85,11,entry.at(1),size:7.8,color:slate)
    }
  ])
})
#set page(width: 530pt,height:auto,margin:15pt)
#set text(font: "Source Han Sans SC",lang:"zh")
#text(size:16pt,weight:"bold",fill:rgb("#173361"))[项目研究方案与课题设置]
#v(10pt)
#diagram()
