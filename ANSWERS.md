# Written answers

## Exercise 1: 5 errors (file `exercise1_broken.xml`)
| # | Line | Rule broken |
|---|---|---|
| 1 | 2 | Attribute values must be quoted: `name=CSIT248` -> `name="CSIT248"` |
| 2 | 3 | Tags are case-sensitive: `<Name>` does not match `</name>` |
| 3 | 4 | Every element must be closed: `<marks>` is closed by `</student>` |
| 4 | 5 | Elements must nest properly: `<city>` opened inside `<name>` but closed after it |
| 5 | 8 | Only one root element: second `<class>` after `</class>` |

## Exercise 2 (`scratch.xml`)
- Asha as an empty element: `<student roll="r1" name="Asha" ... email="..."/>`.
- A second `email` attribute is an error: an attribute name can appear only once per tag.
- Child elements solve it, because elements can repeat: two `<email>` children.
- Entities and CDATA both display `marks < 40 & city = "Bukhara"`.

## Exercise 3
DTD blanks: `student+`, `email?`, `ID`, `#REQUIRED`.

| Change | Well-formed? | Valid? | Error |
|---|---|---|---|
| a. Ravi's city before name | yes | no | children must be in order (name, city, marks, email?) |
| b. Delete Timur's roll | yes | no | required attribute roll is missing |
| c. Ravi's roll = r1 | yes | no | ID r1 already used |
| d. Dilnoza's roll = 3 | yes | no | ID cannot start with a digit |
| e. Two emails for Ravi | yes | no | email? allows at most one |
| f. Timur's marks = abc | yes | yes | no error, DTD has no data types |
| g. Delete `</marks>` | no | no | marks must be closed by `</marks>` |

Making change e valid: replace the character `?` with `*` in `email?` (it becomes `email*`).

## Exercise 4 (CSS)
Done: each student on its own line, name bold, marks crimson.
Not possible with CSS only: showing the roll attribute value as data, sorting by marks, adding a real column heading. CSS only styles existing elements; it cannot reorder or create content.

## Exercise 5 (XSLT)
- Blanks: `match="/"`, `select="class/student"`, `select="marks"`.
- `value-of` on `class/student/name` shows **1 name** (Asha, the first). `for-each` repeats for all.
- `@roll` shows the roll attribute. Without `@`, it looks for a child element `roll`, finds none and shows nothing.
- Text sort puts **100 first** (compares character by character: "100" < "35"). With `data-type="number" order="descending"`: Dilnoza 100, Asha 82, Timur 48, Ravi 35.
- `xsl:if`: Dilnoza (T) and Asha (T).
- `xsl:choose` Result: Distinction, Distinction, Pass, Fail.
- Swapping the `when`s: the `>= 40` test runs first and matches 100 and 82, so Dilnoza and Asha show **Pass** instead of Distinction. Order matters because choose stops at the first match.

## Exercise 6
Predictions for Laziza (r5, Tashkent, 75, no email):
- Still valid: yes (roll is unique, email is optional).
- Row position: 3rd, after Dilnoza 100 and Asha 82 (sorted by marks), before Timur 48.
- Result: Distinction (75 >= 75). Also shows (T).

Checks confirmed. DTD and XSL did not need changes: they describe structure and rules, not the data, so new data following the same structure works.
