#import "@vy/doc-structure-tools:0.1.0": *
#show heading: it => {
  block(width: 100%, repeat[.])
  it
}

#show par: it => {
  paragraph-debugging-info(it)
  it
}

// Sample usage:
== 1st Heading
This is the 1st para. It does not start with a label.

This is the 2nd para. It also does not start with a label.

<my-label> This 3rd para starts with a label.

<my-label> This 4th para starts and ends with a label. <my-label-2>Some more text followed by another label <my-label-3>

The 4th para.

== 2nd Heading
This is the 1st para.

== 3rd Heading
This is the 1st para . // Simply adding a space before the fullstop created 3 children.

== Quering the label
#context{
  let ml = query(<my-label>)
  [Query Length: #ml.len()\ 
  Query Item 1: #ml.at(0) \
  Query Item 2: #ml.at(1) \
  ]
}
