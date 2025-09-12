package pipy.repository.member;

import org.springframework.data.jpa.repository.JpaRepository;
import pipy.domain.member.Member;

import java.util.Optional;

public interface MemberJpaRepository extends JpaRepository<Member, Long> {

    Optional<Member> findByEmail(String email);

    boolean existsByEmail(String email);
}