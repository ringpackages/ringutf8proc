# Library Information

# Unicode version (`"18.0.0"`)
func unicodeVersion
	return utf8proc_unicode_version()

# utf8proc version (`"2.12.0"`)
func unicodeLibVersion
	return utf8proc_version()

# Switch the Windows console to UTF-8 (code page 65001); does nothing on other systems
func unicodeSetupConsole
	# The Windows console shows UTF-8 output correctly after switching to code page 65001
	if isWindows()
		system("chcp 65001 > nul")
	ok

# Before printing visual order: UTF-8 on Windows; on other systems `ESC[8l` asks terminals that reorder right-to-left text (like VTE) to keep the visual order
func unicodeSetupVisualConsole
	# Before printing text in visual order (from unicodeArabicVisual() or unicodeBidiVisual()):
	# Windows: use UTF-8 (Windows Terminal doesn't reorder right-to-left text, so visual order is needed)
	# Other systems: ESC[8l asks terminals that reorder right-to-left text (like VTE) to keep the visual order
	if isWindows()
		system("chcp 65001 > nul")
	else
		see char(27) + "[8l"
	ok

# Validation

# True if the string is valid UTF-8
func unicodeIsValid cStr
	return utf8proc_isvalid(cStr)

# Replace each invalid byte with U+FFFD
func unicodeFixInvalid cStr
	return utf8proc_replaceinvalid(cStr)

# Normalization

# Canonical composition (the usual form for storing text)
func unicodeNFC cStr
	return utf8proc_NFC(cStr)

# Canonical decomposition
func unicodeNFD cStr
	return utf8proc_NFD(cStr)

# Compatibility composition (`"ﬁ"` → `"fi"`, `"①"` → `"1"`, full width → ASCII)
func unicodeNFKC cStr
	return utf8proc_NFKC(cStr)

# Compatibility decomposition
func unicodeNFKD cStr
	return utf8proc_NFKD(cStr)

# NFKC + case folding + removing ignorable characters (for identifiers and search keys)
func unicodeNFKCCaseFold cStr
	return utf8proc_NFKC_Casefold(cStr)

# Normalize using `UNICODE_NFC`, `UNICODE_NFD`, `UNICODE_NFKC`, `UNICODE_NFKD` or `UNICODE_NFKC_CASEFOLD`
func unicodeNormalize cStr, cForm
	switch upper(cForm)
		on UNICODE_NFC
			return utf8proc_NFC(cStr)
		on UNICODE_NFD
			return utf8proc_NFD(cStr)
		on UNICODE_NFKC
			return utf8proc_NFKC(cStr)
		on UNICODE_NFKD
			return utf8proc_NFKD(cStr)
		on UNICODE_NFKC_CASEFOLD
			return utf8proc_NFKC_Casefold(cStr)
	off
	raise(UNICODE_ERRORPREFIX + "Unknown normalization form: " + cForm)

# True if the string is already in the form
func unicodeIsNormalized cStr, cForm
	return unicodeNormalize(cStr, cForm) = cStr

# Case Mapping and Comparison

# Upper case (one codepoint to one codepoint, so `"ß"` becomes `"ẞ"`)
func unicodeUpper cStr
	return utf8proc_upperstring(cStr)

# Lower case
func unicodeLower cStr
	return utf8proc_lowerstring(cStr)

# First letter of each word in title case, the other letters in lower case
func unicodeTitle cStr
	return utf8proc_titlestring(cStr)

# Case folding for comparisons (`"Straße"` → `"strasse"`)
func unicodeCaseFold cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_CASEFOLD)

# True if the strings are equal after NFC
func unicodeEqual cStr1, cStr2
	return utf8proc_NFC(cStr1) = utf8proc_NFC(cStr2)

# True if the strings are equal after NFKC_Casefold
func unicodeEqualIgnoreCase cStr1, cStr2
	return utf8proc_NFKC_Casefold(cStr1) = utf8proc_NFKC_Casefold(cStr2)

# Text Cleanup

# Remove accents and other marks (`"naïve"` → `"naive"`, Arabic Tashkeel)
func unicodeStripMarks cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_STRIPMARK)

# Remove control characters; new lines and tabs become spaces
func unicodeStripControls cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_STRIPCC)

# Remove default ignorable characters (soft hyphen, zero width space, ...)
func unicodeRemoveIgnorable cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_IGNORE)

