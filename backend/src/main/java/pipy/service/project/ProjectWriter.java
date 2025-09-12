package pipy.service.project;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import pipy.repository.project.ProjectJpaRepository;
import pipy.domain.project.Project;

@Component
@RequiredArgsConstructor
public class ProjectWriter {

    private final ProjectJpaRepository repository;

    public Project write(final Project project) {
        return repository.save(project);
    }
}
