package pipy.service.node;

public record StorageSaveCommand(
    String contentType,
    String filename,
    byte[] bytes
) {
}
