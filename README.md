# active-directory-virtualbox
Virtualized Windows Server 2019 Active Directory with a Windows 10 home lab built in Oracle VirtualBox to practice IT help desk administration, Group Policy, and PowerShell automation.
## Lab Environment
* **Host OS:** Windows 11 Home
* **Hypervisor:** Oracle VirtualBox
* **Domain Controller:** Windows Server 2019 (`domain.com` - AD DS, DNS)
* **Client Workstation:** Windows 10 Pro
* **Networking:** Isolated internal/NAT network configuration for lab traffic

## Key Configurations and Tasks
* **Active Directory Domain Services (AD DS):** Promoted Windows Server 2019 to a Domain Controller and configured DNS forwarders and domain resolution.
* **Organizational Structure:** Created Organizational Units (OUs), including `OU=_EMPLOYEES`, and organized domain users and security groups.
* **Bulk User Provisioning (PowerShell):** Wrote my own PowerShell script ([`generateUsers.ps1`](https://github.com/alicenguyen107949-lgtm/active-directory-VM/blob/main/generateUsers.ps1)) (adapted from Josh Madakor's [AD_PS](https://github.com/joshmadakor1/AD_PS) repository) to automatically generate 25 test user accounts in AD with temporary passwords and `-ChangePasswordAtLogon` enabled.
* **Automated OU Sorting (PowerShell):** Built a PowerShell script ([`organization.ps1`](https://github.com/alicenguyen107949-lgtm/active-directory-virtualbox/blob/main/organization.ps1)) using `Move-ADObject` and `Set-ADUser` to distribute 25 users from `OU=_EMPLOYEES` evenly into five department OUs in `OU=_OU` (IT, Marketing, Sales, Management, Accounting) while updating each user's `Department` attribute.
  
    <img width="474" height="328" alt="Screenshot 2026-12-23 123543" src="https://github.com/user-attachments/assets/45438a0e-24c7-4823-8462-8c44b89edd3a" />
  <img width="440" height="203" alt="Screenshot 2026-12-23 123633" src="https://github.com/user-attachments/assets/654f0e0e-dbec-45ad-98fb-2f614a96ed91" />

* **Group Policy Objects (GPOs):** Configured password requirements and account lockout policies to improve domain security. Tested the policies by changing passwords, attempting failed logins, and unlocking user accounts.

<img width="386" height="190" alt="Screenshot 2026-12-24 023017" src="https://github.com/user-attachments/assets/2e68b438-e2b8-4f37-8c6b-57255307deeb" />
<img width="383" height="293" alt="image" src="https://github.com/user-attachments/assets/a691698b-7937-4f76-8db5-55ea65b1a9d9" />

* **Simulated IT Help Desk Scenarios:** Practiced account lockouts, password resets, group membership changes, and network connectivity checks (`ping`, `ipconfig`, `nslookup`).

## Troubleshooting Highlight #1: Hyper-V / VBS Conflict on Windows Home
- **Issue:** VirtualBox experienced significant slowdown and OS installation kept freezing, preventing the virtual machines from running properly.
- **Diagnosis:** Identified that Hyper-V and Virtualization-Based Security (VBS) prevented VirtualBox from directly accessing AMD-V hardware virtualization. Confirmed the issue through VBox.log, which showed VirtualBox falling back to a slower execution mode.
<img width="466" height="60" alt="Screenshot 2026-12-21 233823" src="https://github.com/user-attachments/assets/8da1a99e-e28c-4ccf-b876-79b2df940275" />

- **Resolution:** Opened Windows Features via the Run dialog (`Win + R` → `optionalfeatures`) to disable Windows virtualization features (such as Virtual Machine Platform / Hyper-V), then ran Microsoft's `DG_Readiness_Tool` to clear the UEFI VBS lock and rebooted to restore native hardware acceleration.
- **Skills Demonstrated:** Windows system administration, GUI/command-line troubleshooting, UEFI/VBS configuration, and hypervisor optimization.

Note: I disabled VBS and Hyper-V to get VirtualBox running properly for this lab. I recognize doing this on a production system will create security risks.

## Troubleshooting Highlight #2: Missing Virtual Hard Disk (VERR_FILE_NOT_FOUND)

- **Issue:** VirtualBox failed to access the virtual hard disk when testing first lab (`ITHomeLab.vdi`), preventing the virtual machine from starting.
- **Diagnosis:** Identified the `VERR_FILE_NOT_FOUND` error and used PowerShell to verify the expected file path and recursively search the host drive for existing `.vdi` files.
- **Resolution:** Removed the inaccessible virtual hard disk attachment and configured a replacement virtual disk for OS installation.
- **Skills Demonstrated:** PowerShell fundamentals, file system navigation, file path verification, error analysis, and virtual storage management.

**PowerShell Commands Used for Troubleshooting:**
  
**Verified whether the virtual hard disk existed at its expected location:**
```powershell
Test-Path "C:\Users\<username>\VirtualBox VMs\ITHomeLab\ITHomeLab.vdi"
```
**Recursively searched the C: drive for virtual hard disk files:**
```powershell
Get-ChildItem -Path C:\ -Filter "*.vdi" -Recurse -ErrorAction SilentlyContinue | Select-Object FullName
```
Used these commands to investigate missing virtual disk files and identify their full file paths.

References:

- https://www.youtube.com/watch?v=MHsI8hJmggI 
- https://github.com/joshmadakor1/AD_PS/blob/master/Generate-Names-Create-Users.ps1
  
The initial lab configuration was guided by Josh Madakor's
tutorial. The original PowerShell script was changed and adapted to
add 25 test user accounts in the Active Directory environment.
