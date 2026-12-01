
# ==========================================
# HEXBETTLE - PortRecon
# Module: TCP Port Scanner
# Version: 0.1.0
# Auth: Najib Taimor 
# ==========================================

$ComputerName = Read-Host "Enter remote computer name or IP"

$Ports = @(22, 80, 135, 139, 443, 445, 3389, 5985, 5986)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "       HEXBETTLE - PortRecon" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Target: $ComputerName"
Write-Host "Starting port scan..."

$OpenPorts = foreach ($Port in $Ports) {

    $Result = Test-NetConnection `
        -ComputerName $ComputerName `
        -Port $Port `
        -WarningAction SilentlyContinue

    if ($Result.TcpTestSucceeded) {

        Write-Host "[+] Port $Port OPEN" -ForegroundColor Green

        [PSCustomObject]@{
            Computer = $ComputerName
            Port     = $Port
            Status   = "Open"
        }
    }
    else {
        Write-Host "[-] Port $Port UNREACHABLE" -ForegroundColor Red
    }
}

Write-Host "`nDiscovered Open Ports:" -ForegroundColor Cyan

$OpenPorts | Format-Table -AutoSize

Write-Host "Scan completed." -ForegroundColor Cyan
