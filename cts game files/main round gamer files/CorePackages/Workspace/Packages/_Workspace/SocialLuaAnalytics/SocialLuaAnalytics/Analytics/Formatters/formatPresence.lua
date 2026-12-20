-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.Formatters.formatPresence
-- Decompile time: 1.01 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local PresenceTypes = require(Parent.Analytics.Enums).PresenceTypes
local PresenceType = dependencies.RoduxPresence.Enums.PresenceType
local u15 = {}
u15[PresenceType.InGame] = PresenceTypes.InGame
u15[PresenceType.InStudio] = PresenceTypes.InStudio
u15[PresenceType.Offline] = PresenceTypes.Offline
u15[PresenceType.Online] = PresenceTypes.Online

return function(a1) -- Line: 15; upvalues: PresenceTypes (val), u15 (val)
    if not a1 then
        return nil
    end

    if type(a1) == "string" and a1 ~= "" then
        return PresenceTypes[a1]
    end

    return u15[a1]
end