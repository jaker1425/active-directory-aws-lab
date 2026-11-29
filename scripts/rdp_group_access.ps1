# Grant Remote Desktop access to a domain group on the client
# Run on ClientComputer in PowerShell as the domain Administrator

# Add the domain group SG_RDP_Users to the client's local Remote Desktop Users group
Add-LocalGroupMember -Group "Remote Desktop Users" -Member "ADSERVER\SG_RDP_Users"

# List the members of Remote Desktop Users
Get-LocalGroupMember -Group "Remote Desktop Users"

# Remove the direct entry for jallen, so his access comes only through SG_RDP_Users
Remove-LocalGroupMember -Group "Remote Desktop Users" -Member "ADSERVER\jallen"
