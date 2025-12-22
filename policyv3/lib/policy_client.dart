
import 'dart:convert';

import 'package:at_client/at_client.dart';
import 'package:policyv2/models.dart';

class PolicyOperation {
  final Map<String, dynamic> atRpcPayload;
  PolicyOperation({required this.atRpcPayload});

  factory PolicyOperation.getAllClients() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allClients',
        'value': {},
      },
    );
  }

  factory PolicyOperation.getAllClientGroups() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allClientGroups',
        'value': {},
      },
    );
  } 

  factory PolicyOperation.getAllClientGroupMembers() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allClientGroupMembers',
        'value': {},
      },
    );
  } 

  factory PolicyOperation.getAllDaemons() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allDaemons',
        'value': {},
      },
    );
  } 

  factory PolicyOperation.getAllServices() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allServices',
        'value': {},
      },
    );
  } 

  factory PolicyOperation.getAllServiceACLs() {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'get',
        'target': 'allServiceACLs',
        'value': {},
      },
    );
  } 

  factory PolicyOperation.putClient(final Client client) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'Client',
        'value': client.toJson().toString(),
      },
    );
  }

  factory PolicyOperation.putClientGroup(final ClientGroup clientGroup) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'ClientGroup',
        'value': clientGroup.toJson().toString(),
      },
    );
  }

  factory PolicyOperation.putClientGroupMember(final ClientGroupMember clientGroupMember) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'ClientGroupMember',
        'value': clientGroupMember.toJson().toString(),
      },
    );
  }

  factory PolicyOperation.putDaemon(final Daemon daemon) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'Daemon',
        'value': daemon.toJson().toString(),
      },
    );
  }

  factory PolicyOperation.putService(final Service service) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'Service',
        'value': service.toJson().toString(),
      },
    );
  }

  factory PolicyOperation.putServiceACL(final ServiceACL serviceACL) {
    return PolicyOperation(
      atRpcPayload: {
        'operation': 'put',
        'target': 'ServiceACL',
        'value': serviceACL.toJson().toString(),
      }
    );
  }

}

class PolicyClient {
  late AtRpcClient _atRpcClient;

  PolicyClient({
    required final AtClient atClient,
    required final String serverAtSign}) {
    _atRpcClient = AtRpcClient(
      serverAtsign: serverAtSign,
      atClient: atClient,
      baseNameSpace: 'sshnp',
      domainNameSpace: 'policy');
  }

  Future<Set<Client>> getClients() async {
    final requestPayload = PolicyOperation.getAllClients().atRpcPayload;
    final response = await _atRpcClient.call(requestPayload);

  }

  Future<Set<ClientGroup>> getClientGroups() async {
    final Map<String, dynamic> payload = PolicyOperation.getAllClientGroups().atRpcPayload;
    Map<String, dynamic> response = await _atRpcClient.call(payload);
    if(response['success']) {
      throw Exception('Success is false: ${response.toString()}');
    }
    return (response['value'] as List)
      .cast<Map<String, dynamic>>()
      .map(ClientGroup.fromJson)
      .toSet();
  }

  
  Future<Set<ClientGroupMember>> getClientGroupMembers() async {
    final Map<String, dynamic> payload = PolicyOperation.getAllClientGroupMembers().atRpcPayload;
    Map<String, dynamic> response = await _atRpcClient.call(payload);
    if(response['success']) {
      throw Exception('Success is false: ${response.toString()}');
    }
    return (response['value'] as List)
      .cast<Map<String, dynamic>>()
      .map(ClientGroupMember.fromJson)
      .toSet();
  }

  Future<Set<Daemon>> getDaemons() async {
    final Map<String, dynamic> payload = PolicyOperation.getAllDaemons().atRpcPayload;
    Map<String, dynamic> response = await _atRpcClient.call(payload);
    if(response['success']) {
      throw Exception('Success is false: ${response.toString()}');
    }
    return (response['value'] as List)
      .cast<Map<String, dynamic>>()
      .map(Daemon.fromJson)
      .toSet();
  }

  Future<Set<Service>> getServices() async {
    final Map<String, dynamic> payload = PolicyOperation.getAllServices().atRpcPayload;
    Map<String, dynamic> response = await _atRpcClient.call(payload);
    if(response['success']) {
      throw Exception('Success is false: ${response.toString()}');
    }
    return (response['value'] as List)
      .cast<Map<String, dynamic>>()
      .map(Service.fromJson)
      .toSet();
  }

  Future<Set<ServiceACL>> getServiceACLs() async {
    final Map<String, dynamic> payload = PolicyOperation.getAllServiceACLs().atRpcPayload;
    Map<String, dynamic> response = await _atRpcClient.call(payload);
    if(response['success']) {
      throw Exception('Success is false: ${response.toString()}');
    }
    return (response['value'] as List)
      .cast<Map<String, dynamic>>()
      .map(ServiceACL.fromJson)
      .toSet();
  }
}

