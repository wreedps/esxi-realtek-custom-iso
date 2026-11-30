# =============================================
# Create Custom ESXi 8.0U3 ISO with Realtek Driver
# =============================================
# Tested with:
# - PowerShell 7.x
# - VMware PowerCLI
# - Python 3.12
# - ESXi 8.0U3 depot: VMware-ESXi-8.0U3-24022510-depot.zip
# - Realtek driver: VMware-Re-Driver_1.101.01-5vmw.800.1.0.20613240.zip

# Paths (update these if your files are in a different folder)
$ESXIBaseImagePath = "C:\Users\wreed\Desktop\esxi\VMware-ESXi-8.0U3-24022510-depot.zip"
$RealtekDriverPath = "C:\Users\wreed\Desktop\esxi\VMware-Re-Driver_1.101.01-5vmw.800.1.0.20613240.zip"

$ESXICustomIsoSpec = "C:\Users\wreed\Desktop\esxi\esx-8.0U3-24022510-realtek.spec"
$ESXICustomIsoPath = "C:\Users\wreed\Desktop\esxi\ESXi-8.0U3-24022510-Realtek.iso"

# Load PowerCLI
Import-Module VMware.PowerCLI

Write-Host "Loading ESXi base depot..." -ForegroundColor Cyan
$ESXIBaseImageVersion = (Get-DepotBaseImages -Depot $ESXIBaseImagePath).Version
Write-Host "Base image version: $ESXIBaseImageVersion" -ForegroundColor Green

# Build components list
$components = @{}
Write-Host "Processing Realtek driver..." -ForegroundColor Cyan
$component = (Get-DepotComponents -Depot $RealtekDriverPath) | Select-Object Name, Version
$components.Add($component.Name, $component.Version)
Write-Host "Added component: $($component.Name) $($component.Version)" -ForegroundColor Green

# Create software specification
$spec = [ordered]@{
    base_image = @{
        version = $ESXIBaseImageVersion
    }
    components = $components
}
$spec | ConvertTo-Json | Set-Content -NoNewline -Path $ESXICustomIsoSpec

# Create the custom ISO
Write-Host "`nCreating custom ISO... This can take a few minutes." -ForegroundColor Yellow
$allDepots = @($RealtekDriverPath, $ESXIBaseImagePath)
$depotsString = '"' + ($allDepots -join '","') + '"'

Invoke-Expression "New-IsoImage -Depots $depotsString -SoftwareSpec `"$ESXICustomIsoSpec`" -Destination `"$ESXICustomIsoPath`""

Write-Host "`nDone! Custom ISO created at:" -ForegroundColor Green
Write-Host $ESXICustomIsoPath -ForegroundColor White
