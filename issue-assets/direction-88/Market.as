package {
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.*;
import flash.text.engine.*;
import flash.system.Capabilities;
[SWF(width="800",height="500",backgroundColor="#edf5f6",frameRate="24")]
public class Market extends Sprite {
 private var face:String=Capabilities.os.indexOf("Linux")>=0?"Liberation Sans":"Arial";
 private var round:int=0;
 private var score:int=0;
 private var answers:Array=[["٧ جنيهات","٩ جنيهات"],["٣ تفاحات","٨ تفاحات"]];
 private var questions:Array=["اشترت سارة كتابًا بثمن 12 جنيهًا، ودفعت ورقة من فئة 19 جنيهًا. كم يتبقّى لها؟","Ali لديه ٣ تفاحات، وأعطاه صديقه ٥ تفاحات أخرى. كم تفاحة أصبحت معه الآن؟"];
 public function Market(){draw();}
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
   label("سوق الأرقام",420,14,350,60,30,0xffffff);
   label("النقاط "+score+"    /    الجولة "+(round+1),20,19,350,48,23,0x89e4c5);
   graphics.beginFill(0xffffff);graphics.drawRoundRect(36,106,728,198,24);graphics.endFill();
   var q:String=questions[round];
   var field:TextField=label(q,129,127,542,163,27,0x153a4c,true);
   trace("layout",field.numLines,field.textWidth,field.text==q);
   for(var j:int=0;j<field.numLines;j++)trace("line",field.getLineOffset(j),field.getLineLength(j),field.getLineMetrics(j).width);
   for(var i:int=0;i<2;i++){
    var x:int=36+i*382;
    graphics.beginFill(i==0?0x087565:0x20547a);graphics.drawRoundRect(x,347,346,91,24);graphics.endFill();
    var button:TextField=label(answers[round][i],x,366,346,70,32,0xffffff);
    button.name=String(i);button.addEventListener(MouseEvent.CLICK,answer);
   }
   trace("Market",round,score);
 }
 private function answer(e:MouseEvent):void{
   if(int(e.currentTarget.name)==round%2){score++;round=(round+1)%questions.length;draw();}
   else label("حاول مرة أخرى",90,443,620,50,24,0xba452a);
 }
}
}
