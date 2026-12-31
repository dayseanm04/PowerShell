# PowerShell script to create AD user account

# $usersinfo = Import-Csv("")

# This is where the script will create a new user in
#$HR_target = OU=HR,OU=Users,OU=Company-Root,DC=testenv,DC=com

# Note: You can use: Get-ADOrganizationalUnit - Filter ‘Name -eq “HR”’ to find the Path to the OU [DN]


# Build the New-ADUser command

<#
-SamAccountName = is like a username and its required to create an Active Directory User account eg: jdoe
-Name = Display name eg: John Doe
-Description eg: HR user
-Department eg: HR Dept
-GivenName = users firstname
-Surname  = users lastname
-AccountPassword = users password
-PasswordNeverExpires = true or false
-ChangePasswordAtLogon = true or false
-Path = location to create the user account


# fucntion to get users first initial and lastname

function getSAMAName {
    foreach ($user in $usersinfo) {
        $first_name_initial = $user.first_name[0]
        $last_name = $user.last_name

        $SAMAcc = $first_name_initial + $last_name
        Write-Host "$SAMAcc"
    }
}

getSAMAName # call the function
