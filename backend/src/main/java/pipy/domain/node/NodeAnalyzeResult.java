package pipy.domain.node;

import java.util.List;

public record NodeAnalyzeResult(
    String key,
    List<String> value
) {
}