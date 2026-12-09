function Get-MonitorSrvMachine
{
<#
    .SYNOPSIS
        Get all Machines.

    .DESCRIPTION
        Represents a Machine in the site.

        GET /Machines on the Citrix Monitor Service OData API (OperationId: Machines). The cmdlet returns the items one by one.

        Items are returned a page at a time. Use -Top and -Skip to page yourself, or -All to follow every next-page link.
        Use -Count to get only the number of matching items.

        Properties of each item:
        Id, Sid, Name, DnsName, LifecycleState, IPAddress, HostedMachineId, HostingServerName, HostedMachineName,
        IsAssigned, IsInMaintenanceMode, IsPendingUpdate, AgentVersion, AssociatedUserFullNames,
        AssociatedUserNames, AssociatedUserUPNs, CurrentRegistrationState, RegistrationStateChangeDate,
        LastDeregisteredCode, LastDeregisteredDate, CurrentPowerState, CurrentSessionCount, ControllerDnsName,
        PoweredOnDate, PowerStateChangeDate, FunctionalLevel, FailureDate, WindowsConnectionSetting, IsPreparing,
        FaultState, OSType, CurrentLoadIndexId, CatalogId, DesktopGroupId, HypervisorId, LastPowerActionType,
        LastPowerActionReason, LastPowerActionFailureReason, LastPowerActionCompletedDate, LastUpgradeState,
        LastUpgradeStateChangeDate, Tags, Hash, MachineRole, CreatedDate, ModifiedDate, CurrentLoadIndex, Catalog,
        DesktopGroup, Hypervisor, MachineCost, Sessions, ConnectionFailureLogs, LoadIndex, ResourceUtilization,
        ProcessInfo, ProcessUtilization, ProcessUtilizationMinuteSummary, ProcessUtilizationHourSummary,
        ProcessUtilizationDaySummary, MachineFailures, MachineMetric, MachineMetricSummary, MachineHotfixLogs,
        ApplicationFaults, ApplicationErrors, HistoricalApplicationLaunches, ActiveApplicationLaunches

        The Monitor Service API is served from the "monitorodata" path of your Citrix Cloud API host (api.cloud.com, or api.citrixcloud.jp in the Japan region). The cmdlet uses the host of the
        Connect-CitrixCloud session; use -BaseUri to override it. The API is read-only.

        Authentication uses the session created by Connect-CitrixCloud (from the Citrix.Cloud.Authentication module). Run Connect-CitrixCloud first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Filter
        An OData $filter expression, for example "ModifiedDate gt 2024-12-01T00:00:00Z and ModifiedDate lt 2024-12-02T00:00:00Z".
        Please use the indexed fields for the filter to improve the performance. Indexed fields: CatalogId,
        HypervisorId, DesktopGroupId, MachineRole, Hash, Name, ModifiedDate, CurrentLoadIndexId.

    .PARAMETER OrderBy
        One or more OData $orderby terms, for example "ModifiedDate desc".

    .PARAMETER Top
        The maximum number of items to return ($top).

    .PARAMETER Skip
        The number of items to skip ($skip).

    .PARAMETER Select
        The names of the properties to return ($select). Fewer properties means a faster, smaller response.

    .PARAMETER Expand
        The names of related entities to include in each item ($expand).

    .PARAMETER All
        Follows the next-page links and returns every matching item. Large data sets can take a long time and use a lot of memory; combine -All with -Filter.

    .PARAMETER Count
        Returns only the total number of items that match -Filter, as a number ($count=true).

    .PARAMETER CustomerId
        The customer ID sent in the Citrix-CustomerId header. Defaults to the customer ID of the current session.

    .PARAMETER BaseUri
        The base URI of the Monitor Service API, for example https://api.cloud.com/monitorodata. Defaults to the host of the current session plus /monitorodata.

    .EXAMPLE
        PS C:\> Get-MonitorSrvMachine -Top 10

        Returns the first 10 items.

    .EXAMPLE
        PS C:\> Get-MonitorSrvMachine -Filter 'ModifiedDate gt 2024-12-01T00:00:00Z and ModifiedDate lt 2024-12-02T00:00:00Z' -All

        Returns every item that matches the OData filter.

    .EXAMPLE
        PS C:\> Get-MonitorSrvMachine -Count

        Returns the total number of items.

    .INPUTS
        None. This cmdlet does not accept pipeline input.

    .OUTPUTS
        System.Management.Automation.PSCustomObject, or System.Int64 when -Count is used.

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.

    .LINK
        Connect-CitrixCloud

    .LINK
        https://developer-docs.citrix.com/en-us/monitor-service-odata-api/overview
#>
    [CmdletBinding(DefaultParameterSetName = 'Items', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/monitor-service-odata-api/overview')]
    [OutputType([System.Management.Automation.PSCustomObject], [System.Int64])]
    param
    (
        [Parameter(ParameterSetName = 'Items')]
        [Parameter(ParameterSetName = 'Count')]
        [ValidateNotNullOrEmpty()]
        [string]$Filter,
        [Parameter(ParameterSetName = 'Items')]
        [ValidateNotNullOrEmpty()]
        [string[]]$OrderBy,
        [Parameter(ParameterSetName = 'Items')]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$Top,
        [Parameter(ParameterSetName = 'Items')]
        [ValidateRange(0, [int]::MaxValue)]
        [int]$Skip,
        [Parameter(ParameterSetName = 'Items')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Select,
        [Parameter(ParameterSetName = 'Items')]
        [ValidateNotNullOrEmpty()]
        [string[]]$Expand,
        [Parameter(ParameterSetName = 'Items')]
        [switch]$All,
        [Parameter(ParameterSetName = 'Count', Mandatory)]
        [switch]$Count,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$CustomerId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "Machines"
        $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start $cmdName (ParameterSet: $($PSCmdlet.ParameterSetName)).")
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Begin block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Begin block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
    process
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start process block.")
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('Filter')) { $zQuery['$filter'] = $Filter }
            if ($PSBoundParameters.ContainsKey('OrderBy')) { $zQuery['$orderby'] = ($OrderBy -join ',') }
            if ($PSBoundParameters.ContainsKey('Top')) { $zQuery['$top'] = $Top }
            if ($PSBoundParameters.ContainsKey('Skip')) { $zQuery['$skip'] = $Skip }
            if ($PSBoundParameters.ContainsKey('Select')) { $zQuery['$select'] = ($Select -join ',') }
            if ($PSBoundParameters.ContainsKey('Expand')) { $zQuery['$expand'] = ($Expand -join ',') }
            if ($PSCmdlet.ParameterSetName -eq 'Count')
            {
                # One item is enough: the total comes back in @odata.count
                $zQuery['$count'] = $true
                $zQuery['$top'] = 1
            }
            $zArgs = @{ OperationId = $operationId; Path = '/Machines'; Query = $zQuery }
            if ($PSBoundParameters.ContainsKey('CustomerId')) { $zArgs['CustomerId'] = $CustomerId }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            if ($All) { $zArgs['All'] = $true }
            $zResult = Invoke-MonitorSrvRequest @zArgs
            $zCount = 0
            if ($PSCmdlet.ParameterSetName -eq 'Count')
            {
                $zTotal = $null
                if ($null -ne $zResult -and $zResult -isnot [string]) { $zTotal = $zResult.PSObject.Properties['@odata.count'] }
                if (-not $zTotal)
                {
                    throw 'The response did not include a total count (@odata.count).'
                }
                $zCount = 1
                $PSCmdlet.WriteObject([long]$zTotal.Value)
            }
            elseif ($null -ne $zResult)
            {
                $zValue = $null
                if ($zResult -isnot [string]) { $zValue = $zResult.PSObject.Properties['value'] }
                if ($zValue)
                {
                    foreach ($zItem in @($zValue.Value))
                    {
                        $zCount++
                        $PSCmdlet.WriteObject($zItem)
                    }
                    $zLink = $zResult.PSObject.Properties['@odata.nextLink']
                    if ($zLink -and -not [string]::IsNullOrEmpty([string]$zLink.Value) -and -not $PSBoundParameters.ContainsKey('Top'))
                    {
                        $PSCmdlet.WriteWarning('More results are available. Use -All to return every item, or page with -Top and -Skip.')
                    }
                }
                else
                {
                    $zCount = 1
                    $PSCmdlet.WriteObject($zResult)
                }
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Returned $zCount object(s).")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Process block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $err = $_
            $statusCode = $null
            $retryAfter = $null
            $resp = $err.Exception.Response
            if ($resp)
            {
                $statusCode = [int]$resp.StatusCode
                if ($statusCode -eq 429)
                {
                    if ($resp.Headers -is [System.Net.WebHeaderCollection])
                    {
                        $retryAfter = $resp.Headers['Retry-After']
                    }
                    elseif ($resp.Headers.RetryAfter -and $resp.Headers.RetryAfter.Delta)
                    {
                        $retryAfter = $resp.Headers.RetryAfter.Delta.TotalSeconds
                    }
                }
            }
            $detail = $err.Exception.Message
            $errorBody = $null
            if ($err.ErrorDetails -and $err.ErrorDetails.Message)
            {
                $errorBody = [string]$err.ErrorDetails.Message
            }
            elseif ($resp -and ($resp | Get-Member -Name GetResponseStream -ErrorAction SilentlyContinue))
            {
                try
                {
                    $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
                    $errorBody = $reader.ReadToEnd()
                    $reader.Dispose()
                }
                catch
                {
                    $errorBody = $null
                }
            }
            if ($statusCode) { $detail = 'HTTP {0}: {1}' -f $statusCode, $detail }
            if ($errorBody)
            {
                $errorBody = ($errorBody -replace '\s+', ' ').Trim()
                if ($errorBody.Length -gt 500) { $errorBody = $errorBody.Substring(0, 500) }
                $detail = '{0} - {1}' -f $detail, $errorBody
            }
            if ($retryAfter) { $detail = '{0} (rate limited, retry after {1} s)' -f $detail, $retryAfter }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Process block failed: $detail")
            $PSCmdlet.ThrowTerminatingError($err)
        }
        finally
        {
            $sw.Stop()
        }
    }
    end
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start end block.")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,End block completed in $($sw.ElapsedMilliseconds) ms. Finished $cmdName.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,End block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
}
