package {
    import flash.display.Sprite;
    import flash.events.MouseEvent;
    import flash.text.TextField;
    import flash.text.TextFormat;
    import flash.system.Capabilities;

    // Color the target letter without changing the underlying word.
    public class Letters extends Sprite {
        private var words:Array = ["مكتبة", "سفينة", "ملعب"];
        private var targets:Array = [1, 3, 2];
        private var round:int = 0;
        private var score:int = 0;
        private var info:TextField;
        private var original:TextField;
        private var marked:TextField;
        private var choices:Array = [];
        private var notice:TextField;
        private var face:String = Capabilities.os.indexOf("Linux") >= 0 ? "DejaVu Sans" : "Arial";

        private function box(y:int, size:int, color:uint, value:String, x:int=0, w:int=620):TextField {
            var t:TextField = new TextField();
            t.x=x; t.y=y; t.width=w; t.height=size*1.65;
            t.selectable=false;
            var f:TextFormat = new TextFormat(face, size, color);
            f.align="center";
            t.defaultTextFormat=f;
            t.text=value;
            addChild(t);
            return t;
        }

        public function Letters() {
            graphics.beginFill(0xF4F7FA);
            graphics.drawRect(0, 0, 620, 458);
            graphics.endFill();
            graphics.beginFill(0x13374A);
            graphics.drawRect(0, 0, 620, 58);
            graphics.endFill();
            info=box(8,26,0xFFFFFF,"");
            box(67,29,0x13374A,"ما الحرف الملوّن؟");
            original=box(111,54,0x153D52,"");
            marked=box(197,54,0x153D52,"");
            for (var i:int=0;i<3;i++) {
                var x:int=83+158*i;
                graphics.beginFill(0x006758);
                graphics.drawRoundRect(x,295,138,78,16,16);
                graphics.endFill();
                var btn:TextField=box(301,43,0xFFFFFF,"",x,138);
                btn.addEventListener(MouseEvent.CLICK, choose);
                choices.push(btn);
            }
            notice=box(394,25,0x006758,"");
            update();
        }

        private function update():void {
            var word:String=words[round];
            info.text="النقاط "+score+"     |     الجولة "+(round+1);
            original.text=word;
            marked.text=word;
            var n:int=targets[round];
            var color:TextFormat=new TextFormat();
            color.color=0xDB4400;
            marked.setTextFormat(color,n,n+1);
            for(var i:int=0;i<3;i++) choices[i].text=word.charAt(i+1);
            trace(word,original.textWidth,marked.textWidth,marked.text==original.text);
        }

        private function choose(e:MouseEvent):void {
            if (choices.indexOf(e.currentTarget)+1==targets[round]) {
                score++;
                round=(round+1)%words.length;
                notice.text="أحسنت";
                update();
            } else {
                notice.text="حاول مرة أخرى";
            }
        }
    }
}
