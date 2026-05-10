#import "lib/style.typ": *

#show: configure

#include "lib/cover-page.typ"
#include "lib/disclaimer.typ"

#show: configure-content

#include "lib/outline.typ"
#include "content/1-introduction.typ"
#include "content/2-history.typ"
#include "content/3-interpretations.typ"
#include "content/4-evaluating-interpretations.typ"
#include "content/5-conclusion.typ"

#show: configure-appendix

#bibliography("bibliography.bib", full: true)