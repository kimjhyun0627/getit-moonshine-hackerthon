package pipy.domain.auth;

import org.springframework.security.oauth2.core.user.OAuth2User;
import pipy.domain.member.Member;

public interface PipyUser extends OAuth2User {
    Member getMember();
}
