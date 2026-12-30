#let p = yaml("/data/profile.yaml")

#set document(
  title: p.name + " — CV",
  author: p.name,
)

#set page(
  paper: "us-letter",
  margin: (x: 0.58in, y: 0.52in),
)

#set text(
  font: ("Libertinus Serif", "New Computer Modern"),
  size: 9.5pt,
  fill: rgb("#18181b"),
)

#set par(
  leading: 0.52em,
  spacing: 0.45em,
)

#show link: it => text(fill: rgb("#0f4c81"), it)
#show heading: set block(sticky: true)

#let section-heading(title) = {
  v(0.55em)
  block(sticky: true, below: 0.35em)[
    #text(size: 10.5pt, weight: "bold", tracking: 0.04em, upper(title))
    #v(-0.55em)
    #line(length: 100%, stroke: 0.6pt + rgb("#3f3f46"))
  ]
}

#let entry-header(left-title, left-sub, right-top, right-bottom) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    align(left)[
      #text(weight: "bold")[#left-title]
      #if left-sub != "" [
        \ #text(style: "italic", fill: rgb("#3f3f46"))[#left-sub]
      ]
    ],
    align(right)[
      #text(size: 9pt, fill: rgb("#3f3f46"))[#right-top]
      #if right-bottom != "" [
        \ #text(size: 8.8pt, style: "italic", fill: rgb("#52525b"))[#right-bottom]
      ]
    ],
  )
}

// Header
#align(center)[
  #text(size: 18pt, weight: "bold")[#upper(p.name)]
  #v(-0.25em)
  #text(size: 9.8pt, fill: rgb("#3f3f46"))[#p.headline #h(0.4em) · #h(0.4em) #p.location]
  #v(-0.2em)
  #text(size: 9.2pt)[
    #link("mailto:" + p.email)[#p.email]
    #h(0.5em) | #h(0.5em)
    #link(p.website)[ndyashas.github.io]
    #h(0.5em) | #h(0.5em)
    #link(p.github)[github.com/#p.github_handle]
    #h(0.5em) | #h(0.5em)
    #link(p.linkedin)[linkedin.com/#p.linkedin_handle]
  ]
]

#v(0.15em)
#text(size: 9.2pt, fill: rgb("#27272a"))[#p.summary]

// Experience
#section-heading("Experience")
#for item in p.experience [
  #block(breakable: false, below: 0.55em)[
    #entry-header(item.company, item.role, item.dates, item.location)
    #if item.bullets.len() > 0 [
      #v(-0.2em)
      #set list(indent: 0.8em, body-indent: 0.45em, spacing: 0.25em)
      #for b in item.bullets [
        - #text(size: 9.1pt)[#b]
      ]
    ]
  ]
]

// Education
#section-heading("Education")
#for edu in p.education [
  #block(breakable: false, below: 0.5em)[
    #entry-header(edu.school, edu.degree, edu.dates, edu.location)
    #if edu.details.len() > 0 [
      #v(-0.2em)
      #set list(indent: 0.8em, body-indent: 0.45em, spacing: 0.22em)
      #for d in edu.details [
        - #text(size: 9.1pt)[#d]
      ]
    ]
  ]
]

// Publications
#section-heading("Publications")
#set list(indent: 0.8em, body-indent: 0.45em, spacing: 0.3em)
#for pub in p.publications [
  - #text(size: 9.1pt)[
      "#emph(pub.title)." #pub.authors. #emph(pub.venue).
      #if "note" in pub and pub.note != "" [#strong(pub.note).]
    ]
]

// Patents
#section-heading("Patents")
#for pat in p.patents [
  - #text(size: 9.1pt)[
      "#emph(pat.title)" (#pat.number). #strong[Inventors:] #pat.inventors.
    ]
]

// Selected Projects
#section-heading("Selected Projects")
#for proj in p.projects [
  #block(breakable: false, below: 0.45em)[
    #grid(
      columns: (1fr, auto),
      column-gutter: 1em,
      align(left)[
        #if "github" in proj and proj.github != "" [
          #link(proj.github)[#text(weight: "bold")[#proj.name]]
        ] else [
          #text(weight: "bold")[#proj.name]
        ]
      ],
      align(right)[
        #if "tech" in proj and proj.tech != "" [
          #text(size: 8.8pt, style: "italic", fill: rgb("#52525b"))[#proj.tech]
        ]
      ],
    )
    #if proj.bullets.len() > 0 [
      #v(-0.2em)
      #for b in proj.bullets [
        - #text(size: 9.1pt)[#b]
      ]
    ]
  ]
]

// Skills & Honors
#section-heading("Skills, Honors & Certifications")
#text(size: 9.1pt)[#strong[Skills:] #p.skills.join(" · ")]
#v(0.15em)
#text(size: 9.1pt)[#strong[Honors:]]
#v(-0.2em)
#for h-item in p.honors [
  - #text(size: 9.1pt)[#h-item]
]
#v(0.15em)
#text(size: 9.1pt)[#strong[Certifications:] #p.certifications.join(" · ")]
