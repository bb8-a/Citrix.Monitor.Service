# Citrix.Monitor.Service

A cross-platform PowerShell module with read-only cmdlets for the Citrix Monitor Service OData API on Citrix Cloud (`https://api.cloud.com/monitorodata`). It gives you machines, sessions, connections, applications, catalogs, delivery groups, logon and load metrics, failure logs, notifications, probes, surveys and more, from the Monitor database behind Citrix Director.

It signs in through the session from [Citrix.Cloud.Authentication](https://github.com/bb8-a/Citrix.Cloud.Authentication), so you connect once with `Connect-CitrixCloud` and every cmdlet reuses that session. The module stores no credentials or tokens of its own.

> Not affiliated with or endorsed by Cloud Software Group or Citrix.

## Features

- 130 cmdlets generated from the published Monitor Service OData API specification (130 operations), in one consistent format
- Read-only: every cmdlet only sends HTTP GET requests
- Standard OData switches on every cmdlet: `-Filter`, `-OrderBy`, `-Top`, `-Skip`, `-Select`, `-Expand`, `-Count` and `-All`
- One sign-in for all of them (see `Citrix.Cloud.Authentication`)
- Detailed verbose logging with a timestamp, the API operation ID, a level and a message
- Clear errors with the HTTP status code and the start of the API error message
- Runs on Windows PowerShell 5.1 and on PowerShell 7 (Windows, macOS and Linux)

## Requirements

- Windows PowerShell 5.1, or PowerShell 7.0 or later
- The `Citrix.Cloud.Authentication` module, version 1.0.0 or later
- A Citrix Cloud API client (Client ID and secret) with access to the Monitor service
- Outbound HTTPS access to `api.cloud.com` (or `api.citrixcloud.jp` for the Japan region)

## Installation

```powershell
git clone https://github.com/bb8-a/Citrix.Cloud.Authentication.git
git clone https://github.com/bb8-a/Citrix.Monitor.Service.git
Import-Module .\Citrix.Cloud.Authentication\Citrix.Cloud.Authentication.psd1
Import-Module .\Citrix.Monitor.Service\Citrix.Monitor.Service.psd1
```

If you downloaded a zip file, run `Get-ChildItem .\Citrix.Monitor.Service -Recurse -File | Unblock-File` first.

## Quick start

```powershell
Import-Module Citrix.Monitor.Service

# UserName = Client ID, Password = Client Secret
Connect-CitrixCloud -CustomerId 'abc123' -Credential (Get-Credential -Message 'Client ID and Secret')

# How many machines are there?
Get-MonitorSrvMachine -Count

# Machines that changed in the last day, only the columns you need
$since = (Get-Date).ToUniversalTime().AddDays(-1).ToString('yyyy-MM-ddTHH:mm:ssZ')
Get-MonitorSrvMachine -Filter "ModifiedDate gt $since" -Select Name, DnsName, LifecycleState -All

# The 20 most recent sessions, newest first
Get-MonitorSrvSession -OrderBy 'StartDate desc' -Top 20

Disconnect-CitrixCloud
```

## How the cmdlets work

- **Names.** `Get-MonitorSrv<Resource>`. The resource is the entity set in the URL, in the singular, so `/Machines` becomes `Get-MonitorSrvMachine` and `/SessionActivitySummaries` becomes `Get-MonitorSrvSessionActivitySummary`.
- **Paging.** The API returns a page at a time. A warning tells you when more results exist. Use `-Top` and `-Skip` to page yourself, or `-All` to follow every next-page link. Combine `-All` with `-Filter` on large tables.
- **Filtering.** `-Filter` takes an OData `$filter` expression. Each cmdlet's help lists the indexed fields; filtering on those keeps queries fast.
- **Counting.** `-Count` returns only the total number of matching items.
- **Expanding.** `-Expand` includes related entities in each item.
- **Times.** Dates are UTC. Use the form `2026-12-01T00:00:00Z` in filters.

## Cmdlets

Use `Get-Help <cmdlet> -Full` for the parameters, indexed fields and examples of each cmdlet.

| Cmdlet | Description |
| --- | --- |
| `Get-MonitorSrvActionSummary` | Get all ActionSummaries. |
| `Get-MonitorSrvActiveApplicationLaunch` | Get all ActiveApplicationLaunches. |
| `Get-MonitorSrvApplication` | Get all Applications. |
| `Get-MonitorSrvApplicationActivitySummary` | Get all ApplicationActivitySummaries. |
| `Get-MonitorSrvApplicationError` | Get all ApplicationErrors. |
| `Get-MonitorSrvApplicationFault` | Get all ApplicationFaults. |
| `Get-MonitorSrvApplicationIdDesktopGroupIdMapping` | Get all ApplicationIdDesktopGroupIdMappings. |
| `Get-MonitorSrvApplicationInstance` | Get all ApplicationInstances. |
| `Get-MonitorSrvApplicationNameId` | Get all ApplicationNameIds. |
| `Get-MonitorSrvApplicationPerformanceMetric` | Get all ApplicationPerformanceMetrics. |
| `Get-MonitorSrvApplicationsUsageSummaryData` | Get all ApplicationsUsageSummaryData. |
| `Get-MonitorSrvAutoScalePrediction` | Get all AutoScalePredictions. |
| `Get-MonitorSrvBlockedUser` | Get all BlockedUsers. |
| `Get-MonitorSrvCatalog` | Get all Catalogs. |
| `Get-MonitorSrvCcMetric` | Get all CcMetrics. |
| `Get-MonitorSrvComponentResourceUtilization` | Get all ComponentResourceUtilizations. |
| `Get-MonitorSrvConnection` | Get all Connections. |
| `Get-MonitorSrvConnectionFailureCategory` | Get all ConnectionFailureCategories. |
| `Get-MonitorSrvConnectionFailureLog` | Get all ConnectionFailureLogs. |
| `Get-MonitorSrvConnectorApplianceChildService` | Get all ConnectorApplianceChildServices. |
| `Get-MonitorSrvConnectorApplianceMetric` | Get all ConnectorApplianceMetrics. |
| `Get-MonitorSrvConnectorApplianceProxyDetail` | Get all ConnectorApplianceProxyDetails. |
| `Get-MonitorSrvDdcMetric` | Get all DdcMetrics. |
| `Get-MonitorSrvDesktopGroup` | Get all DesktopGroups. |
| `Get-MonitorSrvDesktopOSDesktopSummary` | Get all DesktopOSDesktopSummaries. |
| `Get-MonitorSrvDirectorAgent` | Get all DirectorAgent. |
| `Get-MonitorSrvDirectorAgentRegistrationStateHistory` | Get all DirectorAgentRegistrationStateHistory. |
| `Get-MonitorSrvDirectorUIThresholdConfiguration` | Get all DirectorUIThresholdConfiguration. |
| `Get-MonitorSrvEndpointMetric` | Get all EndpointMetrics. |
| `Get-MonitorSrvEndpointSecurityEvent` | Get all EndpointSecurityEvents. |
| `Get-MonitorSrvFailureLogSummary` | Get all FailureLogSummaries. |
| `Get-MonitorSrvGatewayPopInfo` | Get all GatewayPopInfo. |
| `Get-MonitorSrvHistoricalApplicationLaunch` | Get all HistoricalApplicationLaunches. |
| `Get-MonitorSrvHotfix` | Get all Hotfixes. |
| `Get-MonitorSrvHypervisor` | Get all Hypervisors. |
| `Get-MonitorSrvLhcReport` | Get all LhcReport. |
| `Get-MonitorSrvLoadIndex` | Get all LoadIndexes. |
| `Get-MonitorSrvLoadIndexSummary` | Get all LoadIndexSummaries. |
| `Get-MonitorSrvLocationCoordinate` | Get all LocationCoordinates. |
| `Get-MonitorSrvLogOnMetric` | Get all LogOnMetrics. |
| `Get-MonitorSrvLogOnSummary` | Get all LogOnSummaries. |
| `Get-MonitorSrvMachine` | Get all Machines. |
| `Get-MonitorSrvMachineCost` | Get all MachineCosts. |
| `Get-MonitorSrvMachineCostAllocationSummary` | Get all MachineCostAllocationSummaries. |
| `Get-MonitorSrvMachineCostSavingsSummary` | Represents a summary of cost savings for a machine over a specified period. |
| `Get-MonitorSrvMachineDiagnosticAlert` | Get all MachineDiagnosticAlerts. |
| `Get-MonitorSrvMachineDiagnosticInsight` | Get all MachineDiagnosticInsights. |
| `Get-MonitorSrvMachineFailureLog` | Get all MachineFailureLogs. |
| `Get-MonitorSrvMachineHotfixLog` | Get all MachineHotfixLogs. |
| `Get-MonitorSrvMachineInventoryMetric` | Get all MachineInventoryMetrics. |
| `Get-MonitorSrvMachineMetric` | Get all MachineMetric. |
| `Get-MonitorSrvMachineMetricSummary` | Get all MachineMetricSummary. |
| `Get-MonitorSrvMachinePowerActionLog` | Get all MachinePowerActionLogs. |
| `Get-MonitorSrvMachinePowerActionStatus` | Get all MachinePowerActionStatuses. |
| `Get-MonitorSrvMachineSpec` | Get all MachineSpecs. |
| `Get-MonitorSrvMachineSummary` | Get all MachineSummaries. |
| `Get-MonitorSrvMachineTag` | Get all MachineTags. |
| `Get-MonitorSrvMonthlyCostSummary` | Get all MonthlyCostSummaries. |
| `Get-MonitorSrvNotification` | Get all Notifications. |
| `Get-MonitorSrvNotificationActionEmail` | Get all NotificationActionEmails. |
| `Get-MonitorSrvNotificationEmailAddress` | Get all NotificationEmailAddresses. |
| `Get-MonitorSrvNotificationEmailServerConfiguration` | Get all NotificationEmailServerConfigurations. |
| `Get-MonitorSrvNotificationLog` | Get all NotificationsLogs. |
| `Get-MonitorSrvNotificationRule` | Get all NotificationRules. |
| `Get-MonitorSrvNotificationRuleAction` | Get all NotificationRuleActions. |
| `Get-MonitorSrvNotificationRuleGroup` | Get all NotificationRuleGroups. |
| `Get-MonitorSrvNotificationRuleParameter` | Get all NotificationRuleParameters. |
| `Get-MonitorSrvNotificationRuleParameterChangeLog` | Get all NotificationRuleParameterChangeLogs. |
| `Get-MonitorSrvNotificationRuleTarget` | Get all NotificationRuleTargets. |
| `Get-MonitorSrvNotificationRuleTargetValue` | Get all NotificationRuleTargetValues. |
| `Get-MonitorSrvNotificationSnmpConfiguration` | Get all NotificationSnmpConfigurations. |
| `Get-MonitorSrvNotificationTarget` | Get all NotificationTargets. |
| `Get-MonitorSrvNotificationWebhookProfile` | Get all NotificationWebhookProfiles. |
| `Get-MonitorSrvProbeDesktop` | Get all ProbeDesktop. |
| `Get-MonitorSrvProbeEndpoint` | Get all ProbeEndpoints. |
| `Get-MonitorSrvProbeLog` | Get all ProbeLogs. |
| `Get-MonitorSrvProbeLogDesktop` | Get all ProbeLogDesktop. |
| `Get-MonitorSrvProbeResult` | Get all ProbeResults. |
| `Get-MonitorSrvProbeResultDesktop` | Get all ProbeResultDesktop. |
| `Get-MonitorSrvProbeRule` | Get all ProbeRules. |
| `Get-MonitorSrvProbeRuleApplication` | Get all ProbeRuleApplications. |
| `Get-MonitorSrvProbeRuleDesktop` | Get all ProbeRuleDesktop. |
| `Get-MonitorSrvProbeRuleEndpoint` | Get all ProbeRuleEndpoints. |
| `Get-MonitorSrvProbeStage` | Get all ProbeStages. |
| `Get-MonitorSrvProcessDataLimitedMachine` | Get all ProcessDataLimitedMachines. |
| `Get-MonitorSrvPublishedDesktopName` | Get all PublishedDesktopNames. |
| `Get-MonitorSrvPvs` | Get all Pvs. |
| `Get-MonitorSrvPvsMetric` | Get all PvsMetrics. |
| `Get-MonitorSrvReconnectSummary` | Get all ReconnectSummaries. |
| `Get-MonitorSrvResourceUtilization` | Get all ResourceUtilization. |
| `Get-MonitorSrvResourceUtilizationSummary` | Get all ResourceUtilizationSummary. |
| `Get-MonitorSrvResourceUtilizationSummaryLatestMapping` | Get all ResourceUtilizationSummaryLatestMapping. |
| `Get-MonitorSrvServerOSDesktopSummary` | Get all ServerOSDesktopSummaries. |
| `Get-MonitorSrvServiceContinuityMetric` | Get all ServiceContinuityMetrics. |
| `Get-MonitorSrvSession` | Get all Sessions. |
| `Get-MonitorSrvSessionAccessDenied` | Get all SessionAccessDenied. |
| `Get-MonitorSrvSessionActivitySummary` | Get all SessionActivitySummaries. |
| `Get-MonitorSrvSessionAutoReconnect` | Get all SessionAutoReconnects. |
| `Get-MonitorSrvSessionLogonMetric` | Get all SessionLogonMetrics. |
| `Get-MonitorSrvSessionMetric` | Get all SessionMetrics. |
| `Get-MonitorSrvSessionMetricsLatest` | Get all SessionMetricsLatest. |
| `Get-MonitorSrvSessionPerformanceSummary` | Get all SessionPerformanceSummaries. |
| `Get-MonitorSrvSessionRecordingServer` | Get all SessionRecordingServers. |
| `Get-MonitorSrvSessionScoreMetric` | Get all SessionScoreMetrics. |
| `Get-MonitorSrvSfMetric` | Get all SfMetrics. |
| `Get-MonitorSrvSpaApplication` | Get all SpaApplications. |
| `Get-MonitorSrvSpaConnectorApplianceAppServerMetric` | Get all SpaConnectorApplianceAppServerMetrics. |
| `Get-MonitorSrvSpaConnectorApplianceMetric` | Get all SpaConnectorApplianceMetrics. |
| `Get-MonitorSrvSpaEnumeration` | Get all SpaEnumerations. |
| `Get-MonitorSrvSpaEnumerationApplication` | Get all SpaEnumerationApplications. |
| `Get-MonitorSrvSpaGoogleLoginActivity` | Get all SpaGoogleLoginActivities. |
| `Get-MonitorSrvSpaLatencyMetric` | Get all SpaLatencyMetrics. |
| `Get-MonitorSrvSpaSession` | Get all SpaSessions. |
| `Get-MonitorSrvSurvey` | Get all Surveys. |
| `Get-MonitorSrvSurveyAnswer` | Get all SurveyAnswers. |
| `Get-MonitorSrvSurveyAnswerFreetext` | Get all SurveyAnswerFreetexts. |
| `Get-MonitorSrvSurveyDGScope` | Get all SurveyDGScopes. |
| `Get-MonitorSrvSurveyOptionQuestionValue` | Get all SurveyOptionQuestionValues. |
| `Get-MonitorSrvSurveyQuestion` | Get all SurveyQuestions. |
| `Get-MonitorSrvSurveyResponse` | Get all SurveyResponses. |
| `Get-MonitorSrvSurveyScope` | Get all SurveyScopes. |
| `Get-MonitorSrvTag` | Get all Tags. |
| `Get-MonitorSrvTaskLog` | Get all TaskLogs. |
| `Get-MonitorSrvUCAppsOptimizationSummary` | Get all UCAppsOptimizationSummaries. |
| `Get-MonitorSrvUser` | Get all Users. |
| `Get-MonitorSrvUserMachineLogSummary` | Get all UserMachineLogSummaries. |
| `Get-MonitorSrvUserResourceUtilizationSummary` | Get all UserResourceUtilizationSummary. |
| `Get-MonitorSrvVdaAdvisorDataPoint` | Get all VdaAdvisorDataPoints. |
| `Get-MonitorSrvVdaCollectionRun` | Get all VdaCollectionRuns. |
| `Get-MonitorSrvVdaHealthMetric` | Get all VdaHealthMetrics. |

## Using it with other modules

| Module | Purpose |
| --- | --- |
| [Citrix.Cloud.Authentication](https://github.com/bb8-a/Citrix.Cloud.Authentication) | Required. Signs in and shares the session. |
| [Citrix.Daas](https://github.com/bb8-a/Citrix.Daas) | Manage the site: catalogs, delivery groups, machines, policies. |
| [Citrix.Cloud](https://github.com/bb8-a/Citrix.Cloud) | Citrix Cloud platform APIs: administrators, Connectors, resource locations, licensing. |

## Repository layout

```
Citrix.Monitor.Service/
  Citrix.Monitor.Service.psd1   Module manifest
  Citrix.Monitor.Service.psm1   Loads the files below and exports the public cmdlets
  LICENSE
  README.md
  private/                      Private helper (priv_Invoke-MonitorSrvRequest.ps1)
  public/                       One file per cmdlet (func_<Verb-Noun>.ps1)
```

The module loads every `priv_*.ps1` file, then every `func_*.ps1` file, and exports a function for each public file. Keep `FunctionsToExport` in the manifest in step with the files in `public/`.

## Verbose logging

Add `-Verbose` to any cmdlet to see what it is doing. Each line has this form:

```
timestamp,OperationId,Level,Message
```

`Level` is `Information`, `Success` or `Error`. The log never contains tokens.

## License

MIT. See [LICENSE](LICENSE).
