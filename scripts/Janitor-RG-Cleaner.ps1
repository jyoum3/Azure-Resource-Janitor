#Use "Connect-AzAccount" to connect to your Azure Subscription
#Run the script by typing "./Janitor-Script.ps1"

#--- CONFIGURATION ---
$currentDate = Get-Date
$dryRun = $false #Set to $true to TEST, set to $false to DESTROY

Write-Host "--- Starting Janitor Run [$($currentDate)] ---"
if ($dryRun) { Write-Host "MODE: DRY RUN (No deletions will occur)"}
else { Write-Host "MODE: LIVE (Resource WILL be deleted)"}

#Get ALL resource groups in the subscription
$resourceGroups = Get-AzResourceGroup

foreach ($rg in $resourceGroups) {
    #Check if the RG has the 'ExpirationDate' tag
    if ($rg.Tags -ne $null -and $rg.Tags.ContainsKey("ExpirationDate")) {
        #Parse the tag value into a real date object
        try {
            $expirationDate = [DateTime]$rg.Tags["ExpirationDate"]
                #Compare: is the expiration date in the pase?
                if ($expirationDate -lt $currentDate) {
                    Write-Host "EXPIRED: '$($rg.ResourceGroupName)' (Expired on $expirationDate)"
                    #Delete Action
                    if ($dryRun) {
                        Write-Host "[Dry Run] Would remove $($rg.ResourceGroupName)"
                    }
                    else {
                        Write-Host "Deleting $($rg.ResourceGroupName)..." -NoNewLine
                        #The -Force stops it from asking "Are you sure?" for every single one
                        Remove-AzResourceGroup -Name $rg.ResourceGroupName -Force -ErrorAction Stop | Out-Null
                        Write-Host "Done."
                    }
                }
                else {
                    Write-Host "KEEP: '$($rg.ResourceGroupName)' (Expires in future: $expirationDate)"
                }
        }
        catch {
            Write-Host "ERROR: '$($rg.ResourceGroupName)' has an invalid date format in its tag."
        }
    }
    else {
        #Ignore RGs that don't have the tag (saftey check)
        Write-Host "SKIP: '$($rg.ResourceGroupName)' has no expiration tag"
    }
}
Write-Host "--- Janitor Run Complete ---"