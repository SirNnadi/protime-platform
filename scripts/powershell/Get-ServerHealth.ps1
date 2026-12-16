
$ErrorActionPreference = "Stop"

$os = Get-CimInstance Win32_OperatingSystem

$cpu = Get-CimInstance Win32_Processor |
Measure-Object -Property LoadPercentage -Average

$memoryTotalMB = [math]::Round(
    $os.TotalVisibleMemorySize / 1024, 2
)

$memoryFreeMB = [math]::Round(
    $os.FreePhysicalMemory / 1024, 2
)

$memoryUsedPercent = [math]::Round(
    (($memoryTotalMB - $memoryFreeMB) /
    $memoryTotalMB) * 100, 2
)

$disk = Get-CimInstance Win32_LogicalDisk `
    -Filter "DeviceID='C:'"

$ssm = Get-Service AmazonSSMAgent

$report = [ordered]@{
    Hostname          = $env:COMPUTERNAME
    Timestamp         = (Get-Date).ToUniversalTime().ToString("o")
    OperatingSystem   = $os.Caption
    LastBootTime      = $os.LastBootUpTime
    CPUPercent        = $cpu.Average
    MemoryTotalMB     = $memoryTotalMB
    MemoryFreeMB      = $memoryFreeMB
    MemoryUsedPercent = $memoryUsedPercent
    DiskTotalGB       = [math]::Round($disk.Size / 1GB, 2)
    DiskFreeGB        = [math]::Round($disk.FreeSpace / 1GB, 2)
    SSMAgentStatus    = $ssm.Status.ToString()
}

$report | ConvertTo-Json -Depth 3
