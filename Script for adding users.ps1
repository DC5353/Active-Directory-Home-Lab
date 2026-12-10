$OU_NAME              = "Sales"
$USER_FIRST_LAST_LIST = Get-Content ".\Names.txt" | Where-Object { $_.Trim() }
$domain               = (Get-ADDomain).DNSRoot
$PASSWORD_FOR_USERS   = "Gr33n!Lamp#Winter47"
$password             = ConvertTo-SecureString $PASSWORD_FOR_USERS -AsPlainText -Force
$ou                   = (Get-ADOrganizationalUnit -Filter "Name -eq '$OU_NAME'").DistinguishedName
# ------------------------------------------------------- #

foreach ($n in $USER_FIRST_LAST_LIST) {
    $n     = $n.Trim()
    $parts = $n -split '\s+'
    $first = $parts[0]
    $last  = $parts[-1]

    # Base username: first initial + last name, lowercased, max 18 chars
    $base = "$($first.Substring(0,1))$last".ToLower()
    if ($base.Length -gt 18) { $base = $base.Substring(0,18) }

    # Find an unused username (jsmith, jsmith2, jsmith3, ...)
    $username = $base
    $i = 1
    while (Get-ADUser -Filter { SamAccountName -eq $username }) {
        $i++
        $username = "$base$i"
    }

    # Make the CN (-Name) unique too
    $cn = if ($i -gt 1) { "$n $i" } else { $n }

    Write-Host "Creating user: $username" -BackgroundColor Black -ForegroundColor Cyan

       try {
        New-ADUser -AccountPassword $password `
                   -GivenName $first `
                   -Surname $last `
                   -DisplayName $n `
                   -Name $cn `
                   -SamAccountName $username `
                   -UserPrincipalName "$username@$domain" `
                   -ChangePasswordAtLogon $true `
                   -Path $ou `
                   -Enabled $true `
                   -ErrorAction Stop
    }
    catch {
        Write-Warning "Failed to create $username ($n): $($_.Exception.Message)"
    }
}
