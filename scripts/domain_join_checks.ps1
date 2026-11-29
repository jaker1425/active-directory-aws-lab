# Checks run on ClientComputer in PowerShell
# Purpose: confirm the client can find the domain, then confirm it is joined

# Before joining: confirm the client resolves the domain name through the domain controller's DNS
# Expected result: adserver.local resolves to the domain controller (172.31.46.134)
nslookup adserver.local

# After joining and signing in as the domain Administrator: confirm which account is signed in
# Expected result: adserver\administrator
whoami

# Confirm the computer's domain
# Expected result: adserver.local
(Get-CimInstance Win32_ComputerSystem).Domain
