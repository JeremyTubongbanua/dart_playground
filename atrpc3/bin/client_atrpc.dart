import 'dart:math';

import 'package:at_cli_commons/at_cli_commons.dart';
import 'package:at_client/at_client.dart';
import 'package:atrpc/atrpc.dart';

Future<void> main(List<String> arguments) async {
  final CLIBase cliBase = await CLIBase.fromCommandLineArgs(arguments);

  final AtRpcStubGetter stubGetter = AtRpcStubGetter(
    atClient: cliBase.atClient,
    serverAtsign: '@tastelessbanana',
    baseNameSpace: cliBase.atClient.getPreferences()!.namespace!,
    domainNameSpace: 'hello',
  );

  print((await stubGetter.getAvailableObjects()).toString());
}
