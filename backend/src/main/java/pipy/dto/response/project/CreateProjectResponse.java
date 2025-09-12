package pipy.dto.response.project;

import io.swagger.v3.oas.annotations.media.Schema;
import pipy.domain.project.Project;

public record CreateProjectResponse(
    @Schema(description = "생성된 프로젝트 ID") Long projectId
) {

    public static CreateProjectResponse from(final Project project) {
        return new CreateProjectResponse(project.getId());
    }
}