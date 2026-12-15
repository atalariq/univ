// Compact academic cover. `logo` must be content; `institution` is an array
// of strings.

#import "labels.typ": _labels

#let cover(
  author: none,
  id: none,
  class: none,
  course: none,
  course-code: none,
  lecturer: none,
  meeting: none,
  title: none,
  logo: none,
  institution: (),
  year: none,
  labels: (:),
) = {
  let labels = _labels(labels)
  page(header: none, footer: none, numbering: none)[
    #set align(center)
    #upper(
      text(size: 1.25em, weight: "bold")[
        #labels.cover-title #linebreak()
        #if course != none { [#course #linebreak()] }
        #if meeting != none { [#labels.meeting #meeting #linebreak()] }
        #title
      ],
    )

    #v(1fr)

    #if logo != none { logo }

    #v(1fr)

    #labels.prepared-by
    #table(
      columns: 3,
      align: left,
      stroke: none,
      [#labels.name], [:], [#author],
      [#labels.id], [:], [#id],
      [#labels.class], [:], [#if course-code != none { course-code + " - " + class } else { class }],
      [#labels.lecturer], [:], [#lecturer],
    )

    #v(1fr)

    #text(weight: "bold")[
      #for line in institution {
        [#upper(line) #linebreak()]
      }
      #if year != none { [#year] }
    ]
  ]

  counter(page).update(1)
}
