import 'package:at_client/at_client.dart';
import 'package:at_onboarding_cli/at_onboarding_cli.dart';
import 'package:policyv2/models.dart';
import 'package:policyv2/policy_service.dart';

Future<void> main(List<String> args) async {
  final String atSign = '@tastelessbanana';

  AtOnboardingPreference atOnboardingPreference = AtOnboardingPreference();

  AtOnboardingService atOnboardingService = AtOnboardingServiceImpl(atSign, atOnboardingPreference);
  await atOnboardingService.authenticate();

  final AtClient atClient = atOnboardingService.atClient!;
  final PolicyService policyService = PolicyService(atClient: atClient);
  policyService.init();
  policyService.cache.putClient(Client(name: 'Jeremy', atSign: '@jeremy'));
  policyService.start();

}

