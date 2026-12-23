# XML Lab: CSIT248, Module V (XML)

Student: Laziza

| File | Exercise | Purpose |
|---|---|---|
| exercise1_broken.xml | 1 | Original file with the 5 errors |
| students.xml | 1, 3, 5, 6 | Corrected, valid data (5 students) |
| scratch.xml | 2 | Attributes, entities and CDATA |
| students.dtd | 3 | External DTD |
| students.css, students_css_demo.xml | 4 | CSS display |
| students.xsl, out.html | 5 | XSLT table (sorted, with Result column) |
| ANSWERS.md | all | Written answers |

Check: `xmllint --noout --valid students.xml` and `xsltproc students.xsl students.xml > out.html`
