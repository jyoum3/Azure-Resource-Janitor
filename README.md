# Azure Resource Janitor

A suite of PowerShell automation scripts designed to maintain cloud hygiene and reduce costs by identifying and decommissioning orphaned or expired Azure resources.

## Features

* **Orphaned Disk Cleanup:** Identifies and removes managed disks that are not attached to any Virtual Machines.
* **Resource Group Governance:** Automatically purges resource groups that have exceeded their pre-defined `ExpirationDate` tag.
* **Safety First (Dry Run):** Includes a `$dryRun` toggle to preview deletions in the console without actually removing resources.
* **Tag-Based Protection:** Respects a "Keep" tag (e.g., `Janitor: Keep`) to ensure critical orphaned resources are never accidentally deleted.
* **Automated Testing Environment:** Includes "Maker" scripts to rapidly deploy test resource groups and disks for validating janitor logic.

## Prerequisites

Before running these scripts, ensure you are authenticated to your Azure environment:

```powershell
Connect-AzAccount
```

## Repository Structure

* **`Janitor-OrphanDisk-Clean.ps1`**: The main execution script that scans for and removes unattached managed disks.
* **`Janitor-RG-Cleaner.ps1`**: The main execution script that identifies and deletes expired Resource Groups based on tag metadata.
* **`Janitor-OrphanDisk-Maker.ps1` & `Janitor-RG-Maker.ps1`**: Utility scripts designed to "seed" a test environment with orphaned resources to safely validate the janitor's logic.

## Why I Built This

While pursuing my **AZ-204 Azure Developer Associate** and **AWS Solutions Architect – Associate** certifications, I recognized that automated governance is essential for maintaining cost-efficient cloud environments. 

I designed these scripts to prioritize production stability. By implementing **"Dry Run" toggles** and **tag-based protection**, I created a tool that automates complex cleanup tasks without sacrificing reliability or safety.
