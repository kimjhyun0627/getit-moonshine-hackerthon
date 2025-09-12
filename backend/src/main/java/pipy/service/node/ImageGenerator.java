package pipy.service.node;

import reactor.core.publisher.Mono;

import java.util.List;

public interface ImageGenerator {

    Mono<byte[]> generate(List<ImageGenerationPrompt> request);
}
