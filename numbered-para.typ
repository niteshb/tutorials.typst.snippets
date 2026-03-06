// source: https://github.com/typst/typst/issues/5001#issuecomment-2430232730
// render there, shows a different numbering than I am getting here
// THIS IS SCARY! Typst model is completely messed up
This document shows ways to putting numbering before paragraphs, in the margins
= Example 1
This one numbers all lines of a paragraph
#let pad_zeros(n, width) = {
  let s = str(n)
  if (s.len() < width) {
    return "0" * (width - s.len()) + s
  }
  s
}

#show <numbered>: it => {
  set par.line(numbering: i => {
    "[" + pad_zeros(i, 4) + "]"
  })
  set text(red)
  it
}

#par[Woah, woah, woah, woah]<numbered>
They're eating the dogs (Woah, woah, woah, woah)\
Woah, woah, woah, woah <numbered>\
#par[They're eating the cats (Meow, meow, meow, meow) <numbered>]
They're eating the pets of the people that live there <numbered>\
They're eating the dogs (Woah, woah, woah, woah)\
#par[They're eating the dogs (Woah, woah, woah, woah)] <numbered>
They're eating the pets of the people that live there \
#[Not a par: They're eating the dogs (Woah, woah, woah, woah)] <numbered>\ // the whole thing, because 
//@numbered : this causes error. Multiple labels are not an issue if they are not referenced


#par[#pad_zeros(52, 4)]<numbered>

[#pad_zeros(52, 4)]<numbered>

#pad_zeros(52, 4)<numbered>

#pad_zeros(52, 4)  <numbered>

#pad_zeros(52, 4) Is this OK <numbered>

#pad_zeros(52, 4)  <numbered> \ \ // this doesn't trigger parbreak
#pad_zeros(52, 4)  <numbered>
#pad_zeros(52, 4)  <numbered> #parbreak() // this forces parbreak
#pad_zeros(52, 4)  <numbered>

#table(
  columns: 3,
  [a], [b], [c], [d], [e]
)
Not triggered inside tables, but is triggered just after it.<numbered>

=== A sub sub heading <numbered>
Not triggered by headings, but is triggered just after it.Not triggered by headings, but is triggered just after it.<numbered>

Not triggered by headings, but is triggered just after it. Not triggered by headings, but is triggered just after it.<numbered>


Example 2 works flawlessly!
= Example 2
// source: https://github.com/typst/typst/issues/5001#issuecomment-3165557639

#let p = counter("p")
#let step = p.step() // returns the counter, value 1

#let margin = -0em
#let para-numbering = context {
  let clearance = .4em
  let numbering = "1."
  box(
    move(
      align(
        right, 
        text(
          p.display(numbering) + h(clearance), 
            size: 0.9em, 
            fill: green,
        )
      ),
      //dx: 5em,
    ),
    width: margin,
    stroke: 1pt + luma(50%),
    fill: red.transparentize(100%),
  )
}
#set par(hanging-indent: margin)

#show par: para => {
  let pbody = para.body
  let pbody-children = pbody.at("children", default: ())
  let pbody-first-child = pbody-children.at(0, default: none)
  if(pbody-first-child == step) {
    para
  } else if (pbody-first-child != none and pbody-first-child.func() == label) {
    para
  } else {
    par(step + para-numbering + pbody)
  }
}

#let no-numbering() = {}
#let nn = no-numbering

#lorem(5)\ // starts at 1

#(step * 7) // get to 9 and 10 for the example
#lorem(5)\
Checking if new line triggers it

#lorem(25)

#(step * 90) // get to 101
#lorem(12)

#(step * 90000) //
#lorem(12)

#(step * 9990)
#lorem(12)

#table(
  columns: 3,
  [a], [b], [c], [d], [e]
)
Not triggered inside tables, but is triggered just after it.
=== A sub sub heading
Not triggered by headings, but is triggered just after it.

If you don't want to no-numbering for a para, just mention `<nn>` in front of the para


