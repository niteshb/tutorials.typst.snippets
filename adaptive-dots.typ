#import "@preview/adaptive-dots:0.1.0": adaptive-dots, ldots, cdots
#set page(
  height: 7cm,
  width: 7cm,
)

// Baseline dots (with commas)
$a_1, a_2, ..., a_n$\
#show: adaptive-dots
// Baseline adaptive dots (with commas) (RENDERS SAME)
$a_1, a_2, ..., a_n$

// Centered dots (with multiplication or addition)
$1 + 2 + ... + n$ \ // automatically centered
$1 dot.c ... dot.c n$

// Force baseline dots even with + operators
$1 + 2 + ldots + n$

// Force centered dots even with commas
$a, b, cdots, z$
