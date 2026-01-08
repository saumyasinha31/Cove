import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'storage_interface.dart';

/// Local storage implementation using GetStorage
class LocalStorageImpl implements StorageInterface {
  static const String _containerName = 'ocean_career_tracker';
  late final GetStorage _storage;
  
  LocalStorageImpl();
  
  @override
  Future<void> init() async {
    await GetStorage.init(_containerName);
    _storage = GetStorage(_containerName);
  }
  
  @override
  Future<void> write(String key, dynamic value) async {
    try {
      // Convert complex objects to JSON strings for storage
      final serializedValue = _serializeValue(value);
      await _storage.write(key, serializedValue);
    } catch (e) {
      throw StorageException('Failed to write key "$key": $e');
    }
  }
  
  @override
  Future<T?> read<T>(String key) async {
    try {
      final value = _storage.read(key);
      if (value == null) return null;
      
      return _deserializeValue<T>(value);
    } catch (e) {
      throw StorageException('Failed to read key "$key": $e');
    }
  }
  
  @override
  Future<void> delete(String key) async {
    try {
      await _storage.remove(key);
    } catch (e) {
      throw StorageException('Failed to delete key "$key": $e');
    }
  }
  
  @override
  Future<void> clear() async {
    try {
      await _storage.erase();
    } catch (e) {
      throw StorageException('Failed to clear storage: $e');
    }
  }
  
  @override
  Future<bool> hasKey(String key) async {
    try {
      return _storage.hasData(key);
    } catch (e) {
      throw StorageException('Failed to check key "$key": $e');
    }
  }
  
  @override
  Future<List<String>> getKeys() async {
    try {
      return _storage.getKeys().cast<String>();
    } catch (e) {
      throw StorageException('Failed to get keys: $e');
    }
  }
  
  @override
  Future<int> size() async {
    try {
      return _storage.getKeys().length;
    } catch (e) {
      throw StorageException('Failed to get storage size: $e');
    }
  }
  
  /// Serialize a value for storage
  dynamic _serializeValue(dynamic value) {
    if (value == null) return null;
    
    // Handle primitive types
    if (value is String || value is num || value is bool) {
      return value;
    }
    
    // Handle lists and maps by converting to JSON
    if (value is List || value is Map) {
      return jsonEncode(value);
    }
    
    // For other objects, try to convert to JSON
    try {
      return jsonEncode(value);
    } catch (e) {
      // If JSON encoding fails, convert to string
      return value.toString();
    }
  }
  
  /// Deserialize a value from storage
  T? _deserializeValue<T>(dynamic value) {
    if (value == null) return null;
    
    // If T is dynamic, return as-is
    if (T == dynamic) return value as T;
    
    // Handle primitive types
    if (T == String) return value.toString() as T;
    if (T == int) return (value is int ? value : int.tryParse(value.toString())) as T?;
    if (T == double) return (value is double ? value : double.tryParse(value.toString())) as T?;
    if (T == bool) return (value is bool ? value : value.toString().toLowerCase() == 'true') as T;
    
    // Handle List<String>
    if (T == List<String>) {
      if (value is List) {
        return value.cast<String>() as T;
      }
      if (value is String) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is List) {
            return decoded.cast<String>() as T;
          }
        } catch (e) {
          // If JSON decode fails, return empty list
          return <String>[] as T;
        }
      }
      return <String>[] as T;
    }
    
    // Handle Map<String, dynamic>
    if (T == Map<String, dynamic>) {
      if (value is Map<String, dynamic>) {
        return value as T;
      }
      if (value is String) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is Map<String, dynamic>) {
            return decoded as T;
          }
        } catch (e) {
          // If JSON decode fails, return empty map
          return <String, dynamic>{} as T;
        }
      }
      return <String, dynamic>{} as T;
    }
    
    // Handle List<Map<String, dynamic>>
    if (T == List<Map<String, dynamic>>) {
      if (value is List) {
        return value.cast<Map<String, dynamic>>() as T;
      }
      if (value is String) {
        try {
          final decoded = jsonDecode(value);
          if (decoded is List) {
            return decoded.cast<Map<String, dynamic>>() as T;
          }
        } catch (e) {
          // If JSON decode fails, return empty list
          return <Map<String, dynamic>>[] as T;
        }
      }
      return <Map<String, dynamic>>[] as T;
    }
    
    // For other types, try JSON decoding if it's a string
    if (value is String) {
      try {
        return jsonDecode(value) as T;
      } catch (e) {
        // If JSON decode fails, return the string value
        return value as T;
      }
    }
    
    // Return as-is for other cases
    return value as T;
  }
}

/// Exception thrown when storage operations fail
class StorageException implements Exception {
  final String message;
  
  const StorageException(this.message);
  
  @override
  String toString() => 'StorageException: $message';
}