package pipy.service.project;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import pipy.domain.project.Project;

@Component
@RequiredArgsConstructor
public class ProjectUpdater {

    private final ProjectReader projectReader;

    @Transactional
    public void updateThumbnail(final Long projectId, final String thumbnail) {
        final Project project = projectReader.readById(projectId);
        project.updateThumbnail(thumbnail);
    }
}
