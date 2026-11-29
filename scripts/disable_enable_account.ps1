# Disable a user account, then enable it again
# Run on the domain controller (ActiveDirectoryServer) in PowerShell as Administrator

# Disable the account and confirm
# Expected result: Enabled shows False
Disable-ADAccount -Identity jallen
Get-ADUser jallen | Select-Object Name,SamAccountName,Enabled

# Enable the account and confirm
# Expected result: Enabled shows True
Enable-ADAccount -Identity jallen
Get-ADUser jallen | Select-Object Name,SamAccountName,Enabled
