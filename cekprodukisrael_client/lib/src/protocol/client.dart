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
import 'dart:async' as _ida;
import 'package:cekprodukisrael_client/src/protocol/bdnaash/bdnaash_search_result.dart'
    as _i42ox3ax;
import 'package:cekprodukisrael_client/src/protocol/bdnaash/bdnaash_suggestions_result.dart'
    as _izsbfmjr;
import 'package:cekprodukisrael_client/src/protocol/greetings/greeting.dart'
    as _imei2e0y;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Proxies brand lookup requests to bdnaash.com for the Cek Produk Israel app.
/// {@category Endpoint}
class EndpointBdnaash extends _isc.EndpointRef {
  EndpointBdnaash(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'bdnaash';

  /// Fetches search suggestions from bdnaash.com for [query].
  _ida.Future<_izsbfmjr.BdnaashSuggestionsResult> searchSuggestions(
    String query,
  ) => caller.callServerEndpoint<_izsbfmjr.BdnaashSuggestionsResult>(
    'bdnaash',
    'searchSuggestions',
    {'query': query},
  );

  /// Searches bdnaash.com for brand affiliation status matching [query].
  _ida.Future<_i42ox3ax.BdnaashSearchResult> search(String query) =>
      caller.callServerEndpoint<_i42ox3ax.BdnaashSearchResult>(
        'bdnaash',
        'search',
        {'query': query},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_imei2e0y.Greeting> hello(String name) =>
      caller.callServerEndpoint<_imei2e0y.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointBdnaash bdnaash = EndpointBdnaash(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'bdnaash': bdnaash,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
