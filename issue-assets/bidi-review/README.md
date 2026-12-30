# Rufur desktop validation after #75

Base 97c714246 and #89 at 5a53556b0. Windows x86_64 and Linux x86_64 (QEMU/Xvfb), high quality. Every image is a full stage or virtual framebuffer. The Linux desktop build uses Fontconfig and FreeType. This is a Rufur regression comparison. There is no Adobe reference capture.

## Explicit controls

Run Direction.swf with --text-direction rtl -Pmode=rtl and repeat with auto and ltr. Look for 321 in RLO and the leading period in NUM under forced RTL. The separate device fixture uses the actual player setting and fixed 10 px advances. The first CI version did not distinguish the isolate cases. The revised comparisons for RLO, RLI, LRI and the forced Latin and digits string all fail on the original ordering and pass on this revision. The source of the generated test font is in the sibling Arabic shaping test.

## Kerning

PairTest.swf is the rebuilt embedded_font_control_characters/test.swf. The last two rows are RLO and LRI. Each row uses a 30 px visible bar with a 10 px kerning adjustment. On master, both rows are 130 px. On the first Windows draft the ink disappears but each row still takes 100 px. After sharing the drawing and pair predicate all eight control rows are 90 px. Visible beh and teh still kern to 70 px.

## Timing

Timing.swf is an original, synthetic scoreboard test on Windows. The same field receives 600 changing Latin strings per batch. Reading textWidth forces layout. Run with auto and rtl, high quality, with avm_trace enabled. Exclude pass zero as a warm-up for each process. Three launches per build and mode gave 15 timed batches per cell. perf-raw.txt includes all batches and cumulative width checks. The AS3 source was compiled with Flex and -omit-trace-statements=false.

| Median milliseconds per batch | master | #89 |
| --- | ---: | ---: |
| auto | 47 | 40 |
| rtl | 44 | 56 |

The forced path costs about 12 ms more per 600 changes in this sample. Other builds and a virtual machine were running, so these timings are indicative. The auto measurements overlap and do not establish a speedup.

AI-assisted implementation and validation with Codex.
