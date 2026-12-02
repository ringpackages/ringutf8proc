---
title: Overview
lead: Unicode text processing for Ring with utf8proc: normalization, case mapping, grapheme clusters, display width, Arabic text and more.
---

## Introduction

RingUTF8Proc package for the Ring programming language

RingUTF8Proc brings Unicode text processing to Ring using the utf8proc library (version 2.12.0, Unicode 18.0.0). Use it to normalize strings, convert the case of any script, compare strings ignoring case and accents, split text into user-perceived characters (grapheme clusters), measure the display width of text in terminals, and read the Unicode properties of characters.

The package has two layers:

1. **C Extension** (`ring/extensions/ringutf8proc`): `utf8proc.cf` is processed by the Ring code generator to produce `ring_utf8proc.c`, which wraps the utf8proc API. The utf8proc source code is bundled in the `utf8proc` folder and compiled with the extension, so there are no external dependencies.
2. **Ring Library** (`ring/libraries/utf8proclib`): the `unicode*()` functions and the `UnicodeString` class.

## Features


- Normalization forms NFC, NFD, NFKC, NFKD and NFKC_Casefold
- Upper, lower and title case for all the scripts that have letter case (Latin, Greek, Cyrillic, Armenian, ...)
- Case folding and case-insensitive comparison
- Canonical comparison (`"é"` as one codepoint equals `"e"` + combining accent)
- Grapheme clusters (UAX #29): emoji ZWJ sequences, flags, skin tones, combining marks and Indic scripts count as one character
- Grapheme-aware length, reverse and substrings
- Display width for aligning tables that contain East Asian characters and emoji
- Character properties: category, bidi class, combining class, width and more
- Text cleanup: remove accents and diacritics (including Arabic Tashkeel), control characters and ignorable characters, lump similar punctuation, create URL slugs
- Words, and line wrapping by display width (including East Asian text without spaces)
- Sorting, comparing and searching that ignore case, accents and width differences
- Trim of all the Unicode white space, and find and replace by whole characters
- Arabic text: remove Tashkeel and Tatweel, unify the Alef forms, normalize presentation forms and ligatures, search and sort ignoring these differences
- Digits of all the scripts: convert between ASCII, Arabic-Indic and Persian digits, and get the value of any decimal digit
- Arabic shaping (presentation forms and Lam-Alef ligatures, also for Persian and Urdu letters) and bidirectional visual order, for Windows Terminal, game engines (RayLib, SDL, Allegro) and simple PDF writers
- UTF-8 validation and replacing invalid bytes with U+FFFD
- Fast: the loops over characters run in C (200,000 characters are measured or wrapped in a few milliseconds)
- Tested on Windows (x64) and Linux (x64) with the same results, with unit tests and a fuzz test
- Direct access to the utf8proc functions and options

## Where to go next

- [Getting started](getting-started.html): install, and the first program.
- [API reference](api.html): every function and the UnicodeString class.
- [Samples](samples.html): the programs of the package.
- [Source reference](source.html): the Ring library files with their comments.

## License


MIT License.
