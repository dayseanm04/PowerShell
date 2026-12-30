<#
Write a PowerShell command to list all running processes, sorted by memory usage.
#>

<# 
lists all running processes Get-Process
then use Sort-Object to sort the output
$_. means the current object
#>

Get-Process | Sort-Object {$_.WS}

