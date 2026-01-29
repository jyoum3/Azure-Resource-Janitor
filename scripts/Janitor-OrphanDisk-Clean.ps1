#This script is used to clean disks that are 1) not attached to VMs and 2) if they have the appropriate keep tag 

#--- CONFIGURATION ---
$dryRun = $false #Set to $true for Dry Run and $false to delete

Write-Host "--- Starting Smart Orphan Scan ---"

$disks = Get-AzDisk

foreach ($disk in $disks) {
    #Check if disk is attached to VM
    if (-not [string]::IsNullOrEmpty($disk.ManagedBy)) {
        Write-Host "SAFE: '$($disk.Name)' is attached to a VM."
        continue #Skip to next disk
    }
    #Check if disk has the protected tag of "Janitor" = "Keep"
    if ($disk.Tags -ne $null -and $disk.Tags["Janitor"] -eq "Keep") {
        Write-Host "SKIP: '$($disk.Name)' is an orphan, but tagged 'Keep'."
        continue #Skip to next disk
    }
    #If we get here, it's an unprotected orphan so we DESTROY
    Write-Host "ORPHAN: '$($disk.Name)' has no VM and no protection."

    if ($dryRun) {
        Write-Host "[Dry Run] Would remove disk..."
    }
    else {
        Write-Host "Deleting disk" -NoNewLine
        Remove-AzDisk -ResourceGroupName $disk.ResourceGroupName -DiskName $disk.Name -Force -ErrorAction Stop | Out-Null
        Write-Host "Done."
    }
}

Write-Host "--- Scan Complete ---"