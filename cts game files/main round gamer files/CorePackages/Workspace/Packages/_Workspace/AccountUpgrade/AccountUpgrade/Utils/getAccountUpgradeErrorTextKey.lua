-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.getAccountUpgradeErrorTextKey
-- Decompile time: 0.97 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeError = require(AccountUpgrade.AccountUpgradeError)
local u8 = {
    [AccountUpgradeError.InvalidBirthday] = "Authentication.SignUp.Response.InvalidBirthday",
    [AccountUpgradeError.InvalidUsername] = "Authentication.SignUp.Label.ErrorsWithUsername",
    [AccountUpgradeError.InvalidPassword] = "Authentication.SignUp.Response.PasswordComplexity",
    [AccountUpgradeError.InvalidEmailAddress] = "Authentication.SignUp.Response.InvalidEmail",
}

return function(a1) -- Line: 16; upvalues: u8 (val); types: a1: number?
    if a1 == nil then
        return "Authentication.SignUp.Response.ErrorTryAgain2"
    end

    return u8[a1] or "Authentication.SignUp.Response.ErrorTryAgain2"
end