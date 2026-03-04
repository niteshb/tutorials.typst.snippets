// https://typst.app/universe/package/fancy-tiling/
#import "@preview/fancy-tiling:1.0.0": *
#set page(
  height: 7cm,
  width: 7cm,
)

// Diagonal stripes
#rect(fill: diagonal-stripes(stripe-color: blue))

// Checkerboard
#rect(fill: checkerboard(cell-color: red, background-color: white))

// Honeycomb
#rect(fill: honeycomb(radius: 4pt, cell-stroke: 0.5pt + orange))

// Isometric cubes
#rect(fill: isocube(
  radius: 15pt,
  color-top: blue.lighten(50%),
  color-left: blue,
  color-right: blue.darken(30%),
))
//#pagebreak()
Diagonal Stripes
#rect(
  width: 150pt, height: 40pt,
  fill: diagonal-stripes(
    size: 8pt,
    angle: 60deg,
    stripe-color: navy,
    thickness-ratio: 40%,
  ),
)
#pagebreak()
Orthogonal Stripes
#rect(
  width: 100pt, height: 100pt,
  fill: orthogonal-stripes(
    size: 10pt,
    orientation: "horizontal",
    thickness-ratio: 60%,
    stripe-color: red,
  ),
)

Checkerboard
#rect(
  width: 100pt, height: 100pt,
  fill: checkerboard(
    width: 20pt, height: 20pt,
    cell-color: yellow,
    background-color: lime,
  ),
)
Honeycomb
#rect(
  width: 100pt, height: 100pt,
  fill: honeycomb(
    radius: 12pt,
    orientation: "pointy",
    cell-stroke: 2pt + purple,
  ),
)
Honeycomb with Content
#rect(
  width: 100pt, height: 100pt,
  fill: honeycomb-content(
    //cell-stroke: 2pt + purple,
    radius: 15pt,
    content: emoji.bee,
  ),
)
