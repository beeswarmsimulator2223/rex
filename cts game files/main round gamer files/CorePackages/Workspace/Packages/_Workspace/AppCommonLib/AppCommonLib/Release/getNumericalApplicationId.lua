-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Release.getNumericalApplicationId
-- Decompile time: 1.14 ms

local AppStorageService = game:GetService("AppStorageService")
game:DefineFastFlag("EnableContactInvitesForNonPhoneVerifiedForAll", false)
game:DefineFastInt("EnableContactInvitesForNonPhoneVerifiedRollout", 0)

return function(a1) -- Line: 7; upvalues: AppStorageService (val); types: a1: table?
    local v1 = AppStorageService

    if a1 then
        v1 = a1
    end

    local Item = v1:GetItem("AppInstallationId")
    local v2 = typeof(Item)

    if v2 == "number" then
        return Item
    end

    if v2 ~= "string" or (string.len(Item)) <= 0 then
        return nil
    end

    return (tonumber((string.sub(Item, -2))))
end