import 'dart:math';

import 'package:at_cli_commons/at_cli_commons.dart';
import 'package:at_client/at_client.dart';
import 'package:at_utils/at_logger.dart';

class ServerCallbacks extends AtRpcCallbacks {

  AtSignLogger logger;

  ServerCallbacks(this.logger);

  @override
  Future<AtRpcResp> handleRequest(AtRpcReq request, String fromAtSign) async {
    final Map<String, dynamic> payload = request.payload; // {'logType': 'info', 'message': 'Hello, World!\n'}
    final logType = payload['logType'];
    final message = payload['message'];

    if(logType == 'info') {
      logger.info(message);
    } else if (logType == 'severe') {
      logger.severe(message);
    }

    return AtRpcResp(reqId: request.reqId, respType: AtRpcRespType.success, payload: {'status': 'success'});
  }

  @override
  Future<void> handleResponse(AtRpcResp response) {
    throw UnimplementedError();
  }
}

Future<void> main(List<String> arguments) async {
  final CLIBase cliBase = await CLIBase.fromCommandLineArgs(arguments);

  final rpc = AtRpc(
    atClient: cliBase.atClient,
    baseNameSpace: 'demo',
    domainNameSpace: 'logging',
    callbacks: ServerCallbacks(AtSignLogger('  demo  ')),
    allowList: {'@tastelessbanana'}.toSet(),
    isServer: true,
    isClient: false,
  );

  rpc.start();
}
