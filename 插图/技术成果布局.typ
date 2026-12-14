// 成果六的双栏图版。坐标以 960 × 540 画布为基准，供 Typst 与 PPT 共用。
#import "../theme/课题一/导航页.typ" as nav
#let navy = "#192168"
#let ink = "#18263A"
#let heading-color = "#173D5A"
#let rule = "#9AAEBB"
#let box-item(x,y,w,h,color,edge: none) = (kind:"box",x:x,y:y,w:w,h:h,color:color,edge:edge)
#let words(x,y,w,h,value,size,center:false,bold:false,color:ink) = (
  kind:"text",x:x,y:y,w:w,h:h,value:value,size:size,center:center,bold:bold,color:color)
#let fig(x,y,w,h,file,alt,crop:false) = (kind:"image",x:x,y:y,w:w,h:h,file:file,alt:alt,crop:crop)

#let render(item) = {
  let u = nav.u
  let contents = if item.kind == "box" {
    rect(width:item.w*u, height:item.h*u, fill:rgb(item.color),
      stroke:if item.edge != none { 0.65*u + rgb(item.edge) })
  } else if item.kind == "text" {
    let body = item.value.split("|").enumerate().map(((i,t)) =>
      text(fill:rgb(if calc.odd(i) { "#BB2431" } else { item.color }),
        weight:if calc.odd(i) or item.bold { "bold" } else { "regular" }, t)).join()
    block(width:item.w*u, height:item.h*u,
      align((if item.center { center } else { left }) + horizon,
        text(font: "Source Han Sans SC", size:item.size*u,body)))
  } else if item.kind == "table" {
    set text(font:"Source Han Sans SC", size:12*u)
    table(
      columns: item.widths.map(width => width*u),
      rows: item.h*u/item.rows.len(),
      align: (c,r) => (if c==0 {left} else {center}) + horizon,
      stroke: 0.55*u + rgb("#C9D7E1"),
      inset: (x:4*u,y:1*u),
      fill: (c,r) => if r==0 {rgb("#E7EFF5")} else if c==1 {rgb("#EFF7F6")} else {white},
      ..item.rows.enumerate().map(((r,row)) => row.enumerate().map(((c,value)) =>
        text(fill:rgb(if c==1 and r > 0 {"#086D68"} else {heading-color}),
          weight:if r==0 or c==1 {"bold"} else {"regular"},value)
      )).flatten()
    )
  } else if item.crop {
    let mechanism = read(item.file).replace(
      "height=\"351\" viewBox=\"0 0 500 351\"", "height=\"207\" viewBox=\"0 28 500 207\"")
    image(bytes(mechanism),format:"svg",width:item.w*u,height:item.h*u,fit:"contain",alt:item.alt)
  } else {
    image(item.file,width:item.w*u,height:item.h*u,fit:"contain",alt:item.alt)
  }
  nav.put(item.x,item.y,contents)
}

#let section(x,y,w,h,s) = {
  let (_, caption, body) = s
  let items = (words(x,y,w,19,caption,13,bold:true,color:heading-color),)
  let top = y+22
  let height = h - 25
  if type(body) == dictionary and "rows" in body {
    items.push((kind:"table", x:x, y:top+3, w:w, h:height - 6,
      widths:body.widths, rows:body.rows))
  } else if type(body) == dictionary and "pairs" in body {
    let half = (w - 10)/2
    for (i,(file,caption)) in body.pairs.enumerate() {
      let left = x + i*(half+10)
      items.push(words(left,top,half,15,caption,10,center:true,color:heading-color))
      items.push(fig(left,top+16,half,height - 16,file,caption))
    }
  } else if type(body) == dictionary {
    let max-value = calc.max(..body.at("values"))
    for (i,value) in body.at("values").enumerate() {
      let row = top + height/2 - 24 + i*25
      let len = 183*value/max-value
      items += (words(x,row,77,21,body.names.at(i),13,color:heading-color),
        box-item(x+80,row+6,len,9,if i==0 { "#B5C3C9" } else { "#136783" }),
        words(x+87+len,row,105,21,str(value)+body.unit,14,bold:true,color:heading-color))
    }
  } else {
    let (file,desc) = body
    items.push(fig(x,top,w,height,file,desc))
  }
  items
}

#let panels(title,summary,columns,split:145) = {
  let items = ()
  for (i,col) in columns.enumerate() {
    let x = i*450
    let (heading,..zones) = col
    items.push(words(x,0,428,26,heading,19,bold:true,color:heading-color))
    if zones.len()==1 {
      items += section(x,31,428,271,zones.first())
    } else {
      items += section(x,31,428,split,zones.first())
      items.push(box-item(x,31+split,428,0.85,rule))
      items += section(x,34+split,428,268-split,zones.last())
    }
  }
  block(width:100%,height:301*nav.u,{
    context {
      let pos = here().position()
      [#metadata((title:title, summary:summary, x:pos.x/nav.u, y:pos.y/nav.u, items:items)) <tech-objects>]
    }
    for item in items { render(item) }
  })
}
