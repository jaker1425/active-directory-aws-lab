# Create a domain user with PowerShell
# Run on the domain controller (ActiveDirectoryServer) in PowerShell as Administrator
# The password is entered at a hidden prompt, so it is never stored in this file
# Path is the OU where the account is created, and Enabled is needed because accounts created in PowerShell are disabled by default

New-ADUser -Name "Patrick Mahomes" -GivenName "Patrick" -Surname "Mahomes" -SamAccountName pmahomes -UserPrincipalName pmahomes@adserver.local -Path "OU=Users,OU=Company,DC=adserver,DC=local" -Department "Marketing" -Title "Marketing Coordinator" -AccountPassword (Read-Host -AsSecureString "Password") -Enabled $true -ChangePasswordAtLogon $false
