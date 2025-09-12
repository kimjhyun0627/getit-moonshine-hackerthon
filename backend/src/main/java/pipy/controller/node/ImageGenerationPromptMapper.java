package pipy.controller.node;

import pipy.service.node.CategoryImageGenerationPrompt;
import pipy.service.node.GroupImageGenerationPrompt;
import pipy.service.node.ImageGenerationPrompt;
import pipy.service.node.TextImageGenerationPrompt;
import pipy.dto.request.node.*;

public class ImageGenerationPromptMapper {

    public static ImageGenerationPrompt mapToPrompt(final NodeRequest request) {
        return switch (request) {
            case TextPromptNodeRequest text -> mapToPrompt(text);
            case CategoryPromptNodeRequest category -> mapToPrompt(category);
            case GroupNodeRequest group -> mapToPrompt(group);
            default -> throw new IllegalArgumentException("지원하지 않은 노드 유형입니다.");
        };
    }

    private static ImageGenerationPrompt mapToPrompt(final TextPromptNodeRequest request) {
        return new TextImageGenerationPrompt(
            request.getContent()
        );
    }

    private static ImageGenerationPrompt mapToPrompt(final CategoryPromptNodeRequest request) {
        return new CategoryImageGenerationPrompt(
            request.getKey(),
            request.getValue()
        );
    }

    private static ImageGenerationPrompt mapToPrompt(final GroupNodeRequest request) {
        return new GroupImageGenerationPrompt(
            request.getContents().stream()
                .map(ImageGenerationPromptMapper::mapToPrompt)
                .toList()
        );
    }
}