package pipy.service.node;

public interface StorageManager {

    String save(StorageSaveCommand command);
    void delete(String filename);
}
