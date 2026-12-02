---
title: Getting started
lead: Install the package and write the first program.
---

## Install

Install the package with **RingPM**, the Ring package manager, in one step:

```bash
ringpm install ringutf8proc from ringpackages
```

## Screen shot

![Screen Shot 1](img/ringutf8proc_shot1.png)


```ring
load "utf8proclib.ring"

func main
	unicodeSetupConsole()           # Use UTF-8 in the Windows console

	# Normalization and comparison
	? unicodeEqual("Café", "Cafe" + unicodeChar(0x301))   # 1
	? unicodeEqualIgnoreCase("STRASSE", "straße")          # 1

	# Case mapping
	? unicodeUpper("élan vital")                           # ÉLAN VITAL
	? unicodeTitle("москва")                               # Москва

	# Grapheme clusters
	cText = "👨‍👩‍👧🇪🇬é"
	? len(cText)                                           # 28 bytes
	? unicodeLength(cText)                                 # 8 codepoints
	? unicodeGraphemeCount(cText)                          # 3 characters
	? unicodeReverse("abc🇪🇬")                              # 🇪🇬cba

	# Display width
	? unicodePadRight("日本語", 10) + "|"                   # 日本語    |

	# Text cleanup
	? unicodeStripMarks("Crème Brûlée")                    # Creme Brulee
	? unicodeSlug("Crème Brûlée — Recipe #1")              # creme-brulee-recipe-1

	# The UnicodeString class
	oText = new UnicodeString("Crème Brûlée")
	? oText.stripMarks().toUpper().value()                 # CREME BRULEE
```

Put the program code inside `func main` (as in the samples): the library functions use local variables such as `x` and `nCount`, and in Ring a function that assigns to a name that exists as a global variable changes the global variable.

---