# Replace similar characters by ASCII (dashes → `-`, single quotes → `'`, ...)
func unicodeLump cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_LUMP)

# Lower case words without marks joined by `-` (apostrophes are removed: `Don't` → `dont`)
func unicodeSlug cStr
	cSimple = utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_COMPAT |
			UTF8PROC_CASEFOLD | UTF8PROC_STRIPMARK | UTF8PROC_LUMP | UTF8PROC_IGNORE)
	# Apostrophes are removed, so "Don't" becomes "dont"
	aWords = utf8proc_words(substr(cSimple, "'", ""))
	cSlug = ""
	nCount = len(aWords)
	for x = 1 to nCount
		if x > 1
			cSlug += UNICODE_SLUGSEPARATOR
		ok
		cSlug += aWords[x]
	next
	return cSlug

# Trim, Find and Replace (by grapheme clusters, safe for strings that contain char(0))

# Remove white space from both ends: all the space separators (like U+3000 and U+00A0), tabs and line breaks (Ring `trim()` removes ASCII spaces only)
func unicodeTrim cStr
	return utf8proc_trim(cStr)

# Remove white space from the start or from the end
func unicodeTrimLeft cStr
	return utf8proc_trimleft(cStr)

# Remove the Unicode white space from the end of the string
func unicodeTrimRight cStr
	return utf8proc_trimright(cStr)

# Position of the first match counted in characters (from 1), or 0
func unicodeFind cStr, cSubStr
	return utf8proc_find(cStr, cSubStr)

# Replace all the matches
func unicodeReplace cStr, cOld, cNew
	return utf8proc_replace(cStr, cOld, cNew)

# Words and Lines

# List of words (letters, marks and numbers; `don't` and `l'été` are one word)
func unicodeWords cStr
	return utf8proc_words(cStr)

# Number of words
func unicodeWordCount cStr
	return len(utf8proc_words(cStr))

# List of lines of at most `nWidth` columns (breaks at spaces and between East Asian characters, keeps closing punctuation like `。` on the line, splits longer words)
func unicodeWrap cStr, nWidth
	return utf8proc_wrap(cStr, nWidth)

# The wrapped lines joined with `nl`
func unicodeWrapText cStr, nWidth
	aLines = utf8proc_wrap(cStr, nWidth)
	cResult = ""
	nCount = len(aLines)
	for x = 1 to nCount
		if x > 1
			cResult += nl
		ok
		cResult += aLines[x]
	next
	return cResult

# Search and Sorting (ignoring case, accents and width differences)

# The key used for comparisons: NFKC, case folded, without marks and ignorable characters
func unicodeSearchKey cStr
	return utf8proc_map(cStr, UTF8PROC_STABLE | UTF8PROC_COMPOSE | UTF8PROC_COMPAT |
			UTF8PROC_CASEFOLD | UTF8PROC_STRIPMARK | UTF8PROC_IGNORE)

# True if `cQuery` is found in `cStr`
func unicodeSearch cStr, cQuery
	return substr(unicodeSearchKey(cStr), unicodeSearchKey(cQuery)) > 0

# `-1`, `0` or `1`
func unicodeCompare cStr1, cStr2
	return unicodeCompareKeys(unicodeSearchKey(cStr1), unicodeSearchKey(cStr2))

# Compare two search keys (made by unicodeSearchKey()): returns -1, 0 or 1
func unicodeCompareKeys cKey1, cKey2
	nResult = strcmp(cKey1, cKey2)
	if nResult < 0
		return -1
	but nResult > 0
		return 1
	ok
	return 0

# A sorted copy of a list of strings (`banana, Cherry, éclair, zebra`)
func unicodeSort aList
	aKeys = []
	nCount = len(aList)
	for x = 1 to nCount
		aKeys + unicodeSearchKey(aList[x])
	next
	return unicodeSortByKeys(aList, aKeys)

# Sort a list of strings by the keys in a parallel list (a key for each string)
func unicodeSortByKeys aList, aKeys
	aPairs = []
	nCount = len(aList)
	for x = 1 to nCount
		aPairs + [aKeys[x], aList[x]]
	next
	aPairs = sort(aPairs, 1)
	aSorted = []
	for x = 1 to nCount
		aSorted + aPairs[x][2]
	next
	return aSorted

# Length and Display Width

# Number of codepoints
func unicodeLength cStr
	return utf8proc_length(cStr)

