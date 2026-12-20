-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.convertPresenceEnum
-- Decompile time: 1.38 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local PresenceType = require(ProfilePlatform.Rodux.Presence).Enums.PresenceType
local Enums = require(ProfilePlatform.Common.Enums)
local u15 = {}
u15[PresenceType.Offline] = Enums.PresenceTypes.Offline
u15[PresenceType.Online] = Enums.PresenceTypes.Online
u15[PresenceType.InGame] = Enums.PresenceTypes.InGame
u15[PresenceType.InStudio] = Enums.PresenceTypes.InStudio
u15.Offline = Enums.PresenceTypes.Offline
u15.Online = Enums.PresenceTypes.Online
u15.InGame = Enums.PresenceTypes.InGame
u15.InStudio = Enums.PresenceTypes.InStudio

return function(a1, a2) -- Line: 18; upvalues: u15 (val), Enums (val); types: a1: string, a2: number?
    local Offline = u15[a1] or Enums.PresenceTypes.Offline

    if Offline == Enums.PresenceTypes.InGame and a2 == nil then
        return Enums.PresenceTypes.Online
    end

    return Offline
end