@{
    # Script module file associated with this manifest
    RootModule = 'Citrix.Monitor.Service.psm1'

    # Version number of this module
    ModuleVersion = '1.0.0.0'

    # Supported PSEditions (Windows PowerShell 5.1 = Desktop, PowerShell 7 = Core)
    CompatiblePSEditions = @('Desktop', 'Core')

    # ID used to uniquely identify this module
    GUID = '591b6d6f-0fbd-41e4-b43d-1a2bca798f58'

    # Author of this module
    Author = 'Oort Cloud Systems'

    # Company or vendor of this module
    CompanyName = 'Oort Cloud Systems'

    # Copyright statement for this module
    Copyright = '(c) 2024-2026 Oort Cloud Systems. All rights reserved. Licensed under the MIT License.'

    # Description of the functionality provided by this module
    Description = 'Read-only cmdlets for the Citrix Monitor Service OData API: machines, sessions, connections, applications, catalogs, delivery groups, logon and load metrics, failure logs, notifications, probes and surveys (130 cmdlets). Signs in through the Citrix.Cloud.Authentication session. Not affiliated with or endorsed by Cloud Software Group or Citrix.'

    # Minimum version of the PowerShell engine required by this module
    PowerShellVersion = '5.1'

    # Modules that must be imported into the global environment prior to importing this module
    RequiredModules = @(
        @{ ModuleName = 'Citrix.Cloud.Authentication'; ModuleVersion = '1.0.0.1' }
    )

    # Functions to export from this module. Keep this list in step with the files in the public folder.
    FunctionsToExport = @(
        'Get-MonitorSrvActionSummary'
        'Get-MonitorSrvActiveApplicationLaunch'
        'Get-MonitorSrvApplication'
        'Get-MonitorSrvApplicationActivitySummary'
        'Get-MonitorSrvApplicationError'
        'Get-MonitorSrvApplicationFault'
        'Get-MonitorSrvApplicationIdDesktopGroupIdMapping'
        'Get-MonitorSrvApplicationInstance'
        'Get-MonitorSrvApplicationNameId'
        'Get-MonitorSrvApplicationPerformanceMetric'
        'Get-MonitorSrvApplicationsUsageSummaryData'
        'Get-MonitorSrvAutoScalePrediction'
        'Get-MonitorSrvBlockedUser'
        'Get-MonitorSrvCatalog'
        'Get-MonitorSrvCcMetric'
        'Get-MonitorSrvComponentResourceUtilization'
        'Get-MonitorSrvConnection'
        'Get-MonitorSrvConnectionFailureCategory'
        'Get-MonitorSrvConnectionFailureLog'
        'Get-MonitorSrvConnectorApplianceChildService'
        'Get-MonitorSrvConnectorApplianceMetric'
        'Get-MonitorSrvConnectorApplianceProxyDetail'
        'Get-MonitorSrvDdcMetric'
        'Get-MonitorSrvDesktopGroup'
        'Get-MonitorSrvDesktopOSDesktopSummary'
        'Get-MonitorSrvDirectorAgent'
        'Get-MonitorSrvDirectorAgentRegistrationStateHistory'
        'Get-MonitorSrvDirectorUIThresholdConfiguration'
        'Get-MonitorSrvEndpointMetric'
        'Get-MonitorSrvEndpointSecurityEvent'
        'Get-MonitorSrvFailureLogSummary'
        'Get-MonitorSrvGatewayPopInfo'
        'Get-MonitorSrvHistoricalApplicationLaunch'
        'Get-MonitorSrvHotfix'
        'Get-MonitorSrvHypervisor'
        'Get-MonitorSrvLhcReport'
        'Get-MonitorSrvLoadIndex'
        'Get-MonitorSrvLoadIndexSummary'
        'Get-MonitorSrvLocationCoordinate'
        'Get-MonitorSrvLogOnMetric'
        'Get-MonitorSrvLogOnSummary'
        'Get-MonitorSrvMachine'
        'Get-MonitorSrvMachineCost'
        'Get-MonitorSrvMachineCostAllocationSummary'
        'Get-MonitorSrvMachineCostSavingsSummary'
        'Get-MonitorSrvMachineDiagnosticAlert'
        'Get-MonitorSrvMachineDiagnosticInsight'
        'Get-MonitorSrvMachineFailureLog'
        'Get-MonitorSrvMachineHotfixLog'
        'Get-MonitorSrvMachineInventoryMetric'
        'Get-MonitorSrvMachineMetric'
        'Get-MonitorSrvMachineMetricSummary'
        'Get-MonitorSrvMachinePowerActionLog'
        'Get-MonitorSrvMachinePowerActionStatus'
        'Get-MonitorSrvMachineSpec'
        'Get-MonitorSrvMachineSummary'
        'Get-MonitorSrvMachineTag'
        'Get-MonitorSrvMonthlyCostSummary'
        'Get-MonitorSrvNotification'
        'Get-MonitorSrvNotificationActionEmail'
        'Get-MonitorSrvNotificationEmailAddress'
        'Get-MonitorSrvNotificationEmailServerConfiguration'
        'Get-MonitorSrvNotificationLog'
        'Get-MonitorSrvNotificationRule'
        'Get-MonitorSrvNotificationRuleAction'
        'Get-MonitorSrvNotificationRuleGroup'
        'Get-MonitorSrvNotificationRuleParameter'
        'Get-MonitorSrvNotificationRuleParameterChangeLog'
        'Get-MonitorSrvNotificationRuleTarget'
        'Get-MonitorSrvNotificationRuleTargetValue'
        'Get-MonitorSrvNotificationSnmpConfiguration'
        'Get-MonitorSrvNotificationTarget'
        'Get-MonitorSrvNotificationWebhookProfile'
        'Get-MonitorSrvProbeDesktop'
        'Get-MonitorSrvProbeEndpoint'
        'Get-MonitorSrvProbeLog'
        'Get-MonitorSrvProbeLogDesktop'
        'Get-MonitorSrvProbeResult'
        'Get-MonitorSrvProbeResultDesktop'
        'Get-MonitorSrvProbeRule'
        'Get-MonitorSrvProbeRuleApplication'
        'Get-MonitorSrvProbeRuleDesktop'
        'Get-MonitorSrvProbeRuleEndpoint'
        'Get-MonitorSrvProbeStage'
        'Get-MonitorSrvProcessDataLimitedMachine'
        'Get-MonitorSrvPublishedDesktopName'
        'Get-MonitorSrvPvs'
        'Get-MonitorSrvPvsMetric'
        'Get-MonitorSrvReconnectSummary'
        'Get-MonitorSrvResourceUtilization'
        'Get-MonitorSrvResourceUtilizationSummary'
        'Get-MonitorSrvResourceUtilizationSummaryLatestMapping'
        'Get-MonitorSrvServerOSDesktopSummary'
        'Get-MonitorSrvServiceContinuityMetric'
        'Get-MonitorSrvSession'
        'Get-MonitorSrvSessionAccessDenied'
        'Get-MonitorSrvSessionActivitySummary'
        'Get-MonitorSrvSessionAutoReconnect'
        'Get-MonitorSrvSessionLogonMetric'
        'Get-MonitorSrvSessionMetric'
        'Get-MonitorSrvSessionMetricsLatest'
        'Get-MonitorSrvSessionPerformanceSummary'
        'Get-MonitorSrvSessionRecordingServer'
        'Get-MonitorSrvSessionScoreMetric'
        'Get-MonitorSrvSfMetric'
        'Get-MonitorSrvSpaApplication'
        'Get-MonitorSrvSpaConnectorApplianceAppServerMetric'
        'Get-MonitorSrvSpaConnectorApplianceMetric'
        'Get-MonitorSrvSpaEnumeration'
        'Get-MonitorSrvSpaEnumerationApplication'
        'Get-MonitorSrvSpaGoogleLoginActivity'
        'Get-MonitorSrvSpaLatencyMetric'
        'Get-MonitorSrvSpaSession'
        'Get-MonitorSrvSurvey'
        'Get-MonitorSrvSurveyAnswer'
        'Get-MonitorSrvSurveyAnswerFreetext'
        'Get-MonitorSrvSurveyDGScope'
        'Get-MonitorSrvSurveyOptionQuestionValue'
        'Get-MonitorSrvSurveyQuestion'
        'Get-MonitorSrvSurveyResponse'
        'Get-MonitorSrvSurveyScope'
        'Get-MonitorSrvTag'
        'Get-MonitorSrvTaskLog'
        'Get-MonitorSrvUCAppsOptimizationSummary'
        'Get-MonitorSrvUser'
        'Get-MonitorSrvUserMachineLogSummary'
        'Get-MonitorSrvUserResourceUtilizationSummary'
        'Get-MonitorSrvVdaAdvisorDataPoint'
        'Get-MonitorSrvVdaCollectionRun'
        'Get-MonitorSrvVdaHealthMetric'
    )

    # Cmdlets, variables and aliases are not exported. Use explicit empty arrays rather than wildcards.
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()

    # Private data to pass to the module specified in RootModule
    PrivateData = @{
        PSData = @{
            # Tags applied to this module. These help with module discovery in online galleries.
            Tags = @('Citrix', 'CitrixCloud', 'Monitor', 'MonitorService', 'OData', 'CVAD', 'DaaS', 'REST', 'API', 'Sessions', 'Machines', 'Windows', 'Linux', 'macOS', 'PSEdition_Desktop', 'PSEdition_Core')

            # A URL to the license for this module
            LicenseUri = 'https://github.com/bb8-a/Citrix.Monitor.Service/blob/main/LICENSE'

            # A URL to the main website for this project
            ProjectUri = 'https://github.com/bb8-a/Citrix.Monitor.Service'

            # Release notes for this module
            ReleaseNotes = 'Initial release. 130 read-only cmdlets generated from the Citrix Monitor Service OData API specification (130 operations).'
        }
    }

    # HelpInfo URI of this module
    # HelpInfoURI = ''
}
