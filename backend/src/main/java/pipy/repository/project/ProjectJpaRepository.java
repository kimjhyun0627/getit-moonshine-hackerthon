package pipy.repository.project;

import org.springframework.data.jpa.repository.JpaRepository;
import pipy.domain.project.Project;

import java.util.List;

public interface ProjectJpaRepository extends JpaRepository<Project, Long> {

    List<Project> findByOwnerId(Long ownerId);
}
