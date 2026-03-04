#numbering("1 of 1", 2, 3, 4, 5, 6, )\
#numbering((..args) => {
      []
    }, 
    2, 3, 4, 5, 6,
  )\
#numbering("1.1)", 1, 2, 3) \
#numbering("1.a.i", 1, 2)  \
#numbering("I - 1", 12, 2) \
#numbering(
  (..nums) => nums
    .pos()
    .map(str)
    .join(".") + ")",
  1, 5, 8,
)\