# Number of user-perceived characters
func unicodeGraphemeCount cStr
	return utf8proc_graphemecount(cStr)

# Terminal columns (wide characters and emoji use 2 columns, marks use 0)
func unicodeWidth cStr
	return utf8proc_displaywidth(cStr)

# Columns of one grapheme cluster
func unicodeGraphemeWidth cGrapheme
	return utf8proc_displaywidth(cGrapheme)

# Leading characters that fit in `nWidth` columns
func unicodeTruncate cStr, nWidth
	return utf8proc_truncatewidth(cStr, nWidth)

# Add spaces to reach `nWidth` columns
func unicodePadRight cStr, nWidth
	nSpaces = nWidth - unicodeWidth(cStr)
	if nSpaces <= 0
		return cStr
	ok
	return cStr + copy(" ", nSpaces)

# Add spaces before the string to reach the display width nWidth
func unicodePadLeft cStr, nWidth
	nSpaces = nWidth - unicodeWidth(cStr)
	if nSpaces <= 0
		return cStr
	ok
	return copy(" ", nSpaces) + cStr

# Add spaces on both sides of the string to reach the display width nWidth
func unicodeCenter cStr, nWidth
	nSpaces = nWidth - unicodeWidth(cStr)
	if nSpaces <= 0
		return cStr
	ok
	nLeft = floor(nSpaces / 2)
	return copy(" ", nLeft) + cStr + copy(" ", nSpaces - nLeft)

# Grapheme Clusters (user-perceived characters)

# List of the grapheme clusters
func unicodeGraphemes cStr
	return utf8proc_graphemes(cStr)

# `nCount` characters starting from character `nStart`
func unicodeSubStr cStr, nStart, nCount
	aGraphemes = utf8proc_graphemes(cStr)
	nTotal = len(aGraphemes)
	if nStart < 1
		nStart = 1
	ok
	nEnd = nStart + nCount - 1
	if nEnd > nTotal
		nEnd = nTotal
	ok
	cResult = ""
	for x = nStart to nEnd
		cResult += aGraphemes[x]
	next
	return cResult

# First or last characters
func unicodeLeft cStr, nCount
	return unicodeSubStr(cStr, 1, nCount)

# The last nCount characters (grapheme clusters) of the string
func unicodeRight cStr, nCount
	nTotal = utf8proc_graphemecount(cStr)
	if nCount > nTotal
		nCount = nTotal
	ok
	return unicodeSubStr(cStr, nTotal - nCount + 1, nCount)

# Reverse the characters (keeps emoji and accents intact)
func unicodeReverse cStr
	aGraphemes = utf8proc_graphemes(cStr)
	cResult = ""
	for x = len(aGraphemes) to 1 step -1
		cResult += aGraphemes[x]
	next
	return cResult

# Character Mapping

# Replace characters using `[nFrom, vTo]` pairs: `vTo` is a codepoint, `-1` (remove) or a string
func unicodeMapChars cStr, aPairs
	# aPairs: [nFrom, vTo] where vTo is a codepoint, -1 (remove) or a string
	return utf8proc_mapchars(cStr, aPairs)

# Number of codepoints inside the `[nFirst, nLast]` ranges
func unicodeCountInRanges cStr, aRanges
	return utf8proc_countranges(cStr, aRanges)

# Digits (decimal digits of all the scripts)

# Value of a decimal digit of any script, or -1
func unicodeDigitValue vChar
	return utf8proc_digitvalue(unicodeCodeOf(vChar))

# Decimal digits of all the scripts → `0123456789` (`"٢٠٢٦"` → `"2026"`)
func unicodeAsciiDigits cStr
	return utf8proc_asciidigits(cStr)

# Digits → Arabic-Indic digits `٠١٢٣٤٥٦٧٨٩`
func unicodeArabicDigits cStr
	return unicodeDigitsFrom(cStr, UNICODE_ARABICZERO)

# Digits → Extended Arabic-Indic digits `۰۱۲۳۴۵۶۷۸۹` (Persian and Urdu)
func unicodePersianDigits cStr
	return unicodeDigitsFrom(cStr, UNICODE_PERSIANZERO)

# Convert the digits of any script to the digits that start from the codepoint nZero
func unicodeDigitsFrom cStr, nZero
	# Convert the digits of any script to the digits that start from the codepoint nZero
	aPairs = []
	for nDigit = 0 to 9
		aPairs + [ascii("0") + nDigit, nZero + nDigit]
	next
	return utf8proc_mapchars(utf8proc_asciidigits(cStr), aPairs)

