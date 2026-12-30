package {
import flash.display.Sprite;
import flash.text.*;
import flash.system.Capabilities;
[SWF(width="800",height="500",backgroundColor="#f4f8fc")]
public class Hard extends Sprite {
 public function Hard(){
  var face:String=Capabilities.os.indexOf("Linux")>=0?"DejaVu Sans":"Arial";
  var mode:String=loaderInfo.parameters.mode||"auto";
  var samples:Array=["Order \u2067رقم ١٢٣\u2069 / A-42","A \u2068مرحبا ١٢\u2069 B","مرحبا \u2066SKU-42 (B)\u2069 تم","ID \u202e1234\u202c (نسخة)","عرض \u2066ID \u2067مرحبا ١٢\u2069 7\u2069 تم","USD 12.50 / 19:30.","A \u202bمرحبا 99\u202c B","A [مرحبا (42)] B"];
  var labels:Array=["Order","First strong","SKU","Override","Nested","Amount","Embedding","Brackets"];
  function box(x:int,y:int,s:String,size:int,color:uint):TextField {
   var t:TextField=new TextField();t.x=x;t.y=y;t.width=800-x;t.height=58;t.selectable=false;
   t.defaultTextFormat=new TextFormat(face,size,color);t.text=s;addChild(t);return t;
  }
  box(32,14,"Mixed scripts     /     "+mode.toUpperCase(),24,0x066963);
  for(var i:int=0;i<samples.length;i++){
   var y:int=64+i*54;
   graphics.beginFill(0xffffff);graphics.drawRoundRect(24,y,752,47,16);graphics.endFill();
   box(42,y+10,labels[i],18,0x14786a);
   var t:TextField=box(182,y+3,samples[i],26,0x162b42);
   var order:Array=[];
   for(var j:int=0;j<t.length;j++){
    var b:* =t.getCharBoundaries(j);
    if(b && b.width>0)order.push({x:b.x,n:j});
   }
   trace("VERIFY", mode, i,t.text==samples[i],order.sortOn("x",Array.NUMERIC).map(function(o:*,...args):int{return o.n;}).join(","));
  }
 }
}
}
