#set heading(numbering: "1.")
#show heading: it => {
  // Display the default heading content
  it.body
  // If the heading has a label, append it in parentheses
  if it.has("label") {
    h(0.5em) // Add a small horizontal space
    text([Label: (#str(it.label))], size:0.7em, color.luma(80%)) // Convert label to string and display
  }
}

= My Labeled Heading $a=b$ <vylabel-1>

In @vylabel-2 we will see. #lorem(40)

== My Labeled Heading <vylabel-2>

In @vylabel-1 we saw. #lorem(50)
