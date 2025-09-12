package pipy.controller.node;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import pipy.domain.auth.PipyUser;
import pipy.exception.ApiSuccessResponse;
import pipy.domain.member.Member;
import pipy.service.node.ImageGenerationPrompt;
import pipy.service.node.ImageGenerationService;
import pipy.service.node.NodeCommandService;
import pipy.dto.request.node.ImageGenerationRequest;
import pipy.dto.request.node.NodeAnalyzeRequest;
import pipy.dto.response.node.ImageGenerationResponse;
import pipy.dto.response.node.NodeAnalyzeResponse;
import pipy.service.node.ImageGenerationPromptMapper;
import reactor.core.publisher.Flux;

import java.util.List;

import static pipy.exception.ApiSuccessResponse.ApiSuccessResult;

@RestController
@RequiredArgsConstructor
@RequestMapping("/nodes")
class NodeCommandController implements NodeCommandApiDocs {

    private final NodeCommandService nodeCommandService;
    private final ImageGenerationService imageGenerationService;

    @PostMapping("/analyze")
    public ResponseEntity<ApiSuccessResult<List<NodeAnalyzeResponse>>> analyzeNode(
        @RequestBody final NodeAnalyzeRequest request
    ) {
        final String content = request.content();
        final List<NodeAnalyzeResponse> response = nodeCommandService.analyzeNode(content);
        return ApiSuccessResponse.success(HttpStatus.OK, response);
    }

    @PostMapping(value = "/generate/image", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public Flux<ImageGenerationResponse> generateImage(
        @AuthenticationPrincipal final PipyUser user,
        @RequestBody final ImageGenerationRequest request
    ) {
        final Member member = user.getMember();
        final Long projectId = request.projectId();
        final List<ImageGenerationPrompt> prompts = request.nodes().stream()
            .map(ImageGenerationPromptMapper::mapToPrompt)
            .toList();
        return imageGenerationService.generate(member, projectId, prompts);
    }
}
