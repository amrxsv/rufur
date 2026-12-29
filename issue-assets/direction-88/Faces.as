// Copyright 2026 amrxsv. Licensed under MIT OR Apache-2.0.
package {
 import flash.display.Sprite;
 import flash.text.*;
 import flash.text.engine.*;
 import flash.system.Capabilities;
 [SWF(width="800",height="500",backgroundColor="#f4f8fc")]
 public class Faces extends Sprite {
 public function Faces(){
  var linux:Boolean=Capabilities.os.indexOf("Linux")>=0;
  var ar:String=linux?"DejaVu Sans":"Arial",latin:String=linux?"Liberation Sans":"Times New Roman";
  function label(y:int,s:String):void{
   var f:TextField=new TextField();f.x=42;f.y=y;f.width=730;f.height=42;f.defaultTextFormat=new TextFormat(ar,19,0x283a4b);f.text=s;addChild(f);
  }
  label(20,"Two fonts     /     explicit paragraph level");
  for(var j:int=0;j<2;j++){
   var y:int=85+180*j;
   graphics.beginFill(0xffffff);graphics.drawRoundRect(34,y,732,144,18);graphics.endFill();
   var parts:Vector.<ContentElement>=Vector.<ContentElement>([
     new TextElement("Ali",new ElementFormat(new FontDescription(latin),42,0x086459)),
     new TextElement("  مرحبا  ",new ElementFormat(new FontDescription(ar),33,0xb64113)),
     new TextElement("SKU-42",new ElementFormat(new FontDescription(latin),32,0x194ca1))
   ]);
   var b:TextBlock=new TextBlock(new GroupElement(parts),null,null,"rotate0","roman",j);
   var line:TextLine=b.createTextLine(null,680);
   if(!line){label(y+8,"No line");continue;}
   line.x=400-line.width/2;line.y=y+52;addChild(line);
   label(y+8,(j?"RTL":"LTR")+"      level "+b.bidiLevel+"      "+line.rawTextLength+"/"+b.content.rawText.length+" units      "+line.width+" px");
  }
 }
 }
}
