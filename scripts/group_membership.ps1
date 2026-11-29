# Add users to security groups and verify the membership
# Run on the domain controller (ActiveDirectoryServer) in PowerShell as Administrator

# Add jallen to SG_IT_Admins and gsmith to SG_Sales
Add-ADGroupMember -Identity SG_IT_Admins -Members jallen
Add-ADGroupMember -Identity SG_Sales -Members gsmith

# Verify the members of each group
Get-ADGroupMember SG_IT_Admins
Get-ADGroupMember SG_Sales
