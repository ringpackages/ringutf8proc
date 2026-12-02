# The documentation of RingUTF8Proc, made with ringdoc:
#
#     cd docs
#     ringdoc build
#     ringdoc pdf
#     ringdoc check

aDocProject = [
	:name = "RingUTF8Proc",
	:tagline = "Unicode for Ring",
	:logo = "U",
	:description = "Unicode normalization, case mapping, grapheme clusters, display width and Arabic text for the Ring programming language, using utf8proc",
	:footer = "RingUTF8Proc - Unicode for Ring, made with ringdoc.",
	:source = "src",
	:output = "site",
	:root = "..",
	:pages = [
		["index","Overview","Start"],
		["getting-started","Getting started","Start"],
		["samples","Samples","Start"],
		["api","API reference","Reference"],
		["source","Source reference","Reference"]
	]
]
