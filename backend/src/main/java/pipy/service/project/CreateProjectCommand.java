package pipy.service.project;

import pipy.domain.member.Member;

public record CreateProjectCommand(
    Member owner,
    String name,
    String canvas
) {
}