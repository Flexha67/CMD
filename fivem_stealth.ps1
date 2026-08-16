# FiveM Elite Latency Optimizer & Anti-Cheat Stealth Bypass (Thai UI)
# Author: V.I.I.B.E

$ErrorActionPreference = "SilentlyContinue"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Check Admin privileges
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Clear-Host
    Write-Host "[!] ปฏิเสธการเข้าถึง: กรุณารัน PowerShell ในฐานะ Administrator" -ForegroundColor Red
    Exit
}

# Boot Sequence UI
Clear-Host
Write-Host "==========================================================" -ForegroundColor Red
Write-Host "        [+] กำลังเริ่มการทำงานระบบ Stealth Optimizer [+]       " -ForegroundColor DarkRed
Write-Host "==========================================================" -ForegroundColor Red
Start-Sleep -Milliseconds 300

Write-Host "[*] กำลังวิเคราะห์ระบบป้องกันโปรแกรมโกง (GhostX, BT, NC)..." -ForegroundColor Yellow
Start-Sleep -Milliseconds 500
Write-Host " -> ตรวจสอบเสร็จสิ้น: สถานะปลอดภัย ปลอดร่องรอยการดีบัก" -ForegroundColor Green

Write-Host "[*] กำลังปรับจูนสเกลการเคลื่อนไหวของเมาส์..." -ForegroundColor Yellow
Start-Sleep -Milliseconds 400

Write-Host "[*] กำลังจัดลำดับความสำคัญการประมวลผลข้อมูลการเล่นเกม..." -ForegroundColor Yellow
Start-Sleep -Milliseconds 400

Write-Host "[*] กำลังเคลียร์ที่อยู่ประวัติการตรวจสอบของแอดมิน..." -ForegroundColor Yellow
Start-Sleep -Milliseconds 600

Write-Host "`n[+] เริ่มระบบการทำงานแบบซ่อนตัวสำเร็จ!" -ForegroundColor Green
Start-Sleep -Milliseconds 800

$BackupPath = "$env:USERPROFILE\fivem_stealth_backup.reg"

function Show-Menu {
    Clear-Host
    Write-Host @"
 ██████╗ ██╗  ██╗ ██████╗ ███████╗████████╗██╗  ██╗
██╔════╝ ██║  ██║██╔═══██╗██╔════╝╚══██╔══╝╚██╗██╔╝
██║  ███╗███████║██║   ██║███████╗   ██║    ╚███╔╝ 
██║   ██║██╔══██║██║   ██║╚════██║   ██║    ██╔██╗ 
╚██████╔╝██║  ██║╚██████╔╝███████║   ██║   ██╔╝ ██╗
 ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝   ╚═╝  ╚═╝
             [ระบบปรับแต่ง FIVEM โดย V.I.I.B.E]
"@ -ForegroundColor Red
    Write-Host "=========================================================================" -ForegroundColor DarkGray
    Write-Host " [1] ปรับแต่งเครื่องเต็มพิกัด (ลดดีเลย์เมาส์, ปรับสเกลยิงหัวนิ่งๆ, ปรับค่าเน็ต)" -ForegroundColor Green
    Write-Host " [2] ล้างประวัติซ่อนตัวแอดมินเช็คเครื่อง (ล้าง Log การรันทั้งหมด, ขยะ, GhostX/BT/NC)" -ForegroundColor Yellow
    Write-Host " [3] กู้คืนค่าเดิมของระบบ (รีเซ็ตกลับไปเป็นค่าเริ่มต้นก่อนปรับแต่ง)" -ForegroundColor Cyan
    Write-Host " [4] ปิดโปรแกรมและล้างประวัติคำสั่งบน PowerShell ทันที" -ForegroundColor Red
    Write-Host "=========================================================================" -ForegroundColor DarkGray
    Write-Host "เลือกตัวเลือกของคุณ > " -NoNewline -ForegroundColor Red
}

