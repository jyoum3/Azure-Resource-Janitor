#This script is designed to create "fake" resource groups to test against our janitor script
#Run "Connect-AzAccount" in terminal to login to your azure account
#Run ./trash_maker.ps1 to run the script and create the three new resource groups  

Write-Host "--- Starting Trash Maker ---"

#Define location (we use East US because it is standard for Free tier subscription in Azure)
$location = "EastUS"

#Create a resource group that should be deleted (expired date)
$rg1 = "rg-janittor-test-old-01"
Write-Host "Creating $rg1 (This one is 'Old')..."
New-AzResourceGroup -Name $rg1 -Location $location -Tag @{
    "Environment" = "Test";
    "Project" = "JanitorDemo";
    "ExpirationDate" = "2023-01-01" #expired date that our janitor script should delete
} -Force | Out-Null

#Create a second resource group that should also be deleted (expired date)
$rg2 = "rg-janitor-test-old-02"
Write-Host "Creating $rg2 (This one is 'Old')..."
New-AzResourceGroup -Name $rg2 -Location $location -Tag @{
    "Environment" = "Test";
    "Project" = "JanitorDemo";
    "ExpirationDate" = "2023-06-15" #expired date that our janitor script should delete
} -Force | Out-Null

#Create a third resource group that should be kept (future date)
$rg3 = "rg-janitor-test-keep-01"
Write-Host "Creating $rg3 (This one is 'New') - DO NOT DELETE..."
New-AzResourceGroup -Name $rg3 -Location $location -Tag @{
    "Environment" = "Production";
    "Project" = "ImportantApp";
    "ExpirationDate" = "2030-01-01" #future date that our janitor script should NOT delete
} -Force | Out-Null

Write-Host "--- Resources Created Succesfully ---"