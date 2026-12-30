// Copyright 2026 amrxsv. Licensed under MIT OR Apache-2.0.
package {
    import flash.display.Sprite;
    import flash.text.TextField;
    import flash.text.TextFormat;
    import flash.text.engine.*;
    import flash.system.Capabilities;

    [SWF(width="800", height="500", backgroundColor="#f4f8fc")]
    public class WrapTail extends Sprite {
        public function WrapTail() {
            var family:String = Capabilities.os.indexOf("Linux") >= 0 ? "DejaVu Sans" : "Arial";
            var input:String = "مرحبا A12 B09 Blue Green Red Next Turn Select Finish";
            var b:TextBlock = new TextBlock(new TextElement(input, new ElementFormat(new FontDescription(family), 24, 0x142e48)));
            var limit:int = 260;
            var line:TextLine;
            var count:int = 0;
            var used:int = 0;
            function label(y:int, text:String):void {
                var f:TextField = new TextField();
                f.x = 40; f.y = y; f.width = 740; f.height = 40;
                f.defaultTextFormat = new TextFormat(family, 19, 0x095f59);
                f.text = text; addChild(f);
            }
            label(25,"Arabic opening with Latin options     /     level 0     /     260 px");
            graphics.beginFill(0xffffff);
            graphics.drawRect(40, 86, limit, 314);
            graphics.endFill();
            while (count < 7 && (line = b.createTextLine(line, limit)) != null) {
                line.x = 40; line.y = 100 + 43 * count;
                addChild(line);
                trace("row", count, line.textBlockBeginIndex, line.rawTextLength, line.textWidth, line.width, line.specifiedWidth);
                used += line.rawTextLength;
                count++;
            }
            label(425, count + " lines     /     " + used + " of " + input.length + " UTF-16 units");
        }
    }
}
