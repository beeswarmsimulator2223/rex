-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isInCurrentExperience
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local InGame = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType.InGame

return function(a1) -- Line: 11; upvalues: InGame (val)
    if a1 ~= nil and a1.userPresenceType == InGame and a1.universeId ~= "" then
        local v1 = tostring(game.GameId)
        local v2 = false

        if v1 ~= "" then
            v2 = false

            if v1 ~= "0" then
                v2 = a1.universeId == v1
            end
        end

        return v2
    end

    return false
end