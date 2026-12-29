package {
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.*;
import flash.text.engine.*;
import flash.system.Capabilities;
[SWF(width="800",height="500",backgroundColor="#edf5f6",frameRate="24")]
public class Trail extends Sprite {
 private var face:String=Capabilities.os.indexOf("Linux")>=0?"Liberation Sans":"Arial";
 private var round:int=0;
 private var score:int=0;
 private var answers:Array=[["القاهرة","بيروت"],["النيل","الأطلسي"]];
 private var questions:Array=["انطلقت من أسوان على ضفاف النيل ووصلت إلى عاصمة مصر. ما اسم المدينة التي وصلت إليها؟","Ali سافر من المغرب إلى البرازيل في سفينة. ما اسم المحيط الذي عبره في رحلته؟"];
 public function Trail(){draw();}
 private function label(s:String,x:int,y:int,w:int,h:int,size:int,c:uint,wrap:Boolean=false):TextField {
   var t:TextField=new TextField();t.x=x;t.y=y;t.width=w;t.height=h;t.selectable=false;
   t.multiline=t.wordWrap=wrap;
   var f:TextFormat=new TextFormat(face,size,c);f.align="center";
   t.defaultTextFormat=f;t.text=s;addChild(t);return t;
 }
 private function draw():void{
   while(numChildren)removeChildAt(0);
   graphics.clear();
   graphics.beginFill(0x103747);graphics.drawRect(0,0,800,78);graphics.endFill();
   label("رحلة الكلمات",420,14,350,60,30,0xffffff);
   label("النقاط "+score+"    /    الجولة "+(round+1),20,19,350,48,23,0x89e4c5);
   graphics.beginFill(0xffffff);graphics.drawRoundRect(36,106,728,198,24);graphics.endFill();
   var q:String=questions[round];
   var block:TextBlock=new TextBlock(new TextElement(q,new ElementFormat(new FontDescription(face),28,0x153a4c)),null,null,"rotate0","roman",1);
   var ln:TextLine=null;var used:int=0;
   for(var j:int=0;j<6;j++){
    ln=block.createTextLine(ln,540);
    if(!ln)break;
    ln.x=400-ln.width/2;ln.y=134+45*j;addChild(ln);
    trace("line",ln.textBlockBeginIndex,ln.rawTextLength,ln.textWidth,ln.width);
    used+=ln.rawTextLength;
   }
   trace("coverage",used,q.length,block.content.rawText==q);
   for(var i:int=0;i<2;i++){
    var x:int=36+i*382;
    graphics.beginFill(i==0?0x087565:0x20547a);graphics.drawRoundRect(x,347,346,91,24);graphics.endFill();
    var button:TextField=label(answers[round][i],x,366,346,70,32,0xffffff);
    button.name=String(i);button.addEventListener(MouseEvent.CLICK,answer);
   }
   trace("Trail",round,score);
 }
 private function answer(e:MouseEvent):void{
   if(int(e.currentTarget.name)==round%2){score++;round=(round+1)%questions.length;draw();}
   else label("حاول مرة أخرى",90,443,620,50,24,0xba452a);
 }
}
}
