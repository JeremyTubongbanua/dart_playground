import 'package:at_cli_commons/at_cli_commons.dart';
import 'package:at_client/at_client.dart';
import 'package:atrpc/atrpc.dart';

Future<void> main(List<String> arguments) async {
  final CLIBase cliBase = await CLIBase.fromCommandLineArgs(arguments);

  AtRpcRemoteRegistry(
    atClient: cliBase.atClient,
    baseNameSpace: cliBase.atClient.getPreferences()!.namespace!,
    domainNameSpace: 'hello',
    allowList: {'@tastelessbanana', '@mcp_demo_01_np'}.toSet(),
    remoteObjects: {'Hello': HelloImpl()},
  ).start();
}
