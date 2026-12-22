/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'bdnaash/bdnaash_search_result.dart' as _igbxwx2u;
import 'bdnaash/bdnaash_suggestions_result.dart' as _i7xeknw7;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'bdnaash/bdnaash_search_result.dart';
export 'bdnaash/bdnaash_suggestions_result.dart';
export 'greetings/greeting.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_igbxwx2u.BdnaashSearchResult>,
          _isc.getType<_i7xeknw7.BdnaashSuggestionsResult>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_igbxwx2u.BdnaashSearchResult?>,
          _isc.getType<_i7xeknw7.BdnaashSuggestionsResult?>,
          _isc.getType<_izw8z7ou.Greeting?>,
        ],
        modules: const [],
        classNames: const [
          'BdnaashSearchResult',
          'BdnaashSuggestionsResult',
          'Greeting',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _igbxwx2u.BdnaashSearchResult) {
      return _igbxwx2u.BdnaashSearchResult.fromJson(data) as T;
    }
    if (t == _i7xeknw7.BdnaashSuggestionsResult) {
      return _i7xeknw7.BdnaashSuggestionsResult.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _isc.getType<_igbxwx2u.BdnaashSearchResult?>()) {
      return (data != null
              ? _igbxwx2u.BdnaashSearchResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7xeknw7.BdnaashSuggestionsResult?>()) {
      return (data != null
              ? _i7xeknw7.BdnaashSuggestionsResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _igbxwx2u.BdnaashSearchResult => 'BdnaashSearchResult',
      _i7xeknw7.BdnaashSuggestionsResult => 'BdnaashSuggestionsResult',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'cekprodukisrael.',
        '',
      );
    }

    switch (data) {
      case _igbxwx2u.BdnaashSearchResult():
        return 'BdnaashSearchResult';
      case _i7xeknw7.BdnaashSuggestionsResult():
        return 'BdnaashSuggestionsResult';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'BdnaashSearchResult') {
      return deserialize<_igbxwx2u.BdnaashSearchResult>(data['data']);
    }
    if (dataClassName == 'BdnaashSuggestionsResult') {
      return deserialize<_i7xeknw7.BdnaashSuggestionsResult>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'cekprodukisrael';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
