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

/// Response from bdnaash.com search suggestions.
abstract class BdnaashSuggestionsResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BdnaashSuggestionsResult._({
    this.status,
    this.msg,
    this.html,
  });

  factory BdnaashSuggestionsResult({
    bool? status,
    String? msg,
    String? html,
  }) = _BdnaashSuggestionsResultImpl;

  factory BdnaashSuggestionsResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return BdnaashSuggestionsResult(
      status: jsonSerialization['status'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['status']),
      msg: jsonSerialization['msg'] as String?,
      html: jsonSerialization['html'] as String?,
    );
  }

  bool? status;

  String? msg;

  String? html;

  /// Returns a shallow copy of this [BdnaashSuggestionsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BdnaashSuggestionsResult copyWith({
    bool? status,
    String? msg,
    String? html,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BdnaashSuggestionsResult',
      if (status != null) 'status': status,
      if (msg != null) 'msg': msg,
      if (html != null) 'html': html,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BdnaashSuggestionsResult',
      if (status != null) 'status': status,
      if (msg != null) 'msg': msg,
      if (html != null) 'html': html,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BdnaashSuggestionsResultImpl extends BdnaashSuggestionsResult {
  _BdnaashSuggestionsResultImpl({
    bool? status,
    String? msg,
    String? html,
  }) : super._(
         status: status,
         msg: msg,
         html: html,
       );

  /// Returns a shallow copy of this [BdnaashSuggestionsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BdnaashSuggestionsResult copyWith({
    Object? status = _Undefined,
    Object? msg = _Undefined,
    Object? html = _Undefined,
  }) {
    return BdnaashSuggestionsResult(
      status: status is bool? ? status : this.status,
      msg: msg is String? ? msg : this.msg,
      html: html is String? ? html : this.html,
    );
  }
}