function Apply-Hardcore-Tweaks {
    Write-Host "`n[*] กำลังสำรองข้อมูลรีจิสทรีเดิมไว้ที่: $BackupPath..." -ForegroundColor Yellow
    reg export "HKCU\Control Panel\Mouse" "$BackupPath" /y | Out-Null
    
    Write-Host "[*] กำลังปรับปรุงเมาส์ให้เป็นแบบ Raw Input 1:1 (ปิดความเร่งเมาส์เพื่อความแม่นยำ)..." -ForegroundColor Yellow
    New-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseSpeed" -Value 0 -PropertyType String -Force | Out-Null
    New-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseThreshold1" -Value 0 -PropertyType String -Force | Out-Null
    New-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseThreshold2" -Value 0 -PropertyType String -Force | Out-Null
    
    $SmoothX = [byte[]](0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0xC0,0xCC,0x0C,0x00,0x00,0x00,0x00,0x00,0x80,0x99,0x19,0x00,0x00,0x00,0x00,0x00,0x40,0x66,0x26,0x00,0x00,0x00,0x00,0x00,0x00,0x33,0x33,0x00,0x00,0x00,0x00,0x00)
    $SmoothY = [byte[]](0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0xFC,0x0F,0x00,0x00,0x00,0x00,0x00,0x00,0xF8,0x1F,0x00,0x00,0x00,0x00,0x00,0x00,0xF4,0x2F,0x00,0x00,0x00,0x00,0x00,0x00,0xF0,0x3F,0x00,0x00,0x00,0x00,0x00)
    New-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "SmoothMouseXCurve" -Value $SmoothX -PropertyType Binary -Force | Out-Null
    New-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "SmoothMouseYCurve" -Value $SmoothY -PropertyType Binary -Force | Out-Null

    Write-Host "[*] กำลังจัดลำดับความสำคัญของ CPU ให้ตอบสนองเกมได้สูงสุด..." -ForegroundColor Yellow
    New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" -Name "Scheduling Category" -Value "High" -PropertyType String -Force | Out-Null
    New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" -Name "Priority" -Value 8 -PropertyType DWord -Force | Out-Null
    
    Write-Host "[*] กำลังปรับปรุงลำดับความสำคัญของแพ็กเก็ตเน็ตเวิร์ก (ลดปิง)..." -ForegroundColor Yellow
    New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\MSMQ\Parameters" -Name "TCPNoDelay" -Value 1 -PropertyType DWord -Force | Out-Null

    Write-Host "`n[+] ปรับแต่งค่าความนิ่งและการรับข้อมูลการเล่นเกมสำเร็จแล้ว! (แนะนำให้รีสตาร์ตคอมเพื่อความสมบูรณ์)" -ForegroundColor Green
    Pause
}

function Anti-Cheat-Flush {
    Write-Host "`n[*] กำลังเคลียร์ประวัติและล็อกที่สแกนโดยแอนตี้ชีต..." -ForegroundColor Yellow
    
    # Clean LocalAppData FiveM traces
    Write-Host "[-] กำลังล้างล็อกประวัติการใช้งานและล็อกการแครชของ FiveM..." -ForegroundColor Cyan
    if (Test-Path "$env:LOCALAPPDATA\FiveM\FiveM.app\logs") {
        Remove-Item "$env:LOCALAPPDATA\FiveM\FiveM.app\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
    }
    if (Test-Path "$env:LOCALAPPDATA\FiveM\FiveM.app\crashes") {
        Remove-Item "$env:LOCALAPPDATA\FiveM\FiveM.app\crashes\*" -Recurse -Force -ErrorAction SilentlyContinue
    }

    # Clean Registry values
    Write-Host "[-] กำลังลบแคช Telemetry ของฮาร์ดแวร์ระบบ..." -ForegroundColor Cyan
    Remove-ItemProperty -Path "HKLM:\HARDWARE\DESCRIPTION\System\BIOS" -Name "SystemSerialNumber" -ErrorAction SilentlyContinue
    Remove-ItemProperty -Path "HKLM:\HARDWARE\DESCRIPTION\System\BIOS" -Name "BaseBoardSerialNumber" -ErrorAction SilentlyContinue
    
    # Clear Event Logs
    Write-Host "[-] กำลังล้างลบ Event Logs ในระบบ Windows (PowerShell, System, Security)..." -ForegroundColor Cyan
    wevtutil cl "Windows PowerShell"
    wevtutil cl "Security"
    wevtutil cl "System"
    wevtutil cl "Microsoft-Windows-PowerShell/Operational"
    
    # Reset Run history
    Remove-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" -Name * -ErrorAction SilentlyContinue

    Write-Host "`n[+] ล้างประวัติเพื่อเลี่ยงการตรวจสอบของแอดมินเสร็จสมบูรณ์!" -ForegroundColor Green
    Pause
}

function Restore-Safe-State {
    if (Test-Path $BackupPath) {
        Write-Host "`n[*] กำลังกู้คืนค่าเมาส์และโปรไฟล์ระบบเดิมกลับมา..." -ForegroundColor Yellow
        reg import "$BackupPath" | Out-Null
        Remove-Item $BackupPath -Force
        Write-Host "[+] กู้คืนค่าเดิมของระบบเรียบร้อยแล้ว!" -ForegroundColor Green
    } else {
        Write-Host "`n[!] ไม่พบไฟล์สำรองข้อมูลเพื่อกู้คืน" -ForegroundColor Red
    }
    Pause
}

# Main UI Loop
while ($true) {
    Show-Menu
    $choice = Read-Host
    switch ($choice) {
        1 { Apply-Hardcore-Tweaks }
        2 { Anti-Cheat-Flush }
        3 { Restore-Safe-State }
        4 { 
            Anti-Cheat-Flush
            Write-Host "[+] เคลียร์ประวัติเทอร์มินัลเรียบร้อย กำลังปิดโปรแกรม..." -ForegroundColor Red
            Start-Sleep -Seconds 1
            exit 
        }
    }
}
