#Referenced Josh Madakor's AD_PS script
#Generates 25 users
#1. Basic settings
$password = "Password123"
$ouPath = "OU=_EMPLOYEES,DC=domain,DC=com"
$totalUsers = 25

#2. Lists of names to pick from
$firstNames = @("Ryan", "Alice", "Becca", "Jason", "Mads", "Rise", "Maya", "Adachi", "Juliana", "Drake", "Scott")
$lastNames  = @("Smith", "Derulo", "Mikkleson", "Gosling", "Jones", "Garcia", "Miller", "Kujikawa", "Lopez", "Wilson", "Pilgrim")

#3. Convert the password so AD accepts it
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force

#4. Loop to create the users
for ($i = 1; $i -le $totalUsers; $i++) {
    $first = Get-Random -InputObject $firstNames
    $last = Get-Random -InputObject $lastNames
    $username = "$First.$Last$i".ToLower()
if (Get-ADUSer -Filter "SamAccountName -eq '$username'"){
    Write-Host "Skipping $username (already exists)" -ForegroundColor Green
    }else {
    $userParams = @{
               name = "$First $Last $i"
               givenName = $First 
               surname = $Last 
               samAccountName = $username 
               accountPassword = $securePassword 
               path = $ouPath 
               enabled = $true 
               changePasswordAtLogon = $true
               }
        New-ADUser @userParams
}

Write-Host "Finished!"