# Arabic Text

# True for the characters of the Arabic Unicode blocks
func unicodeIsArabic vChar
	nCode = unicodeCodeOf(vChar)
	nCount = len(UNICODE_ARABICRANGES)
	for x = 1 to nCount
		if nCode >= UNICODE_ARABICRANGES[x][1] and nCode <= UNICODE_ARABICRANGES[x][2]
			return True
		ok
	next
	return False

# Find and count the Arabic codepoints
func unicodeHasArabic cStr
	return utf8proc_countranges(cStr, UNICODE_ARABICRANGES) > 0

# The number of Arabic characters in the string
func unicodeArabicCharCount cStr
	return utf8proc_countranges(cStr, UNICODE_ARABICRANGES)

# The table used to remove Tashkeel (built from the Unicode data: the nonspacing marks of the Arabic blocks)
func unicodeArabicTashkeelPairs
	# The Tashkeel (diacritics, including the Quranic marks) are the nonspacing marks of the Arabic blocks
	if len(aUnicodeArabicTashkeelPairs) = 0
		nCount = len(UNICODE_ARABICRANGES)
		for x = 1 to nCount
			for nCode = UNICODE_ARABICRANGES[x][1] to UNICODE_ARABICRANGES[x][2]
				if utf8proc_category(nCode) = UTF8PROC_CATEGORY_MN
					aUnicodeArabicTashkeelPairs + [nCode, -1]
				ok
			next
		next
	ok
	return aUnicodeArabicTashkeelPairs

# The table used by unicodeArabicNormalize() (Tashkeel, Tatweel and the Alef forms)
func unicodeArabicNormalizePairs
	if len(aUnicodeArabicNormalizePairs) = 0
		aTashkeel = unicodeArabicTashkeelPairs()
		nCount = len(aTashkeel)
		for x = 1 to nCount
			aUnicodeArabicNormalizePairs + aTashkeel[x]
		next
		aUnicodeArabicNormalizePairs + [UNICODE_ARABICTATWEEL, -1]
		nCount = len(UNICODE_ARABICALEFPAIRS)
		for x = 1 to nCount
			aUnicodeArabicNormalizePairs + UNICODE_ARABICALEFPAIRS[x]
		next
	ok
	return aUnicodeArabicNormalizePairs

# Remove the Arabic diacritics and Quranic marks (`"الْعِلْمُ"` → `"العلم"`); keeps the Hamza and Madda letters (`أ`, `إ`, `آ`) and the marks of other scripts
func unicodeArabicStripTashkeel cStr
	# NFC keeps the Hamza and the Madda in the letters (like U+0623 and U+0622)
	# NFC again after removing the marks: a removed mark could separate characters that compose
	return utf8proc_NFC(utf8proc_mapchars(utf8proc_NFC(cStr), unicodeArabicTashkeelPairs()))

# True if the text contains Tashkeel
func unicodeArabicHasTashkeel cStr
	cComposed = utf8proc_NFC(cStr)
	return utf8proc_mapchars(cComposed, unicodeArabicTashkeelPairs()) != cComposed

# Remove Tatweel (`"كتـــاب"` → `"كتاب"`)
func unicodeArabicRemoveTatweel cStr
	return utf8proc_mapchars(cStr, [[UNICODE_ARABICTATWEEL, -1]])

# `أ`, `إ`, `آ`, `ٱ` become `ا`
func unicodeArabicNormalizeAlef cStr
	return utf8proc_mapchars(utf8proc_NFC(cStr), UNICODE_ARABICALEFPAIRS)

# NFKC (presentation forms and ligatures like `ﻻ` and `ﷲ` become letters), remove Tashkeel and Tatweel, unify the Alef forms
func unicodeArabicNormalize cStr
	# NFKC (presentation forms and ligatures become letters), then remove Tashkeel and Tatweel, then unify the Alef forms
	# NFC at the end: a removed mark could separate characters that compose
	return utf8proc_NFC(utf8proc_mapchars(utf8proc_NFKC(cStr), unicodeArabicNormalizePairs()))

