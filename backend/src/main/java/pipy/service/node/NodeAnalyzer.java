package pipy.service.node;

import reactor.core.publisher.Flux;
import pipy.domain.node.NodeAnalyzeResult;

public interface NodeAnalyzer {

    Flux<NodeAnalyzeResult> analyze(final String content);
}
