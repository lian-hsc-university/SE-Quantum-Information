#import "color.typ": * 

#set text(font: "Proxima Nova")

#show outline.entry: (it) => {
  context if it.element.level == 1 and counter(heading).at(it.element.location()).first() != 1 {
    v(.75em)
  }
  
  set text(
    fill: 
      if it.element.level == 1 { color.orange } 
      else { black }, 
    size: 
      if it.element.level == 1 { 1.5em }
      else { 1.25em }, 
    weight: 
      if it.element.level == 3 { "regular" } 
      else { "bold" }
  )
  
  link(
    it.element.location(),
    {
      box(
        width: 1.5cm, 
        if it.element.level == 3 {} 
        else { it.prefix() }
      )
      
      it.element.body
      
      h(.25em)
      box(width: 1fr, repeat(gap: .2em, justify: true)[.])
      h(.25em)
      
      str(it.element.location().page())
    }
  )
  
  v(.75em, weak: true)
}

#outline()