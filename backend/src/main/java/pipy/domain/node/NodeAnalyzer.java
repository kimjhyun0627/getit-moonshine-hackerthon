package pipy.domain.node;

import reactor.core.publisher.Flux;

public interface NodeAnalyzer {

    Flux<NodeAnalyzeResult> analyze(final String content);
}