# `unicodeArabicNormalize()`, then `ى` → `ي`, `ة` → `ه`, `ؤ` → `و`, `ئ` → `ي`, digits → ASCII, and `unicodeSearchKey()`
func unicodeArabicSearchKey cStr
	cKey = utf8proc_mapchars(unicodeArabicNormalize(cStr), UNICODE_ARABICSEARCHPAIRS)
	return unicodeSearchKey(utf8proc_asciidigits(cKey))

# True if the query is found, ignoring all these differences (`"المَدْرَسَةِ"` matches `"المدرسه"`)
func unicodeArabicSearch cStr, cQuery
	return substr(unicodeArabicSearchKey(cStr), unicodeArabicSearchKey(cQuery)) > 0

# `-1`, `0` or `1` using the Arabic search keys
func unicodeArabicCompare cStr1, cStr2
	return unicodeCompareKeys(unicodeArabicSearchKey(cStr1), unicodeArabicSearchKey(cStr2))

# A sorted copy in the order of the Arabic alphabet (Hamza forms, Tashkeel and presentation forms don't change the order)
func unicodeArabicSort aList
	aKeys = []
	nCount = len(aList)
	for x = 1 to nCount
		aKeys + unicodeArabicSearchKey(aList[x])
	next
	return unicodeSortByKeys(aList, aKeys)

# Arabic Shaping and Visual Order
# For renderers that don't shape Arabic or reorder right-to-left text:
# Windows Terminal, game engines (RayLib, SDL, Allegro) and simple PDF writers

# Presentation forms (isolated, initial, medial, final) and Lam-Alef ligatures, without reordering (for renderers that reorder but don't shape)
func unicodeArabicShape cStr
	# The letters become presentation forms (isolated, initial, medial, final) and Lam-Alef ligatures
	return utf8proc_arabicshape(cStr)

# `UNICODE_JOIN_NONE`, `UNICODE_JOIN_RIGHT` (like Alef), `UNICODE_JOIN_DUAL` (like Beh), `UNICODE_JOIN_CAUSING` (Tatweel, ZWJ) or `UNICODE_JOIN_TRANSPARENT` (Tashkeel)
func unicodeArabicJoiningType vChar
	return utf8proc_arabicjoiningtype(unicodeCodeOf(vChar))

# The presentation form (`UNICODE_FORM_ISOLATED`, `UNICODE_FORM_FINAL`, `UNICODE_FORM_INITIAL`, `UNICODE_FORM_MEDIAL`), or 0
func unicodeArabicForm vChar, nForm
	# Returns the presentation form, or 0 when the letter doesn't have this form
	return utf8proc_arabicform(unicodeCodeOf(vChar), nForm)

# Reorder each line to visual order; the direction of a line comes from its first strong character
func unicodeBidiVisual cStr
	# The paragraph direction comes from the first strong character of each line
	return utf8proc_bidivisual(cStr, UNICODE_DIRECTION_AUTO)

# Reorder using `UNICODE_DIRECTION_AUTO`, `UNICODE_DIRECTION_LTR` or `UNICODE_DIRECTION_RTL`
func unicodeBidiVisualDirection cStr, nDirection
	return utf8proc_bidivisual(cStr, nDirection)

# Shape, then reorder: ready to draw using a game engine
func unicodeArabicVisual cStr
	# Shape, then reorder: ready to print in Windows Terminal or to draw using a game engine
	return utf8proc_bidivisual(utf8proc_arabicshape(cStr), UNICODE_DIRECTION_AUTO)

# Wrap in logical order, then shape and reorder each line (draw the lines from top to bottom, aligned to the right)
func unicodeArabicVisualWrap cStr, nWidth
	# Wrap in logical order, then shape and reorder each line (lines are drawn from top to bottom)
	aLines = utf8proc_wrap(cStr, nWidth)
	nCount = len(aLines)
	for x = 1 to nCount
		aLines[x] = unicodeArabicVisual(aLines[x])
	next
	return aLines

# For Windows Terminal: shape, reorder, and avoid the false Lam-Alef ligatures that it draws for Alef followed by Lam (like in `"بالعالم"`)
func unicodeArabicConsole cStr
	# For terminals that join the letters but don't reorder right-to-left text (like Windows Terminal):
	# visual order, without the false Lam-Alef ligatures these terminals make from Alef + Lam (like in "al")
	return utf8proc_avoidligatures(unicodeArabicVisual(cStr))

