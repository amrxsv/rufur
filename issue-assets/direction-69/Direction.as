package {
import flash.display.Sprite;
import flash.text.*;
import flash.system.Capabilities;
[SWF(width="800",height="500",backgroundColor="#f4f8fc")]
public class Direction extends Sprite {
 public function Direction(){
  var face:String=Capabilities.os.indexOf("Linux")>=0?"DejaVu Sans":"Arial";
  var mode:String=loaderInfo.parameters.mode||"auto";
  var samples:Array=["A \u2066SKU-42\u2069 مرحبا.","A \u2067مرحبا ١٢\u2069 B","A \u202e123\u202c مرحبا","123 ABC.","Ali مرحبا 123 B.","A [مرحبا (42)] B"];
  var labels:Array=["LRI","RLI","RLO","NUM","MIX","PAIR"];
  function box(x:int,y:int,s:String,size:int,color:uint):TextField {
   var t:TextField=new TextField();t.x=x;t.y=y;t.width=800-x;t.height=58;t.selectable=false;
   t.defaultTextFormat=new TextFormat(face,size,color);t.text=s;addChild(t);return t;
  }
  box(32,14,"Paragraph direction     /     "+mode.toUpperCase(),24,0x066963);
  for(var i:int=0;i<samples.length;i++){
   var y:int=70+i*70;
   graphics.beginFill(0xffffff);graphics.drawRoundRect(24,y,752,60,16);graphics.endFill();
   box(42,y+16,labels[i],18,0x14786a);
   var t:TextField=box(182,y+6,samples[i],30,0x162b42);
   var order:Array=[];
   for(var j:int=0;j<t.length;j++){
    var b:* =t.getCharBoundaries(j);
    if(b && b.width>0)order.push({x:b.x,n:j});
   }
   trace(mode,labels[i],t.text==samples[i],order.sortOn("x",Array.NUMERIC).map(function(o:*,...args):int{return o.n;}).join(","));
  }
 }
}
}
