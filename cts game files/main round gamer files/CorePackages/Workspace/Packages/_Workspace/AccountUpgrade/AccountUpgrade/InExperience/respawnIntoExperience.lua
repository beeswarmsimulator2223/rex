-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.InExperience.respawnIntoExperience
-- Decompile time: 5.06 ms

local u0 = {}

function u0.getPlaceId() -- Line: 14
    return game.PlaceId
end

function u0.teleport(a1) -- Line: 17; types: a1: number
    (game:GetService("TeleportService")):Teleport(a1)
end

return function(a1) -- Line: 22; upvalues: u0 (val); types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = u0
    end

    local u5 = u2.getPlaceId()

    if u5 == 0 then
        warn("AccountUpgrade: cannot rejoin, PlaceId is 0")
        return false
    end

    local success, err = pcall(function() -- Line: 32; upvalues: u2 (val), u5 (val)
        u2.teleport(u5)
    end)

    if not success then
        warn((("AccountUpgrade: rejoin failed, %*"):format((tostring(err)))))
    end

    return success
end