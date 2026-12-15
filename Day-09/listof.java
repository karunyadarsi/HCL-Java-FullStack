import java.util.*;

public class listof {
    public static void main(String[] args) {

        List<String> names = List.of(
            "Karunya",
            "Likki",
            "Lasya"
        );

        System.out.println(names);

        // names.add("John");
        // UnsupportedOperationException
    }
}
