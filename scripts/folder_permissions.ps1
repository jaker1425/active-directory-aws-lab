# Folder permissions for the SalesData folder
# Run on ClientComputer in PowerShell as Administrator
# Goal: only members of the SG_Sales domain group (plus Administrators and SYSTEM) can open the folder

# Create the folder and a test file
New-Item -Path C:\Shares\SalesData -ItemType Directory
"Q4 sales notes" | Out-File C:\Shares\SalesData\notes.txt

# Stop the folder from inheriting permissions from its parent
icacls C:\Shares\SalesData /inheritance:d

# Remove the broad groups that would let every user in
icacls C:\Shares\SalesData /remove "BUILTIN\Users"
icacls C:\Shares\SalesData /remove "NT AUTHORITY\Authenticated Users"

# Give the SG_Sales domain group Modify, applied to files and subfolders
icacls C:\Shares\SalesData /grant "ADSERVER\SG_Sales:(OI)(CI)M"

# Display the final permissions list
icacls C:\Shares\SalesData
