

import 'dart:convert';

import 'package:at_client/at_client.dart';
import 'package:at_onboarding_cli/at_onboarding_cli.dart';
import 'package:policyv2/models.dart';

// TODO error handling
Future<void> writeClient(AtClient atClient, Client client) async {
  final AtKey atKey = AtKey.fromString('${client.id}.client.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(client.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

// TODO error handling
Future<void> writeClientGroup(AtClient atClient, ClientGroup clientGroup) async {
  final AtKey atKey = AtKey.fromString('${clientGroup.id}.client_group.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(clientGroup.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

Future<void> writeClientGroupMember(AtClient atClient, ClientGroupMember clientGroupMember) async {
  final AtKey atKey = AtKey.fromString('${clientGroupMember.id}.client_group_member.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(clientGroupMember.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

// TODO error handling
Future<void> writeDaemon(AtClient atClient, Daemon daemon) async  {
  final AtKey atKey = AtKey.fromString('${daemon.id}.daemon.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(daemon.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

// TODO error handling
Future<void> writeService(AtClient atClient, Service service) async {
  final AtKey atKey = AtKey.fromString('${service.id}.service.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(service.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

// TODO error handling
Future<void> writeServiceACL(AtClient atClient, ServiceACL serviceACL) async {
  final AtKey atKey = AtKey.fromString('${serviceACL.id}.service_acl.policy.sshnp${atClient.getCurrentAtSign()}');
  final String value = jsonEncode(serviceACL.toJson());
  final bool success = await atClient.put(atKey, value, putRequestOptions: PutRequestOptions()..useRemoteAtServer=true);
  print('Success: ${success.toString()} | ${atKey.toString()}: $value');
}

Future<void> main(List<String> args) async {
  final String atSign = '@tastelessbanana';

  AtOnboardingPreference atOnboardingPreference = AtOnboardingPreference();

  AtOnboardingService atOnboardingService = AtOnboardingServiceImpl(atSign, atOnboardingPreference);
  await atOnboardingService.authenticate();

  final AtClient atClient = atOnboardingService.atClient!;

  Client client = Client(id: '1', name: 'Jeremy\'s Client atSign', atSign: '@soccer0');
  writeClient(atClient, client);

  ClientGroup clientGroup = ClientGroup(id: '1', name: 'Atsign Engineers');
  writeClientGroup(atClient, clientGroup);

  ClientGroupMember clientGroupMember = ClientGroupMember(id: '1', clientId: '1', clientGroupId: '1');
  writeClientGroupMember(atClient, clientGroupMember);

  Daemon daemon = Daemon(id: '1', atSign: '@soccer99');
  writeDaemon(atClient, daemon);

  Service service = Service(id: '1', daemonId: '1', deviceName: 'homelab');
  writeService(atClient, service);

  ServiceACL serviceACL1 = ServiceACL(id: '1', serviceId: '1', clientGroupId: '1', permitOpen: 'localhost:22');
  writeServiceACL(atClient, serviceACL1);

  ServiceACL serviceACL2 = ServiceACL(id: '2', serviceId: '1', clientGroupId: '1', permitOpen: 'localhost:3389');
  writeServiceACL(atClient, serviceACL2);
}
