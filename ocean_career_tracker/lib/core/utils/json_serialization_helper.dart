import 'dart:convert';

/// Helper class for JSON serialization and deserialization
class JsonSerializationHelper {
  /// Safely encode an object to JSON string
  static String? encodeToJson(dynamic object) {
    if (object == null) return null;
    
    try {
      return jsonEncode(object);
    } catch (e) {
      // Log error in debug mode
      assert(() {
        print('JSON encoding error: $e');
        return true;
      }());
      return null;
    }
  }
  
  /// Safely decode a JSON string to object
  static T? decodeFromJson<T>(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) return null;
    
    try {
      final decoded = jsonDecode(jsonString);
      return decoded as T;
    } catch (e) {
      // Log error in debug mode
      assert(() {
        print('JSON decoding error: $e');
        return true;
      }());
      return null;
    }
  }
  
  /// Safely decode a JSON string to Map<String, dynamic>
  static Map<String, dynamic>? decodeToMap(String? jsonString) {
    final decoded = decodeFromJson<Map<String, dynamic>>(jsonString);
    return decoded;
  }
  
  /// Safely decode a JSON string to List<dynamic>
  static List<dynamic>? decodeToList(String? jsonString) {
    final decoded = decodeFromJson<List<dynamic>>(jsonString);
    return decoded;
  }
  
  /// Convert a list of objects to JSON string
  static String? encodeListToJson<T>(List<T>? list) {
    if (list == null) return null;
    
    try {
      return jsonEncode(list);
    } catch (e) {
      // Log error in debug mode
      assert(() {
        print('List JSON encoding error: $e');
        return true;
      }());
      return null;
    }
  }
  
  /// Convert a JSON string to list of maps
  static List<Map<String, dynamic>>? decodeToMapList(String? jsonString) {
    final decoded = decodeToList(jsonString);
    if (decoded == null) return null;
    
    try {
      return decoded.cast<Map<String, dynamic>>();
    } catch (e) {
      // Log error in debug mode
      assert(() {
        print('Map list casting error: $e');
        return true;
      }());
      return null;
    }
  }
  
  /// Safely get a value from a map with type checking
  static T? safeGet<T>(Map<String, dynamic>? map, String key, [T? defaultValue]) {
    if (map == null || !map.containsKey(key)) return defaultValue;
    
    final value = map[key];
    if (value is T) return value;
    
    // Try to convert common types
    if (T == String) {
      return value?.toString() as T?;
    }
    
    if (T == int) {
      if (value is num) return value.toInt() as T;
      if (value is String) return int.tryParse(value) as T?;
    }
    
    if (T == double) {
      if (value is num) return value.toDouble() as T;
      if (value is String) return double.tryParse(value) as T?;
    }
    
    if (T == bool) {
      if (value is bool) return value as T;
      if (value is String) {
        return (value.toLowerCase() == 'true') as T;
      }
      if (value is num) {
        return (value != 0) as T;
      }
    }
    
    return defaultValue;
  }
  
  /// Safely set a value in a map
  static void safeSet(Map<String, dynamic> map, String key, dynamic value) {
    if (value != null) {
      map[key] = value;
    }
  }
  
  /// Create a deep copy of a JSON-serializable object
  static T? deepCopy<T>(T object) {
    if (object == null) return null;
    
    try {
      final jsonString = jsonEncode(object);
      return jsonDecode(jsonString) as T;
    } catch (e) {
      // Log error in debug mode
      assert(() {
        print('Deep copy error: $e');
        return true;
      }());
      return null;
    }
  }
}