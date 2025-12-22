# npa_notes

## npa.dart

These are my notes trying to understand NPA (NoPorts Admin) in noports_core

- NPARequestHandler (abstract class; has to be extended)
  - Future<NPAAuthCheckResponse> doAuthCheck(NPAAuthCheckRequest request)
    - Give it a CheckRequest --> a constructed request for access
  - In return, you get a CheckResponse --> a constructed response for access (e.g. Y/N)
    - NPA implements AtRpcCallbacks (abstract class; has to be extended) 
    - NPA represents an abstract Policy Service
    - The goal of a Policy Service is to receive requests regarding policy then act upon it.
    - For example, a request could be a "Can user X access resource Y?" and Policy Service would return a response.
    - Another example, a request could be "Change Policy rule A" and Policy Service would act accordingly.

- NPA
  - abstract AtSignLogger logger
  - abstract AtClient atClient
  - abstract final String homeDirectory
  - String get authorizerAtSign --> realistically should always be atClient.getCurrentAtSign()
    - This is the atSign that will be creating the keys and be the sharedBy AtSign
    - abstract final String loggingAtSign
    - This is the atSign that logging notifications will be sent to...
    - notification key structure: {@loggingAtSign}:{timestamp}.logs.policy{@authorizerAtSign}
  - Set<String> daemonAtSigns --> a set of atSigns that are used to filter the notifications (Policy Service will only respond to notifications sent by these atSigns)
    - NPARequestHandler get handler --> NPARequestHandler is a class that has one abstract method: doAuthCheck
    - NPA.fromCommandLineArgs(...) --> a quick way to create an NPAImpl instance from command line arguments. Uses NPAParams to parse args.
    - Future<void> start() --> starts the NPA service.

## npa_rpcs.dart

- NPAAuthCheckRequest --> class that represents an Auth request
  - final String daemonAtSign --> the atSign sending the request to the policy service
  - final String daemonDeviceName --> the particular device sending the request to the policy service
  - final String daemonDeviceGroup --> the group (if it exists)
  - final String clientAtSign --> the client AtSign who is prompting the daemon to send this whole request in the first place. For example we have @npt who wants to initiate a connection with @sshnpd. So @sshnpd (daemonAtSign) sends a request to @policy where clientAtSign = @nptthe client AtSign who is prompting the daemon to send this whole request in the first place. For example we have @npt who wants to initiate a connection with @sshnpd. So @sshnpd (daemonAtSign) sends a request to @policy where clientAtSign = @npt.
- NPAAuthCheckResponse --> class that represents an Auth response
  - final bool authorized
  - final String? message
  - final List<String> permitOpen;
  - This just represents that @policy sends to @sshnpd based no the NPAAuthCheckRequest

## admin/impl.dart
- PolicyServiceWithAtClient extends PolicyServiceInMem
  - Listens for *.groups.policy.sshnp notifications --> represents policy requests (from sshnpd to policy service)
  - Listens for *.logs.policy.sshnp notifications --> represents policy logs (from sshnpd to policy service)
  - Listens for *.devices.policy.sshnp notifications --> device heartbeat (from sshnpd to policy service letting it know it's alive)
  - Stores {maxGroupId}.groups.policy.sshnp{@policy} AtKeys --> holds policy rules (e.g. 1.groups.policy.sshnp@policy)
    - When program is started, these keys are loaded into memory cache 

## npp_atserver.dart
- Uses NPAImpl
  - NPAImpl uses admin/impl.dart 
- Implementation of policy service



## npp_atserver_v2_repl.dart

- "V" -> View Policy Rules
- "A" -> Add Policy Rule

