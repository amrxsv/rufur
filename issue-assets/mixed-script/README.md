# Mixed Arabic and Latin test cases in Rufur

Run Hard.swf in the Windows or Linux desktop player. Use --quality high and --text-direction rtl -Pmode=rtl, then repeat with ltr and auto. The label comes from the mode variable. The player option controls the base. The ActionScript was built with the Flex compiler with trace statements retained. Both the source and the SWF are included.

The application writes the logical indices of nonzero-width bounds sorted by their x coordinate. It also checks that setting text did not alter the source string. These positions measure the actual TextField, including glyph resolution. The base build is 97c714246, the comparison code is 5a53556b0. The subsequent README change d8df33413 only documents the behaviour.

Run the following command in this folder with JDK 25.

```
java CompareRuns.java
```

CompareRuns.java reads the captured runs.txt and the original logical strings from hard-cases.txt. It resolves the levels separately with java.text.Bidi, applies visual reordering and filters invisible formatting characters. All test strings use BMP characters. The checker compares visible indices, including spaces and punctuation, and verifies the original text was preserved. It does not model shaping, font metrics, ligatures, combining marks, surrogate pairs, editable caret positions or multiline embeddings. It is not an Adobe Player reference.

CheckBidi.java is a second check for the earlier engine matrix. Run java CheckBidi.java before.txt after.txt to reproduce that comparison. Some strings overlap across the two tests. Their counts should be reported separately.

The Windows tests use the native desktop with Arial. The Linux tests run x86_64 desktop under QEMU and Xvfb with DejaVu Sans. Pair images within a platform. AI-assisted tests with Codex.
