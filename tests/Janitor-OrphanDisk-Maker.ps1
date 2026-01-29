#This script is used to test our Orphan Hunter script

Write-Host "--- Creating Test Disks ---"

$rgName = "rg-janitor-orphans"
$location = "westus3"

#Ensure the test RG for our orhpaned disks exists
if (!(Get-AzResourceGroup -Name $rgName -ErrorAction SilentlyContinue)) {
    New-AzResourceGroup -Name $rgName -Location $location -Force | Out-Null
}

$diskConfig = New-AzDiskConfig -Location $location -CreateOption Empty -DiskSizeGB 4 -SkuName Standard_LRS

#Create the VICTIM (Should be deleted)
$disk1 = "disk-orphan-delete-me"
Write-Host "Creating '$disk1' (No protection tags)..."
New-AzDisk -ResourceGroupName $rgName -DiskName $disk1 -Disk $diskConfig | Out-Null

$diskConfigProtected = New-AzDiskConfig -Location $location `
    -CreateOption Empty `
    -DiskSizeGB 4 `
    -SkuName Standard_LRS `
    -Tag @{ "Janitor" = "Keep" }

#Create the PROTECTED Disk (Should be kept)
$disk2 = "disk-orphan-keep-me"
Write-Host "Creating '$disk2' (Tagged 'Janitor:Keep')..."
#Notice we add the "Tags" parameter here
New-AzDisk -ResourceGroupName $rgName -DiskName $disk2 -Disk $diskConfigProtected | Out-Null

Write-Host "Success: Created 2 disks in '$rgName'."