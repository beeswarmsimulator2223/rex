-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.Formatters.formatPresence
-- Decompile time: 0.61 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local PresenceTypes = require(Parent.Analytics.Enums).PresenceTypes
local PresenceType = dependencies.RoduxPresence.Enums.PresenceType
local u15 = {}
u15[PresenceType.InGame] = (PresenceTypes.InGame.rawValue())
u15[PresenceType.InStudio] = (PresenceTypes.InStudio.rawValue())
u15[PresenceType.Offline] = (PresenceTypes.Offline.rawValue())
u15[PresenceType.Online] = (PresenceTypes.Online.rawValue())

return function(a1) -- Line: 15; upvalues: u15 (val)
    return u15[a1]
end