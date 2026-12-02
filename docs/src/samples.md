---
title: Samples
lead: The sample programs of the package.
---

See the folder `ring/samples/UsingUTF8Proc`:
See the folder `ring/samples/UsingUTF8Proc`. Each sample name links to its source code in this documentation (below the table) and to the file on GitHub.

| Sample | Description | Code |
|--------|-------------|------|
| [`test01_library_info.ring`](#test01libraryinforing) | Versions | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test01_library_info.ring) |
| [`test02_normalization.ring`](#test02normalizationring) | NFC, NFD, NFKC and NFKD | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test02_normalization.ring) |
| [`test03_case_mapping.ring`](#test03casemappingring) | Case mapping for many scripts | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test03_case_mapping.ring) |
| [`test04_compare_strings.ring`](#test04comparestringsring) | Exact, canonical and case-insensitive comparison | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test04_compare_strings.ring) |
| [`test05_codepoints.ring`](#test05codepointsring) | Codepoints and `utf8proc_iterate()` | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test05_codepoints.ring) |
| [`test06_graphemes.ring`](#test06graphemesring) | Grapheme clusters, reverse and substrings | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test06_graphemes.ring) |
| [`test07_display_width.ring`](#test07displaywidthring) | Aligned tables with wide characters and emoji | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test07_display_width.ring) |
| [`test08_char_properties.ring`](#test08charpropertiesring) | Character properties and classification | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test08_char_properties.ring) |
| [`test09_validation.ring`](#test09validationring) | Invalid UTF-8 and errors | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test09_validation.ring) |
| [`test10_text_cleanup.ring`](#test10textcleanupring) | Strip marks, lump, controls and slugs | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test10_text_cleanup.ring) |
| [`test11_arabic_text.ring`](#test11arabictextring) | Arabic Tashkeel, presentation forms and digits | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test11_arabic_text.ring) |
| [`test12_unicodestring_class.ring`](#test12unicodestringclassring) | The `UnicodeString` class | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test12_unicodestring_class.ring) |
| [`test13_low_level_api.ring`](#test13lowlevelapiring) | utf8proc options, decomposition and grapheme breaks | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test13_low_level_api.ring) |
| [`test14_search.ring`](#test14searchring) | Search that ignores case, accents and width | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test14_search.ring) |
| [`test15_unit_tests.ring`](#test15unittestsring) | Unit tests | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test15_unit_tests.ring) |
| [`test16_words_and_wrap.ring`](#test16wordsandwrapring) | Words and line wrapping | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test16_words_and_wrap.ring) |
| [`test17_sort_and_search.ring`](#test17sortandsearchring) | Sorting, comparing and searching | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test17_sort_and_search.ring) |
| [`test18_trim_find_replace.ring`](#test18trimfindreplacering) | Trim, find and replace by characters | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test18_trim_find_replace.ring) |
| [`test19_fuzz_test.ring`](#test19fuzztestring) | Fuzz test with random text (including Arabic) and invalid UTF-8 (expected result: `Problems: 0`) | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test19_fuzz_test.ring) |
| [`test20_arabic_tashkeel.ring`](#test20arabictashkeelring) | Arabic Tashkeel: count, show and remove | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test20_arabic_tashkeel.ring) |
| [`test21_arabic_normalization.ring`](#test21arabicnormalizationring) | Alef forms, Tatweel, presentation forms, ligatures and search keys | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test21_arabic_normalization.ring) |
| [`test22_arabic_search.ring`](#test22arabicsearchring) | Searching Arabic book titles ignoring Tashkeel, Hamza forms and digit forms | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test22_arabic_search.ring) |
| [`test23_arabic_sort.ring`](#test23arabicsortring) | Sorting Arabic words in the order of the alphabet | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test23_arabic_sort.ring) |
| [`test24_arabic_digits.ring`](#test24arabicdigitsring) | Arabic-Indic and Persian digits, and calculations with them | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test24_arabic_digits.ring) |
| [`test25_arabic_words_wrap.ring`](#test25arabicwordswrapring) | Arabic words, word frequency, wrapping and truncating | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test25_arabic_words_wrap.ring) |
| [`test26_arabic_properties.ring`](#test26arabicpropertiesring) | Categories, bidi classes and widths of Arabic characters | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test26_arabic_properties.ring) |
| [`test27_arabic_unit_tests.ring`](#test27arabicunittestsring) | Unit tests for Arabic text | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test27_arabic_unit_tests.ring) |
| [`test28_arabic_shaping.ring`](#test28arabicshapingring) | The presentation forms table and shaping words (Arabic and Persian) | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test28_arabic_shaping.ring) |
| [`test29_bidi_visual.ring`](#test29bidivisualring) | Logical and visual order of mixed text, numbers, brackets and lines | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test29_bidi_visual.ring) |
| [`test30_arabic_terminal.ring`](#test30arabicterminalring) | Printing Arabic in Windows Terminal: a right aligned paragraph and a table | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test30_arabic_terminal.ring) |
| [`test31_from_utf8lib.ring`](#test31fromutf8libring) | The UTF8Lib functions and the functions that replace them | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test31_from_utf8lib.ring) |
| [`test32_shaping_bidi_unit_tests.ring`](#test32shapingbidiunittestsring) | Unit tests for shaping, visual order, scripts and utilities | [GitHub](https://github.com/ringpackages/ringutf8proc/blob/main/samples/UsingUTF8Proc/test32_shaping_bidi_unit_tests.ring) |

## Source code

### test01_library_info.ring

{{source:samples/UsingUTF8Proc/test01_library_info.ring}}

### test02_normalization.ring

{{source:samples/UsingUTF8Proc/test02_normalization.ring}}

### test03_case_mapping.ring

{{source:samples/UsingUTF8Proc/test03_case_mapping.ring}}

### test04_compare_strings.ring

{{source:samples/UsingUTF8Proc/test04_compare_strings.ring}}

### test05_codepoints.ring

{{source:samples/UsingUTF8Proc/test05_codepoints.ring}}

### test06_graphemes.ring

{{source:samples/UsingUTF8Proc/test06_graphemes.ring}}

### test07_display_width.ring

{{source:samples/UsingUTF8Proc/test07_display_width.ring}}

### test08_char_properties.ring

{{source:samples/UsingUTF8Proc/test08_char_properties.ring}}

### test09_validation.ring

{{source:samples/UsingUTF8Proc/test09_validation.ring}}

### test10_text_cleanup.ring

{{source:samples/UsingUTF8Proc/test10_text_cleanup.ring}}

### test11_arabic_text.ring

{{source:samples/UsingUTF8Proc/test11_arabic_text.ring}}

### test12_unicodestring_class.ring

{{source:samples/UsingUTF8Proc/test12_unicodestring_class.ring}}

### test13_low_level_api.ring

{{source:samples/UsingUTF8Proc/test13_low_level_api.ring}}

### test14_search.ring

{{source:samples/UsingUTF8Proc/test14_search.ring}}

### test15_unit_tests.ring

{{source:samples/UsingUTF8Proc/test15_unit_tests.ring}}

### test16_words_and_wrap.ring

{{source:samples/UsingUTF8Proc/test16_words_and_wrap.ring}}

### test17_sort_and_search.ring

{{source:samples/UsingUTF8Proc/test17_sort_and_search.ring}}

### test18_trim_find_replace.ring

{{source:samples/UsingUTF8Proc/test18_trim_find_replace.ring}}

### test19_fuzz_test.ring

{{source:samples/UsingUTF8Proc/test19_fuzz_test.ring}}

### test20_arabic_tashkeel.ring

{{source:samples/UsingUTF8Proc/test20_arabic_tashkeel.ring}}

### test21_arabic_normalization.ring

{{source:samples/UsingUTF8Proc/test21_arabic_normalization.ring}}

### test22_arabic_search.ring

{{source:samples/UsingUTF8Proc/test22_arabic_search.ring}}

### test23_arabic_sort.ring

{{source:samples/UsingUTF8Proc/test23_arabic_sort.ring}}

### test24_arabic_digits.ring

{{source:samples/UsingUTF8Proc/test24_arabic_digits.ring}}

### test25_arabic_words_wrap.ring

{{source:samples/UsingUTF8Proc/test25_arabic_words_wrap.ring}}

### test26_arabic_properties.ring

{{source:samples/UsingUTF8Proc/test26_arabic_properties.ring}}

### test27_arabic_unit_tests.ring

{{source:samples/UsingUTF8Proc/test27_arabic_unit_tests.ring}}

### test28_arabic_shaping.ring

{{source:samples/UsingUTF8Proc/test28_arabic_shaping.ring}}

### test29_bidi_visual.ring

{{source:samples/UsingUTF8Proc/test29_bidi_visual.ring}}

### test30_arabic_terminal.ring

{{source:samples/UsingUTF8Proc/test30_arabic_terminal.ring}}

### test31_from_utf8lib.ring

{{source:samples/UsingUTF8Proc/test31_from_utf8lib.ring}}

### test32_shaping_bidi_unit_tests.ring

{{source:samples/UsingUTF8Proc/test32_shaping_bidi_unit_tests.ring}}

