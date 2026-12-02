# A UTF-8 string object: ask for information, take parts, and change it with transform methods that return the object, so calls can be chained (`new UnicodeString("Éa").toNFD().toUpper().value()`)
class UnicodeString

	# The UTF-8 text (transform methods change it and return self, so calls can be chained)
	cText = ""

	# Create the object with a UTF-8 string
	func init cValue
		setValue(cValue)
		return self

	# Replace the text (raises an error if the value is not a string)
	func setValue cValue
		if ! isString(cValue)
			raise(UNICODE_ERRORPREFIX + "UnicodeString expects a string")
		ok
		cText = cValue
		return self

	# The text as a Ring string
	func value
		return cText

	# Information

	# The number of bytes
	func byteCount
		return len(cText)

	# The number of Unicode codepoints
	func codepointCount
		return utf8proc_length(cText)

	# The number of user-perceived characters (grapheme clusters)
	func graphemeCount
		return utf8proc_graphemecount(cText)

	# The display width in terminal columns (wide characters and emoji use 2, marks use 0)
	func width
		return unicodeWidth(cText)

	# True if the text is valid UTF-8
	func isValid
		return utf8proc_isvalid(cText)

	# True if the text is empty
	func isEmpty
		return cText = ""

	# True if the text is already in the form (`"NFC"`, `"NFD"`, `"NFKC"` or `"NFKD"`)
	func isNormalized cForm
		return unicodeIsNormalized(cText, cForm)

	# True if the texts are equal after NFC normalization
	func equals cOther
		return unicodeEqual(cText, cOther)

	# True if the texts are equal after case folding
	func equalsIgnoreCase cOther
		return unicodeEqualIgnoreCase(cText, cOther)

	# Parts

	# A list of the grapheme clusters
	func graphemes
		return utf8proc_graphemes(cText)

	# A list of the codepoints as numbers
	func codepoints
		return utf8proc_codepoints(cText)

	# The grapheme cluster at position nIndex
	func graphemeAt nIndex
		return unicodeSubStr(cText, nIndex, 1)

	# nCount graphemes starting from grapheme nStart
	func subString nStart, nCount
		return unicodeSubStr(cText, nStart, nCount)

	# The codepoints as text (`"U+0041 U+00E9"`)
	func toHex
		return unicodeToHex(cText)

	# A list of the words
	func words
		return utf8proc_words(cText)

	# The number of words
	func wordCount
		return len(utf8proc_words(cText))

	# Break the text into lines that fit in nWidth columns
	func wrap nWidth
		return utf8proc_wrap(cText, nWidth)

	# True if the text contains cQuery
	func contains cQuery
		return unicodeSearch(cText, cQuery)

	# Compare with another string: `-1`, `0` or `1`
	func compare cOther
		return unicodeCompare(cText, cOther)

	# The position of cSubStr in the text
	func findText cSubStr
		return utf8proc_find(cText, cSubStr)

	# Find and count the Arabic codepoints
	func hasArabic
		return unicodeHasArabic(cText)

	# A description of the text: sizes and, for each character, its codepoints, category, script, width and bytes
	func info
		return unicodeInfo(cText)

	# Transformations (return self)

	# Normalize to NFC (composed form), and return the object
	func toNFC
		cText = utf8proc_NFC(cText)
		return self

	# Normalize to NFD (decomposed form), and return the object
	func toNFD
		cText = utf8proc_NFD(cText)
		return self

	# Normalize to NFKC (composed compatibility form), and return the object
	func toNFKC
		cText = utf8proc_NFKC(cText)
		return self

	# Normalize to NFKD (decomposed compatibility form), and return the object
	func toNFKD
		cText = utf8proc_NFKD(cText)
		return self

	# Convert to upper case, and return the object
	func toUpper
		cText = utf8proc_upperstring(cText)
		return self

	# Convert to lower case, and return the object
	func toLower
		cText = utf8proc_lowerstring(cText)
		return self

	# Convert to title case, and return the object
	func toTitle
		cText = utf8proc_titlestring(cText)
		return self

	# Apply case folding for comparisons (`"Straße"` becomes `"strasse"`), and return the object
	func toCaseFold
		cText = unicodeCaseFold(cText)
		return self

	# Reverse the order of the grapheme clusters, and return the object
	func toReversed
		cText = unicodeReverse(cText)
		return self

	# Make a slug: lower case words without marks joined by `-`, and return the object
	func toSlug
		cText = unicodeSlug(cText)
		return self

	# Remove accents and other marks, and return the object
	func stripMarks
		cText = unicodeStripMarks(cText)
		return self

	# Remove control characters (new lines and tabs become spaces), and return the object
	func stripControls
		cText = unicodeStripControls(cText)
		return self

	# Replace each invalid byte with U+FFFD, and return the object
	func fixInvalid
		cText = unicodeFixInvalid(cText)
		return self

	# Remove the spaces at the start and the end, and return the object
	func trimSpaces
		cText = utf8proc_trim(cText)
		return self

	# Replace every cOld with cNew, and return the object
	func replaceText cOld, cNew
		cText = utf8proc_replace(cText, cOld, cNew)
		return self

	# Normalize Arabic text: ligatures become letters, Tashkeel and Tatweel are removed and the Alef forms are unified, and return the object
	func arabicNormalize
		cText = unicodeArabicNormalize(cText)
		return self

	# Remove the Arabic diacritics (Tashkeel), and return the object
	func arabicStripTashkeel
		cText = unicodeArabicStripTashkeel(cText)
		return self

	# Convert the digits to Arabic-Indic digits, and return the object
	func toArabicDigits
		cText = unicodeArabicDigits(cText)
		return self

	# Convert Arabic-Indic digits to ASCII digits, and return the object
	func toAsciiDigits
		cText = utf8proc_asciidigits(cText)
		return self

	# Replace Arabic letters with their joined presentation forms, and return the object
	func arabicShape
		cText = utf8proc_arabicshape(cText)
		return self

	# Shape and reorder the text to visual order, ready to draw in a game engine, and return the object
	func arabicVisual
		cText = unicodeArabicVisual(cText)
		return self

	# Shape and reorder for Windows Terminal, avoiding the false Lam-Alef ligatures, and return the object
	func arabicConsole
		cText = unicodeArabicConsole(cText)
		return self

	# Reorder each line to visual order (the direction comes from its first strong character), and return the object
	func bidiVisual
		cText = unicodeBidiVisual(cText)
		return self

	# Keep the leading characters that fit in nWidth columns, and return the object
	func truncate nWidth
		cText = unicodeTruncate(cText, nWidth)
		return self

	# Add spaces after the text to reach nWidth columns, and return the object
	func padRight nWidth
		cText = unicodePadRight(cText, nWidth)
		return self

	# Add spaces before the text to reach nWidth columns, and return the object
	func padLeft nWidth
		cText = unicodePadLeft(cText, nWidth)
		return self

	# Add spaces on both sides to reach nWidth columns, and return the object
	func center nWidth
		cText = unicodeCenter(cText, nWidth)
		return self
