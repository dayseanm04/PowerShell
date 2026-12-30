<#
Write a PowerShell command to list all running processes, sorted by memory usage.
#>

# lists all running processes
Get-Process | Sort-Object {$_.WS}