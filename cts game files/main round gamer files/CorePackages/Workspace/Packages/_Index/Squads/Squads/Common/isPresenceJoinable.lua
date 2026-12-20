-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Common.isPresenceJoinable
-- Decompile time: 1.62 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local FFlagSquadMemberJoinDialogAndOverflowMenu = require(Squads.Flags.FFlagSquadMemberJoinDialogAndOverflowMenu)
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType

return function(a1) -- Line: 7; upvalues: PresenceType (val), FFlagSquadMemberJoinDialogAndOverflowMenu (val)
    if not a1 then
        return false
    end

    if a1.userPresenceType == PresenceType.InGame and a1.gameId ~= game.JobId then
        if not FFlagSquadMemberJoinDialogAndOverflowMenu then
            return a1.placeId ~= ""
        end

        local v1 = false

        if a1.placeId ~= nil then
            v1 = a1.placeId ~= ""
        end

        return v1
    end

    return false
end