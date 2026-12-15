
import java.util.Map;

public class mapentires {
    public static void main(String[] args) {

        Map<Integer, String> students = Map.ofEntries(
            Map.entry(101, "karunya"),
            Map.entry(102, "likki"),
            Map.entry(103, "lasya"),
            Map.entry(104, "kalyan"),
            Map.entry(105, "arjun")
        );

        System.out.println(students);
    }
}
