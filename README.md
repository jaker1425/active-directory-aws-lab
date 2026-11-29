# Active Directory Lab on AWS

A two machine Active Directory lab on AWS EC2 with a domain controller and a domain joined Windows client, used to practice user and group management, access control, and troubleshooting.

**Key result:**  A user in the SG_Sales group can open a protected folder, while a user outside the group is refused.  Access is controlled through group membership instead of individual accounts.

**[Read the full write up with screenshots (PDF)](Active_Directory_Lab_Writeup.pdf)**

## Skills Demonstrated

Active Directory, DNS, AWS EC2 and security groups, PowerShell, access control, and troubleshooting.

## Environment

| Item | Detail |
|---|---|
| Domain | adserver.local (new forest) |
| Domain controller | ActiveDirectoryServer (t3.micro) |
| Client | ClientComputer (Windows Server 2022, t3.micro), joined to the domain |
| Remote access | RDP from a single IP address |

## What Is in the Write Up

1. **Setting up the domain controller and client.**  Launching two EC2 instances, promoting one to a domain controller for adserver.local, pointing the client's DNS at it, and joining the client to the domain.
2. **Administration.**  Building an OU structure, creating, modifying, disabling, and enabling users in both the GUI and PowerShell, and creating security groups.
3. **Access control.**  Granting Remote Desktop access through a group, locking a folder down to one group with icacls, and testing with two accounts, one allowed and one denied.
4. **Problems I hit.**  Three real problems, each with the symptom, cause, fix, and takeaway: a security group rule that would not save, a domain login failure whose cause I never determined, and Remote Desktop blocked after my public IP changed.

## Security Practices

* RDP allowed only from a single IP address.
* A self referencing security group rule keeps domain traffic inside the lab.
* Permissions assigned to groups instead of individuals, with least privilege on the shared folder.
* Passwords entered at a hidden prompt, and private keys excluded from the repository.

## Next Steps

Group Policy for password and lockout rules, reading the Security log to find the cause of the login failure, bulk user creation from a CSV file, and safer remote access that does not expose RDP.

## Repository Contents

* `Active_Directory_Lab_Writeup.pdf`: the full write up with screenshots
* `scripts/`: the PowerShell commands I ran, none of which contain passwords
  * [domain_join_checks.ps1](scripts/domain_join_checks.ps1)
  * [create_user.ps1](scripts/create_user.ps1)
  * [disable_enable_account.ps1](scripts/disable_enable_account.ps1)
  * [group_membership.ps1](scripts/group_membership.ps1)
  * [rdp_group_access.ps1](scripts/rdp_group_access.ps1)
  * [folder_permissions.ps1](scripts/folder_permissions.ps1)
