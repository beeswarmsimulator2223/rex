-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Eligibility.getAvailability
-- Decompile time: 0.87 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local AccountUpgradeFlow = require(AccountUpgrade.AccountUpgradeFlow)
local getPioneerAccountUpgradeAvailability = require(script.Parent.getPioneerAccountUpgradeAvailability)
local u13 = {
    [AccountUpgradeFlow.Pioneer] = getPioneerAccountUpgradeAvailability,
    [AccountUpgradeFlow.PioneerU13] = getPioneerAccountUpgradeAvailability,
}

return function(a1) -- Line: 17; upvalues: u13 (val)
    local v1 = u13[a1]
    local v2 = ("Unsupported account upgrade flow: %*"):format(a1)

    assert(v1 ~= nil, v2)

    return v1()
end