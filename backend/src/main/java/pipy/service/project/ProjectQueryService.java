package pipy.service.project;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import pipy.domain.member.Member;
import pipy.domain.project.Project;
import pipy.service.project.ProjectReader;

import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class ProjectQueryService {

    private final ProjectReader projectReader;

    public Project getProjectById(final Long projectId) {
        return projectReader.readById(projectId);
    }

    public List<Project> getProjectsByOwner(final Member owner) {
        return projectReader.readByOwner(owner);
    }
}
