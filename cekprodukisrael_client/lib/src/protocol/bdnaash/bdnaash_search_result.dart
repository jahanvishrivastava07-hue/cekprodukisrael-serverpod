/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Response from bdnaash.com brand search.
abstract class BdnaashSearchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BdnaashSearchResult._({
    this.status,
    this.msg,
    this.html,
    this.statusClass,
  });

  factory BdnaashSearchResult({
    bool? status,
    String? msg,
    String? html,
    String? statusClass,
  }) = _BdnaashSearchResultImpl;

  factory BdnaashSearchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return BdnaashSearchResult(
      status: jsonSerialization['status'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['status']),
      msg: jsonSerialization['msg'] as String?,
      html: jsonSerialization['html'] as String?,
      statusClass: jsonSerialization['statusClass'] as String?,
    );
  }

  bool? status;

  String? msg;

  String? html;

  String? statusClass;

  /// Returns a shallow copy of this [BdnaashSearchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BdnaashSearchResult copyWith({
    bool? status,
    String? msg,
    String? html,
    String? statusClass,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BdnaashSearchResult',
      if (status != null) 'status': status,
      if (msg != null) 'msg': msg,
      if (html != null) 'html': html,
      if (statusClass != null) 'statusClass': statusClass,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BdnaashSearchResult',
      if (status != null) 'status': status,
      if (msg != null) 'msg': msg,
      if (html != null) 'html': html,
      if (statusClass != null) 'statusClass': statusClass,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BdnaashSearchResultImpl extends BdnaashSearchResult {
  _BdnaashSearchResultImpl({
    bool? status,
    String? msg,
    String? html,
    String? statusClass,
  }) : super._(
         status: status,
         msg: msg,
         html: html,
         statusClass: statusClass,
       );

  /// Returns a shallow copy of this [BdnaashSearchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BdnaashSearchResult copyWith({
    Object? status = _Undefined,
    Object? msg = _Undefined,
    Object? html = _Undefined,
    Object? statusClass = _Undefined,
  }) {
    return BdnaashSearchResult(
      status: status is bool? ? status : this.status,
      msg: msg is String? ? msg : this.msg,
      html: html is String? ? html : this.html,
      statusClass: statusClass is String? ? statusClass : this.statusClass,
    );
  }
}
