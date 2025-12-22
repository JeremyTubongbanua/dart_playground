

import 'dart:io';

import 'package:at_client/at_client.dart';
import 'package:at_onboarding_cli/at_onboarding_cli.dart';
import 'package:policyv2/models.dart';
import 'package:policyv2/policy_client.dart';

Future<void> main(List<String> args) async {
  final AtOnboardingPreference atOnboardingPreference = AtOnboardingPreference();
  final AtOnboardingService service = AtOnboardingServiceImpl('@tastelessbanana', atOnboardingPreference);
  final bool authSuccess = await service.authenticate();
  if(!authSuccess) {
    return;
  }
  final AtClient atClient = service.atClient!;
  final PolicyClient policyClient = PolicyClient(atClient: atClient, serverAtSign: '@tastelessbanana');
  bool loop = true;
  while(loop) {
    print('What would you like to do?');
    print('1. Policy Data Scan');
    print('2. Policy Get <AtKey>');

    final String? input = stdin.readLineSync();
    if(input == null) {
      return;
    }

    print('Input: $input');

    if(input == '1') {
      final Set<Client> clients = await policyClient.getClients();
      print(clients.length);
    } else if(input == '2') {
    } else if(['quit', 'q', 'exit'].contains(input)) {
      return;
    }
  }

  print('Goodbye!');

}

class PolicyOperation {

}

class PolicyGetOperation {
}
