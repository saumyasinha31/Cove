/// Abstract interface for storage operations
/// This allows for easy swapping of storage implementations in the future
abstract class StorageInterface {
  /// Initialize the storage system
  Future<void> init();
  
  /// Write a value to storage with the given key
  Future<void> write(String key, dynamic value);
  
  /// Read a value from storage by key
  /// Returns null if the key doesn't exist
  Future<T?> read<T>(String key);
  
  /// Delete a value from storage by key
  Future<void> delete(String key);
  
  /// Clear all data from storage
  Future<void> clear();
  
  /// Check if a key exists in storage
  Future<bool> hasKey(String key);
  
  /// Get all keys in storage
  Future<List<String>> getKeys();
  
  /// Get the size of storage (number of key-value pairs)
  Future<int> size();
}