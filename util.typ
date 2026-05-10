#import "lib/color.typ"

#let ket(content) = $|#math.class("normal", content)#sym.chevron.r$
#let bra(content) = $#sym.chevron#math.class("normal", content)|$
#let braket(bra, ket) = $#sym.chevron#math.class("normal", bra)|#math.class("normal", ket)#sym.chevron.r$
#let ketbra(bra, ket) = $|#math.class("normal", bra)#sym.chevron.r#sym.chevron#math.class("normal", ket)|$

#let cat = (
  alive: sym.circle.small.filled,
  dead: sym.dagger
)

#let mass = (
  left: {
    sym.square.big.filled
    sym.dots.v
    text(fill: white, sym.square.big.filled)
  },
  right: {
    text(fill: white, sym.square.big.filled)
    sym.dots.v
    sym.square.big.filled
  },
)