# Wrap, then prepare each line for Windows Terminal (print the lines aligned to the right using `unicodePadLeft()`)
func unicodeArabicConsoleWrap cStr, nWidth
	aLines = unicodeArabicVisualWrap(cStr, nWidth)
	nCount = len(aLines)
	for x = 1 to nCount
		aLines[x] = utf8proc_avoidligatures(aLines[x])
	next
	return aLines

# Codepoints

# List of codepoints
func unicodeCodepoints cStr
	return utf8proc_codepoints(cStr)

# String of a list of codepoints
func unicodeFromCodepoints aCodes
	return utf8proc_fromcodepoints(aCodes)

# String of one codepoint
func unicodeChar nCode
	return utf8proc_encode_char(nCode)

# Codepoint of the first character
func unicodeCode cChar
	aResult = utf8proc_iterate(cChar, 1)
	if aResult[2] <= 0
		raise(UNICODE_ERRORPREFIX + "Expected a valid UTF-8 character")
	ok
	return aResult[1]

# Codepoints as text (`"U+0041 U+00E9"`)
func unicodeToHex cStr
	aCodes = utf8proc_codepoints(cStr)
	cResult = ""
	nCount = len(aCodes)
	for x = 1 to nCount
		if x > 1
			cResult += " "
		ok
		cHex = upper(hex(aCodes[x]))
		if len(cHex) < 4
			cHex = copy("0", 4 - len(cHex)) + cHex
		ok
		cResult += "U+" + cHex
	next
	return cResult

# The UTF-8 bytes in hexadecimal (`"E2 82 AC"`)
func unicodeToHexBytes cStr
	# The UTF-8 bytes in hexadecimal ("E2 82 AC" for the Euro sign)
	cResult = ""
	nCount = len(cStr)
	for x = 1 to nCount
		if x > 1
			cResult += " "
		ok
		cHex = upper(hex(ascii(cStr[x])))
		if len(cHex) < 2
			cHex = "0" + cHex
		ok
		cResult += cHex
	next
	return cResult

# A description: sizes, then each character with its codepoints, category, script, width and bytes (`? unicodeInfo(cStr)`)
func unicodeInfo cStr
	# A description of the string: sizes, then one line for each user-perceived character
	cInfo = "Bytes: " + len(cStr) + "  Valid UTF-8: " + utf8proc_isvalid(cStr)
	if ! utf8proc_isvalid(cStr)
		return cInfo + nl + "Hex bytes: " + unicodeToHexBytes(cStr)
	ok
	cInfo += "  Codepoints: " + utf8proc_length(cStr) + "  Characters: " + utf8proc_graphemecount(cStr) +
		 "  Width: " + utf8proc_displaywidth(cStr)
	aGraphemes = utf8proc_graphemes(cStr)
	nCount = len(aGraphemes)
	for x = 1 to nCount
		cGrapheme = aGraphemes[x]
		nCode = unicodeCode(cGrapheme)
		cInfo += nl + "  " + x + ": " + unicodeToHex(cGrapheme) + "  " + utf8proc_category_string(nCode) + "  " +
			 unicodeCategoryName(nCode) + "  " + unicodeScript(nCode) + "  width " + utf8proc_displaywidth(cGrapheme) +
			 "  bytes " + unicodeToHexBytes(cGrapheme)
	next
	return cInfo

# Character Properties (vChar is a codepoint number or a one character string)

# The script of a letter, mark or digit by Unicode blocks (`"Latin"`, `"Arabic"`, `"Han"`, `"Cyrillic"`, ...); `"Common"` for spaces, punctuation, symbols and ASCII digits
func unicodeScript vChar
	# The script by Unicode blocks (an approximation of the Unicode Script property)
	nCode = unicodeCodeOf(vChar)
	nCategory = utf8proc_category(nCode)
	lLetter = nCategory >= UTF8PROC_CATEGORY_LU and nCategory <= UTF8PROC_CATEGORY_ME
	lDigit = nCode > 0x7F and nCategory >= UTF8PROC_CATEGORY_ND and nCategory <= UTF8PROC_CATEGORY_NO
	if ! ( lLetter or lDigit )
		return UNICODE_SCRIPTCOMMON
	ok
	nCount = len(UNICODE_SCRIPTRANGES)
	for x = 1 to nCount
		if nCode >= UNICODE_SCRIPTRANGES[x][1] and nCode <= UNICODE_SCRIPTRANGES[x][2]
			return UNICODE_SCRIPTRANGES[x][3]
		ok
	next
	if lDigit
		return UNICODE_SCRIPTCOMMON
	ok
	return UNICODE_SCRIPTOTHER

