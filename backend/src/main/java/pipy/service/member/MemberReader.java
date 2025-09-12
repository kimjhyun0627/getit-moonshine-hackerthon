package pipy.service.member;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import pipy.repository.member.MemberJpaRepository;
import pipy.domain.member.Member;

@Component
@RequiredArgsConstructor
public class MemberReader {

    private final MemberJpaRepository repository;

    public Member readByEmail(final String email) {
        return repository.findByEmail(email)
            .orElseThrow(() -> new IllegalArgumentException("해당 회원이 존재하지 않습니다."));
    }

    public boolean existsByEmail(final String email) {
        return repository.existsByEmail(email);
    }
}
