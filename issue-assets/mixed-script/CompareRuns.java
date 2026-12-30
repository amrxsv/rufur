import java.nio.file.*;
import java.text.Bidi;
import java.util.*;
import java.util.regex.*;
import java.util.stream.Collectors;
public class CompareRuns {
    // The cases contain only BMP characters. Logical character and UTF-16 indices coincide.
    public static void main(String[] args) throws Exception {
        var sources=Files.readAllLines(Path.of("hard-cases.txt"));
        var lines=Files.readAllLines(Path.of("runs.txt"));
        var counts=new TreeMap<String,Integer>();
        var matched=new TreeMap<String,Integer>();
        var seen=new HashSet<String>();
        for(String line : lines) {
            String[] data=line.split(" ");
            String system=data[0], version=data[1], direction=data[2], group=system+" "+version;
            String key=group+" "+direction+" "+data[3];
            if(!seen.add(key))throw new Exception("Duplicate "+key);
            String logical=sources.get(Integer.parseInt(data[3]));
            if(logical.length()!=logical.codePointCount(0,logical.length()))throw new Exception("Unexpected surrogate");
            int base=switch(direction){case "auto"->Bidi.DIRECTION_DEFAULT_LEFT_TO_RIGHT;case "rtl"->Bidi.DIRECTION_RIGHT_TO_LEFT;case "ltr"->Bidi.DIRECTION_LEFT_TO_RIGHT;default->throw new Exception("Unrecognized direction");};
            var bidi=new Bidi(logical,base);
            var levels=new byte[logical.length()];
            var pos=new Integer[logical.length()];
            for(int i=0;i<pos.length;i++){pos[i]=i;levels[i]=(byte)bidi.getLevelAt(i);}
            Bidi.reorderVisually(levels,0,pos,0,pos.length);
            String ref=Arrays.stream(pos).filter(i->Character.getType(logical.charAt(i))!=Character.FORMAT).map(String::valueOf).collect(Collectors.joining(","));
            boolean ok=data[4].equals("true") && ref.equals(data[5]);
            System.out.println(key+" "+(ok?"PASS":"DIFF")+" expected="+ref+" observed="+data[5]+" textPreserved="+data[4]);
            counts.merge(group,1,Integer::sum);
            matched.merge(group,ok?1:0,Integer::sum);
        }
        for(String group:counts.keySet())System.out.println(group+" "+matched.get(group)+"/"+counts.get(group));
    }
}