# True for the CJK ideographs (Han)
func unicodeIsCJK vChar
	# CJK ideographs (Han): the unified ideographs, their extensions and the compatibility ideographs
	return unicodeScript(vChar) = "Han"

# True for characters that use two columns
func unicodeIsWide vChar
	return utf8proc_charwidth(unicodeCodeOf(vChar)) = 2


# List of `[key, value]` pairs (category, bidiclass, combiningclass, charwidth, lowercase, uppercase, ...)
func unicodeCharInfo vChar
	return utf8proc_get_property(unicodeCodeOf(vChar))

# Two letter category (`"Lu"`, `"Nd"`, ...)
func unicodeCategory vChar
	return utf8proc_category_string(unicodeCodeOf(vChar))

# Category name (`"Letter, uppercase"`)
func unicodeCategoryName vChar
	return UNICODE_CATEGORYNAMES[utf8proc_category(unicodeCodeOf(vChar)) + 1]

# Bidirectional class name: `"L"`, `"R"`, `"AL"` (Arabic letter), `"AN"` (Arabic number), `"NSM"` (mark), ...
func unicodeBidiClass vChar
	# The bidirectional class name: "L" (left to right), "R", "AL" (Arabic letter), "AN" (Arabic number), "NSM" (mark), ...
	nClass = utf8proc_get_property(unicodeCodeOf(vChar))[:bidiclass]
	if nClass < 1 or nClass > len(UNICODE_BIDICLASSNAMES)
		return ""
	ok
	return UNICODE_BIDICLASSNAMES[nClass]

# True for right-to-left characters (bidi class `R` or `AL`)
func unicodeIsRTL vChar
	nClass = utf8proc_get_property(unicodeCodeOf(vChar))[:bidiclass]
	return nClass = UTF8PROC_BIDI_CLASS_R or nClass = UTF8PROC_BIDI_CLASS_AL

# Display width of a codepoint
func unicodeCharWidth vChar
	return utf8proc_charwidth(unicodeCodeOf(vChar))


# True if the character is a letter (categories Lu to Lo)
func unicodeIsLetter vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_LU, UTF8PROC_CATEGORY_LO)

# True if the character is a mark (combining character: categories Mn to Me)
func unicodeIsMark vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_MN, UTF8PROC_CATEGORY_ME)

# True if the character is a decimal digit (category Nd, of any script)
func unicodeIsDigit vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_ND, UTF8PROC_CATEGORY_ND)

# True if the character is a number (categories Nd to No)
func unicodeIsNumber vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_ND, UTF8PROC_CATEGORY_NO)


# True if the character is a punctuation character (categories Pc to Po)
func unicodeIsPunct vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_PC, UTF8PROC_CATEGORY_PO)

# True if the character is a symbol (categories Sm to So)
func unicodeIsSymbol vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_SM, UTF8PROC_CATEGORY_SO)

# True if the character is white space (tab, line feeds, spaces and the separators)
func unicodeIsSpace vChar
	nCode = unicodeCodeOf(vChar)
	# Tab, line feed, vertical tab, form feed, carriage return and next line
	if (nCode >= 9 and nCode <= 13) or nCode = 0x85
		return True
	ok
	return unicodeInCategory(nCode, UTF8PROC_CATEGORY_ZS, UTF8PROC_CATEGORY_ZP)

# True if the character is a control character (category Cc)
func unicodeIsControl vChar
	return unicodeInCategory(vChar, UTF8PROC_CATEGORY_CC, UTF8PROC_CATEGORY_CC)


# True if the character is an upper case letter
func unicodeIsUpper vChar
	return utf8proc_isupper(unicodeCodeOf(vChar)) = 1

# True if the character is a lower case letter
func unicodeIsLower vChar
	return utf8proc_islower(unicodeCodeOf(vChar)) = 1

# True if the category of the character is from nFirstCategory to nLastCategory (UTF8PROC_CATEGORY_* constants)
func unicodeInCategory vChar, nFirstCategory, nLastCategory
	nCategory = utf8proc_category(unicodeCodeOf(vChar))
	return nCategory >= nFirstCategory and nCategory <= nLastCategory

# The codepoint of a character: vChar can be a codepoint number or a one character string
func unicodeCodeOf vChar
	if isString(vChar)
		return unicodeCode(vChar)
	ok
	return vChar
