package {
    import flash.display.Sprite;
    import flash.text.TextField;
    import flash.text.TextFormat;

    public class Controls extends Sprite {
        private function field(xPos:int, yPos:int, w:int, h:int, s:String, size:int, color:uint=0x152F40):TextField {
            var t:TextField = new TextField();
            t.x = xPos;
            t.y = yPos;
            t.width = w;
            t.height = h;
            t.defaultTextFormat = new TextFormat("Arial", size, color);
            t.text = s;
            addChild(t);
            return t;
        }

        public function Controls() {
            graphics.beginFill(0xFFFFFF);
            graphics.drawRect(0, 0, 730, 510);
            graphics.endFill();
            field(22, 10, 680, 38, "Arabic chat  /  Device font controls", 24);
            var labels:Array = ["Plain pair", "ZWNJ   U+200C", "ZWJ     U+200D", "Plain greeting",
                                "RLM     U+200F", "LRM     U+200E", "BOM    U+FEFF", "Latin"];
            var samples:Array = ["\u0628\u0627", "\u0628\u200C\u0627", "\u0628\u200D\u0627",
                "\u0647\u0644\u0627", "\u200F\u0647\u0644\u0627\u200F",
                "\u200E\u0647\u0644\u0627\u200E", "\uFEFF\u0647\u0644\u0627", "Player 12"];
            for (var i:int = 0; i < labels.length; i++) {
                var yPos:int = 51 + 56*i;
                if (i == 0 || i == 3 || i == 7) {
                    graphics.beginFill(0xEAF2F5);
                    graphics.drawRect(16, yPos, 698, 56);
                    graphics.endFill();
                }
                field(28, yPos+13, 202, 34, labels[i], 19);
                var value:TextField = field(240, yPos-1, 258, 58, samples[i], 40);
                field(493, yPos+14, 219, 34, value.length+" chars    "+value.textWidth+" px", 17, 0x2B5963);
                trace(labels[i], value.length, value.textWidth);
            }
        }
    }
}
