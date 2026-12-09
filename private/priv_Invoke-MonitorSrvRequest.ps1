function Invoke-MonitorSrvRequest
{
    <#
    .SYNOPSIS
        Sends one GET request to the Citrix Monitor Service OData API (private helper for the Citrix.Monitor.Service cmdlets).

    .DESCRIPTION
        Builds the URL, headers and OData query string, sends the request with Invoke-WebRequest, follows @odata.nextLink
        when -All is used, and returns the parsed JSON. The next-page link is never requested as given: only its query
        string is reused against the host of this session, so the bearer token is never sent to another host.

        This helper is not exported. Authentication comes from the Citrix.Cloud.Authentication session.

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.
    #>
    [CmdletBinding()]
    param
    (
        [Parameter(Mandatory)]
        [string]$OperationId,
        [Parameter(Mandatory)]
        [string]$Path,
        [System.Collections.IDictionary]$Query,
        [string]$CustomerId,
        [string]$BaseUri,
        [switch]$All
    )
    $now = { [DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz') }
    # Get-CitrixAuthHeader throws a clear error if there is no session or the token has expired
    $headers = Get-CitrixAuthHeader
    $cloudSession = Get-CitrixCloudSession
    $effectiveCustomerId = $cloudSession.CustomerId
    if (-not [string]::IsNullOrWhiteSpace($CustomerId))
    {
        $effectiveCustomerId = $CustomerId
    }
    if ([string]::IsNullOrWhiteSpace([string]$effectiveCustomerId))
    {
        throw 'No customer ID is available. Use -CustomerId or connect with Connect-CitrixCloud -CustomerId.'
    }
    $root = '{0}/monitorodata' -f $cloudSession.BaseUri.TrimEnd('/')
    if (-not [string]::IsNullOrWhiteSpace($BaseUri))
    {
        $root = $BaseUri.TrimEnd('/')
    }
    $transactionId = [guid]::NewGuid().ToString()
    $headers['Citrix-CustomerId'] = [string]$effectiveCustomerId
    $headers['Citrix-TransactionId'] = $transactionId
    $headers['Accept'] = 'application/json'
    $rawQuery = $null
    if ($Query -and $Query.Count -gt 0)
    {
        $pairs = New-Object System.Collections.Generic.List[string]
        foreach ($key in $Query.Keys)
        {
            $value = $Query[$key]
            if ($value -is [bool])
            {
                $value = $value.ToString().ToLowerInvariant()
            }
            # '$' stays readable in the OData option names ($filter, $top, ...)
            $pairs.Add(('{0}={1}' -f ([System.Uri]::EscapeDataString($key)).Replace('%24', '$'), [System.Uri]::EscapeDataString([string]$value)))
        }
        $rawQuery = $pairs -join '&'
    }
    $requestParams = @{ Method = 'Get'; Headers = $headers; ErrorAction = 'Stop' }
    if ($PSVersionTable.PSVersion.Major -lt 6)
    {
        $requestParams['UseBasicParsing'] = $true
    }
    $collected = New-Object System.Collections.Generic.List[object]
    $parsed = $null
    $pageCount = 0
    do
    {
        $uri = '{0}{1}' -f $root, $Path
        if ($rawQuery)
        {
            $uri = '{0}?{1}' -f $uri, $rawQuery
        }
        $requestParams['Uri'] = $uri
        $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,Request GET $uri (CustomerId: $effectiveCustomerId, TransactionId: $transactionId).")
        $response = Invoke-WebRequest @requestParams
        $pageCount++
        $parsed = $null
        if ($response.Content)
        {
            $raw = $response.Content
            if ($raw -is [byte[]])
            {
                $raw = [System.Text.Encoding]::UTF8.GetString($raw)
            }
            try
            {
                $parsed = $raw | ConvertFrom-Json
            }
            catch
            {
                $parsed = $raw
            }
        }
        $rawQuery = $null
        if ($All -and $null -ne $parsed -and $parsed -isnot [string])
        {
            $valueProperty = $parsed.PSObject.Properties['value']
            if ($valueProperty)
            {
                foreach ($entry in @($valueProperty.Value))
                {
                    $collected.Add($entry)
                }
                $linkProperty = $parsed.PSObject.Properties['@odata.nextLink']
                if ($linkProperty -and -not [string]::IsNullOrEmpty([string]$linkProperty.Value))
                {
                    $link = [string]$linkProperty.Value
                    $at = $link.IndexOf('?')
                    if ($at -ge 0 -and $at -lt ($link.Length - 1))
                    {
                        $rawQuery = $link.Substring($at + 1)
                    }
                }
            }
        }
    }
    while ($rawQuery)
    if ($All -and $null -ne $parsed -and $parsed -isnot [string] -and $parsed.PSObject.Properties['value'])
    {
        $parsed.value = $collected.ToArray()
        if ($parsed.PSObject.Properties['@odata.nextLink'])
        {
            $parsed.PSObject.Properties['@odata.nextLink'].Value = $null
        }
        $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,Read $pageCount page(s), $($collected.Count) item(s).")
    }
    return $parsed
}
