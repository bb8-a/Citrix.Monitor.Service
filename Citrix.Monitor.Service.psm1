<#
    Module Name: Citrix.Monitor.Service
    Description: Cross-platform (Windows PowerShell 5.1, and PowerShell 7 on Windows, macOS and Linux) module with read-only cmdlets for the Citrix Monitor Service OData API ("monitorodata"): machines, sessions, connections, applications, catalogs, delivery groups, logon and load metrics, failure logs, notifications, probes, surveys and more. Every cmdlet signs in through the session that Connect-CitrixCloud creates in the Citrix.Cloud.Authentication module, which this module lists under RequiredModules. The session is read through Get-CitrixAuthHeader and Get-CitrixCloudSession and is never copied into this module.
    Security and privacy notes:
        -Session reuse and read-only access
        -This module holds no credentials and no token. The bearer token stays in the Citrix.Cloud.Authentication session as a SecureString and is converted to plain text only while a request header is built. Every cmdlet only reads data (HTTP GET), so none of them changes your site, but the results can contain user names, machine names, client addresses and session details, so handle exported results as personal data. When you follow next-page links with -All, only the query string of the link is reused against the host of your session, so the token is never sent to another host. The session is shared by every module in the PowerShell process, so module separation is not a security boundary.
#>

# Windows PowerShell 5.1 does not negotiate TLS 1.2 by default on older .NET configurations
if ($PSVersionTable.PSVersion.Major -lt 6)
{
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
}

# Join-Path and $PSScriptRoot keep this working on Linux/macOS, where paths are case-sensitive and use '/'
$privateFiles = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'private') -Filter 'priv_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)
$publicFiles  = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'public')  -Filter 'func_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)

# Private helpers first, then public cmdlets
foreach ($file in ($privateFiles + $publicFiles))
{
    try
    {
        . $file.FullName
    }
    catch
    {
        throw "Failed to load '$($file.FullName)': $($_.Exception.Message)"
    }
}
if ($publicFiles.Count -gt 0)
{
    Export-ModuleMember -Function ($publicFiles.BaseName | ForEach-Object { ($_ -split '_', 2)[1] })
}
