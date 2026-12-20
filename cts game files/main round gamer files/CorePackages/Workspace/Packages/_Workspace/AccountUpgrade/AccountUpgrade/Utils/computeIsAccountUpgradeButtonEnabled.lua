-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.computeIsAccountUpgradeButtonEnabled
-- Decompile time: 3.80 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local InputValidity = require(Parent.AuthCommon).Enums.InputValidity
local AccountUpgradeField = require(AccountUpgrade.AccountUpgradeField)
local u14 = {
    AccountUpgradeField.Birthday,
    AccountUpgradeField.Username,
    AccountUpgradeField.Password,
}

return function(a1)
    -- Line: 30
    -- upvalues: u14 (val), AccountUpgradeField (val), InputValidity (val)
    -- types: a1: table
    if a1.isSubmitting then
        return false
    end

    local requiredFields = a1.requiredFields or u14
    local v1 = {}

    for i, v in ipairs(requiredFields) do
        v1[v] = true
    end

    if v1[AccountUpgradeField.Birthday] and a1.birthday == nil then
        return false
    end

    local v2 = a1.username or ""
    local v3 = a1.password or ""
    local v4 = a1.email or ""

    if not v1[AccountUpgradeField.Username] then
        if v1[AccountUpgradeField.Password] then
            if v3 ~= "" and a1.passwordValid == InputValidity.Valid then
                if v4 ~= "" and a1.emailValid ~= true then
                    return false
                end

                return true
            end

            return false
        end

        if v4 ~= "" and a1.emailValid ~= true then
            return false
        end

        return true
    end

    if v2 ~= "" and a1.usernameValid == InputValidity.Valid then
        if not v1[AccountUpgradeField.Password] then
            if v4 ~= "" and a1.emailValid ~= true then
                return false
            end

            return true
        end

        if v3 ~= "" and a1.passwordValid == InputValidity.Valid then
            if v4 ~= "" and a1.emailValid ~= true then
                return false
            end

            return true
        end

        return false
    end

    return false
end