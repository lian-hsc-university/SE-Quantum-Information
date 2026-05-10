#import "color.typ"

#let configure(body) = {
  set document(
    title: [
      Interpretations of Quantum Mechanics --
      Presentation Notes --
      SE Quantum Information and Computation SS26
    ],
    author: ("Lian Hörschläger", "Tobias Pirkl")
  )

  set page(margin: 3cm, binding: left)
  set par(justify: true, linebreaks: "optimized")
  set text(font: "Libre Baskerville", lang: "en", region: "us")

  set heading(numbering: "1.1")
  set math.equation(numbering: "(1)")
  set figure(
    placement: auto,
    numbering: (..nums) => {
      str(counter(heading).get().first()) + "."
      nums.pos().map(str).join(".")
    }
  )

  show heading: (it) => {
    set text(font: "Proxima Nova", size: text.size * 1.2)
    block(inset: (bottom: .5em), it.body)
  }
  
  show heading.where(level: 2): (it) => { 
    set text(font: "Proxima Nova", size: text.size * 1.2)

    block(
      inset: (bottom: .5em), 
      {
        place(
          left,
          dx: -1.5cm,
          text(fill: color.orange, context numbering(it.numbering, ..counter(heading).get()))
        )
        it.body
      }
    )
  }
  
  show heading.where(level: 1): (it) => {
    {
      set page(header: none)
      pagebreak(weak: true, to: "odd")
    }
    
    place(
      top,
      dy: 4em,
      float: true,
      box(
        stroke: color.orange + 2pt,
        fill: color.gray,
        width: 100% + 5cm,
        inset: (right: 5.2em, rest: 1.2em),
        radius: .75em,
        align(left, {
          set text(size: 30pt, font: "Proxima Nova")

          if it.numbering != none {
            context numbering(it.numbering, ..counter(heading).get()) + "."
            h(.5em)
          }
          
          it.body
        })
      )
    )
    v(8em)
  }
  
  body
}

#let configure-content(body) = {
  set page(header: context {
    let page-number = here().page()

    let next-chapter = query(heading.where(level: 1).after(here())).first(default: none)
    if next-chapter != none and page-number == next-chapter.location().page() {
      return
    }
    
    let current-chapter = query(heading.where(level: 1).before(here())).last(default: none) 

    if calc.rem(page-number, 2) == 0 {
      str(page-number)
      h(1fr)
      strong({
        if current-chapter.numbering != none {
          "Chapter "
          numbering(current-chapter.numbering, ..counter(heading).at(current-chapter.location()))
          " "
        }
        current-chapter.body
      })
    } else {
      let current-section = query(heading.where(level: 2).after(here()))
      if current-section.len() != 0 and current-section.first().location().page() == page-number {
        current-section = current-section.first()
      } else {
        current-section = query(heading.where(level: 2).before(here()).after(current-chapter.location())).last(default: none)
      }

      if current-section != none {
        numbering(current-section.numbering, ..counter(heading).at(current-section.location()))
        " "
        current-section.body 
      }
      h(1fr)
      str(page-number)
    }

    v(.5em, weak: true)
    line(length: 100%, stroke: .5pt)      
  })
  
  body
}

#let configure-appendix(body) = {
  set heading(numbering: "A")
  counter(heading).update(0)

  body
}