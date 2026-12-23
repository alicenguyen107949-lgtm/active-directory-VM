#Put 25 users in 5 OUs
#1. Settings
$sourceOU    = "OU=_EMPLOYEES,DC=domain,DC=com"
$target = "OU=_OU,DC=domain,DC=com"
$departments = @("IT", "Marketing", "Sales", "Management", "Accounting")

#2. Grab all users inside _EMPLOYEES
$users = Get-ADUser -Filter * -SearchBase $sourceOU -SearchScope OneLevel

#3. Move the users evenly into _OU department folders
$i = 0
foreach ($user in $users) {
    $targetDept = $departments[$i % $departments.Count]
    $targetOU   = "OU=$targetDept,$target"

    Write-Host "Moving $($user.SamAccountName) -> $targetDept"
    Move-ADObject -Identity $user.DistinguishedName -TargetPath $targetOU
    Set-ADUser -Identity $user.SamAccountName -Department $targetDept

    $i++
}

Write-Host "Done! Moved $($users.Count) users." -ForegroundColor Green
