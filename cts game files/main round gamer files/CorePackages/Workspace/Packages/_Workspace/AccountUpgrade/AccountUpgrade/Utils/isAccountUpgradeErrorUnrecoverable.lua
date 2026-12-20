-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.isAccountUpgradeErrorUnrecoverable
-- Decompile time: 3.28 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeError = require(AccountUpgrade.AccountUpgradeError)
local u8 = {
    [AccountUpgradeError.AccountUpgradeDisabled] = true,
    [AccountUpgradeError.NotEligible] = true,
    [AccountUpgradeError.InvalidUpgradeType] = true,
    [AccountUpgradeError.FieldNotAllowedForUpgradeType] = true,
    [AccountUpgradeError.BirthdayRequired] = true,
    [AccountUpgradeError.AccountAlreadyUpgraded] = true,
}

return function(a1) -- Line: 16; upvalues: u8 (val); types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = u8[a1] == true
    end

    return v1
end