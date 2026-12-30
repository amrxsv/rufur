// Copyright 2026 amrxsv. Licensed under MIT OR Apache-2.0.
package {
    import flash.display.Sprite;
    import flash.text.TextField;
    import flash.text.TextFormat;
    import flash.utils.getTimer;
    public class Timing extends Sprite {
        public function Timing() {
            var t:TextField = new TextField();
            t.width = 780;
            t.defaultTextFormat = new TextFormat("Arial", 16);
            addChild(t);
            var total:Number = 0;
            for (var pass:int = 0; pass < 6; pass++) {
                var start:int = getTimer();
                for (var row:int = 0; row < 600; row++) {
                    t.text = "Level " + row + "  Team Falcons  |  Bonus points 123  |  Next match 09:45.";
                    total += t.textWidth;
                }
                trace("batch", pass, getTimer() - start, total);
            }
            trace("BENCH_DONE");
        }
    }
}
