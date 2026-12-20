-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Utils.resolveFieldStates
-- Decompile time: 3.77 ms

local v1
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")

require(AccountUpgrade.AccountUpgradeField)
require(AccountUpgrade.FlowSpec)

return function(a1) -- Line: 23; types: a1: table
    local v1
    local v2 = {}

    for i, v in ipairs(a1.spec.optionalFields) do
        v2[v] = {isUnlocked = true}
    end

    local v3 = nil

    for i2, i3 in ipairs(a1.spec.requiredFields) do
        v1 = {isUnlocked = v3 == nil, blockingField = v3}
        v2[i3] = v1

        if not v4.isSatisfied[i3] and v3 == nil then
            v3 = i3
        end
    end

    return v2
end