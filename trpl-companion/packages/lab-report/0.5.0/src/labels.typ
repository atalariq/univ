// Default labels and label merging.

#let default-labels = (
  cover-title: "LAB REPORT",
  meeting: "Meeting",
  prepared-by: "Prepared by:",
  name: "Name",
  id: "Student ID",
  class: "Class",
  lecturer: "Lecturer",
  toc: "Table of Contents",
  tof: "List of Figures",
  tot: "List of Tables",
  figure: "Figure",
  table: "Table",
  code: "Code",
  bibliography: "Bibliography",
  appendix: "Appendix",
)

#let _labels(labels) = default-labels + labels
