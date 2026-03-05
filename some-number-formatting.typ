#let add_commas(n) = {
  let s = str(n)
  let result = ""
  let len = s.len()
  for i in range(len) {
    if i > 0 and calc.rem(len - i, 3) == 0 {
      result += ","
    }
    result += s.at(i)
  }
  result
}


#let pad_zeros(n, width) = {
  let s = str(n)
  if s.len() < width {
    return "0" * (width - s.len()) + s
  }
  return s
}

#let format_dollars(amount) = {
  let amount = amount * 100 // convert to cents
  let dollars = calc.floor(amount / 100)
  let cents = calc.round(((amount / 100) - dollars) * 100)
  let formatted = add_commas(dollars)
  return "$" + formatted + "." + pad_zeros(calc.round(cents), 2)
}

1