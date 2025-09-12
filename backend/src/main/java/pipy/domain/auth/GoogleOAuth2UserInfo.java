package pipy.domain.auth;

import java.util.Map;

public record GoogleOAuth2UserInfo(Map<String, Object> attributes) {

    public String getName() {
        return (String) attributes.get("name");
    }

    public String getEmail() {
        return (String) attributes.get("email");
    }

    public String getPicture() {
        return (String) attributes.get("picture");
    }

    public Map<String, Object> getAttributes() {
        return attributes;
    }
}