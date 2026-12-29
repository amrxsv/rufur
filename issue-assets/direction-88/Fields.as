// Copyright 2026 amrxsv. Licensed under MIT OR Apache-2.0.
package {
 import flash.display.Sprite;
 import flash.text.*;
 import flash.text.engine.*;
 import flash.system.Capabilities;
 [SWF(width="800",height="500",backgroundColor="#eef4f7")]
 public class Fields extends Sprite {
  public function Fields() {
   var face:String=Capabilities.os.indexOf("Linux")>=0?"DejaVu Sans":"Arial";
   function box(x:int,y:int,w:int,h:int,size:int,c:uint):TextField{
    var t:TextField=new TextField();t.x=x;t.y=y;t.width=w;t.height=h;t.multiline=true;t.wordWrap=true;t.defaultTextFormat=new TextFormat(face,size,c);addChild(t);return t;
   }
   var msg:String="Ali مرحبا 123 B.";
   box(34,12,750,55,25,0x143850).text="One screen     /     independent paragraphs";
   for(var j:int=0;j<3;j++){
    var mode:String=["rtl","ltr","auto"][j];
    var y:int=64+64*j;
    graphics.beginFill(0xffffff);graphics.drawRoundRect(25,y,750,56,14);graphics.endFill();
    box(42,y+12,155,42,20,0x097766).text=mode.toUpperCase();
    var t:TextField=box(224,y+4,530,51,29,0x11324a);
    t.htmlText="<p dir='"+mode+"'>"+msg+"</p>";
    var ok:int=0;
    for(var i:int=0;i<msg.length;i++){var r:* =t.getCharBoundaries(i);if(r && t.getCharIndexAtPoint(r.x+r.width/2,r.y+r.height/2)==i)ok++;}
    box(590,y+12,178,40,17,0x097766).text="hits  "+ok+" / "+msg.length;
   }
   var wrapped:TextField=box(45,274,310,185,23,0x123650);
   wrapped.htmlText="<p dir='rtl'>مرحبا بأصدقاء النادي Ali وفي 123 B. كيف حالكم اليوم؟</p>";
   box(48,446,315,45,17,0x117266).text="Wrapped RTL   /   "+wrapped.numLines;
   var source:String="Ali مرحبا 123 B. أهلا وسهلا بكم في لعبة الحروف العربية";
   var block:TextBlock=new TextBlock(new TextElement(source,new ElementFormat(new FontDescription(face),23,0x123650)),null,null,"rotate0","roman",1);
   var ln:TextLine=null;var n:int=0;var max:Number=0;
   for(i=0;i<5;i++){
    ln=block.createTextLine(ln,300);if(!ln)break;
    ln.x=580-ln.width/2;ln.y=272+35*i;addChild(ln);n+=ln.rawTextLength;max=Math.max(max,ln.width);
   }
   box(395,446,390,48,16,0x117266).text="FTE "+block.bidiLevel+"   /   "+i+" lines   /   "+n+" of "+source.length+" units   /   "+max+" px";
  }
 }
}
