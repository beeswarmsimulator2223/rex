-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.MembershipConfigChangeCheck
-- Decompile time: 1.56 ms

local deepEqual
local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")

require(RobloxSubscriptionPurchaseApp.types)

function deepEqual(a1, a2) -- Line: 13; upvalues: deepEqual (val)
    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a1 do
            if not deepEqual(j, a2[i]) then
                return false
            end
        end

        for k in a2 do
            if a1[k] == nil then
                return false
            end
        end

        return true
    end

    return a1 == a2
end

return {
    isChanged = function(a1, a2) -- Line: 32; upvalues: deepEqual (val)
        return not deepEqual(a1, a2)
    end,
}