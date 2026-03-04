
#import "@preview/sela:0.1.0": sel, any
#set page(
  numbering: "i",
  height: 5cm,
  width: 10cm,
)

#set heading(numbering: "1.")
// TOC Style 1
// Customize outline entry appearance
#show outline.entry: it => {
  if it.level == 1 {
    // Adds "Chapter" before the number for top-level entries
    link(
      it.element.location(),
      it.indented(
        [Chapter #it.prefix()],
        //it.body,
        it.inner(),
        //it.page
      )
    )
  } else {
    it // Default for subsections
  }
}
#outline()

// Second, more customized TOC
#pagebreak()
#align(
  center,
  text(
    fill: color.hsl(220deg, 100%, 50%),
    text(
      size: 16pt, 
      weight: "bold",
      [Table of Contents]
    )
  )
)
// https://typst.app/docs/reference/model/numbering/#parameters-numbering
#context {
  let entries = query(
    sel(
      heading.where(
        level: any(1,2,3),
        outlined: true,
      )
    )
  )
  for entry in entries {
    let loc = entry.location()
    //[#loc.page-numbering()]
    let hc = counter(heading).at(loc)
    let nr = numbering(
      "1",
      ..counter(page).at(loc),
    )
    let nr = counter(page).at(loc).first()
    let pr = text(
      hc.map(str).join(".") + ".",
      fill: blue,
      size: 0.9em,
      weight: 900,
    )
    
    link(loc,
      [#pr #entry.body #box(width: 1fr, repeat[.]) #nr \ ] // Actual entry
    )
  }
}
#pagebreak()

#counter(page).update(1)
#counter(heading).update((0,))
#set page(
  numbering: "1 of 1",
)
#show heading.where(level: 1): it => {
  if(counter(heading).at(it.location()) != (1,)) {
    pagebreak()
  } else {
    //[no pb]
  }
  set text(
    fill: red
  )
  it
}
= Introduction
#lorem(10)
#pagebreak()

== Sub-Heading
#lorem(8)

=== Sub-Sub-Heading
#lorem(8)

= Discussion Chapter
#lorem(18)
#pagebreak()

== Sub-Heading
#lorem(8)

= Why Do We Need This Chapter
#lorem(18)
= Another Chapter
#lorem(18)
#pagebreak()

== Sub-Heading
#lorem(8)

= Yet Another Chapter
#lorem(18)
= The Second Last Chapter
#lorem(18)
#pagebreak()

== Sub-Heading
#lorem(8)

= The Last Chapter
#lorem(18)
