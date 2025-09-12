package pipy.domain.member;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import pipy.repository.member.MemberJpaRepository;

@Component
@RequiredArgsConstructor
public class MemberWriter {

    private final MemberJpaRepository repository;

    public Member write(final Member member) {
        return repository.save(member);
    }
}
