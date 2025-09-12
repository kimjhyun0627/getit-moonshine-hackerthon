package pipy.service.project;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import pipy.domain.member.Member;
import pipy.repository.project.ProjectJpaRepository;
import pipy.domain.project.Project;

import java.util.List;

@Component
@RequiredArgsConstructor
public class ProjectReader {

    private final ProjectJpaRepository repository;

    public Project readById(final Long projectId) {
        return repository.findById(projectId)
            .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 프로젝트입니다."));
    }

    public List<Project> readByOwner(final Member owner) {
        return repository.findByOwnerId(owner.getId());
    }
}
