import 'dart:math';

import 'package:at_cli_commons/at_cli_commons.dart';
import 'package:at_client/at_client.dart';

Future<void> main(List<String> arguments) async {
  final CLIBase cliBase = await CLIBase.fromCommandLineArgs(arguments);

  final rpc = AtRpcClient(
    serverAtsign: '@tastelessbanana',
    atClient: cliBase.atClient,
    baseNameSpace: 'demo',
    domainNameSpace: 'logging',
  );

  final resp = await rpc.call({
    'logType': 'info',
    'message': 'Hello, World!\n',
  });

  print(resp.toString());
}
