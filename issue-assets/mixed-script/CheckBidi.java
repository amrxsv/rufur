import java.text.Bidi;
import java.util.*;
import java.util.regex.*;
import java.nio.file.*;
public class CheckBidi {
    public static void main(String[] files) throws Exception {
        Pattern line = Pattern.compile("^(Auto|Ltr|Rtl) \"(.+)\" (?:PASS|DIFF) (\\[.*?\\]) ");
        Pattern code = Pattern.compile("\\\\u\\{([0-9a-fA-F]+)\\}");
        for(String name : files) {
            int checked = 0, passed = 0;
            for(String row : Files.readAllLines(Path.of(name))) {
                Matcher m = line.matcher(row);
                if(!m.find()) throw new IllegalArgumentException(row);
                String logical = code.matcher(m.group(2)).replaceAll(r -> Character.toString(Integer.parseInt(r.group(1),16)));
                if(logical.length()!=logical.codePointCount(0,logical.length())) throw new IllegalArgumentException("BMP cases only");
                int mode = switch (m.group(1)) {
                    case "Auto" -> Bidi.DIRECTION_DEFAULT_LEFT_TO_RIGHT;
                    case "Ltr" -> Bidi.DIRECTION_LEFT_TO_RIGHT;
                    default -> Bidi.DIRECTION_RIGHT_TO_LEFT;
                };
                Bidi bidi = new Bidi(logical,mode);
                int n=logical.length();
                byte[] levels=new byte[n];
                Integer[] indexes=new Integer[n];
                for(int i=0;i<n;i++) {levels[i]=(byte)bidi.getLevelAt(i); indexes[i]=i;}
                Bidi.reorderVisually(levels,0,indexes,0,n);
                String reference=Arrays.stream(indexes).filter(i->Character.getType(logical.charAt(i))!=Character.FORMAT).toList().toString();
                boolean matches=reference.equals(m.group(3));
                if(matches) passed++;
                checked++;
                System.out.println((matches?"OK  ":"DIFF ")+m.group(1)+" "+m.group(2)+"  Java "+reference+" Rufur "+m.group(3));
            }
            System.out.println(Path.of(name).getFileName()+"  "+passed+"/"+checked);
        }
    }
}
