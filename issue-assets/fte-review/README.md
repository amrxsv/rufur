# Directional TextBlock layout in Rufur

Base 97c714246, #90 b047a466d. The HTML proposal was removed following the decision in #88. Classic TextField and its automatic base direction are unchanged.

- Title, Poem, Credit come from the [لا قيود intro](https://github.com/Salwan/emerge-lakoyod/tree/ca3f0332de12b46dfe4e8e31a8c4b042a04be728), built locally with Flex. The game centers a line using TextLine.width. Look at the left edge on master and the horizontal center after composition. Arabic letters were already joined in the baseline. The Linux verse is a matched fade frame. The game binary is not included.
- Faces.swf lays out 18 UTF-16 units with two font families, independent sizes and colors. Compare the ends of the second line. Level 1 puts Ali on the right. The 680 px requested width remains distinct from the measured 259 px on Windows and 273 px on Linux.
- Trail.swf is an original Arabic quiz. Choose Cairo on the left. The second round starts with Ali in logical order. The point counter advances from zero to one and the Latin name appears at the right. The question wraps differently on the two font installations.

High quality, 800 × 500, Windows native and Linux x86_64 under QEMU/Xvfb. Captures for each pair use the same platform and application. The regression checks width, line offsets, preservation of the original UTF-16 text and invalidation when the level changes. No Adobe Flash Player comparison was made.

Local Windows checks passed 221 core tests and 14 font tests with 15 ignored. The AVM2 filters textline, textblock and textfield passed 9, 7 and 8 tests. AI-assisted implementation and verification with Codex.
