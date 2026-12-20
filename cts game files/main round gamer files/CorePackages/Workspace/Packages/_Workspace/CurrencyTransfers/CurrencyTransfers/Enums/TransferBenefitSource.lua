-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Enums.TransferBenefitSource
-- Decompile time: 0.69 ms

local v1 = {Free = "Free", RobloxSubscription = "RobloxSubscription"}
local u1 = {v1.RobloxSubscription, v1.Free}
local u4 = {robloxsubscription = v1.RobloxSubscription, free = v1.Free}

function v1.fromValue(a1) -- Line: 22; upvalues: u1 (val), u4 (val)
    if type(a1) == "number" then
        return u1[a1]
    end

    if type(a1) == "string" then
        return u4[string.lower(a1)]
    end

    return nil
end

return v1