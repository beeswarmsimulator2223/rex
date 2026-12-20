-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.convertToFoundationPresenceEnum
-- Decompile time: 1.12 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local PresenceTypes = require(SocialCommon.Enums.PresenceTypes)
local Foundation = require(Parent.Foundation)
local u13 = {}
u13[PresenceTypes.Offline] = Foundation.Enums.UserPresence.Away
u13[PresenceTypes.Online] = Foundation.Enums.UserPresence.Active
u13[PresenceTypes.InGame] = Foundation.Enums.UserPresence.InExperience
u13[PresenceTypes.InStudio] = Foundation.Enums.UserPresence.Active
u13.Offline = Foundation.Enums.UserPresence.Away
u13.Online = Foundation.Enums.UserPresence.Active
u13.InGame = Foundation.Enums.UserPresence.InExperience
u13.InStudio = Foundation.Enums.UserPresence.Active

return function(a1) -- Line: 18; upvalues: u13 (val), Foundation (val); types: a1: string
    return u13[a1] or Foundation.Enums.UserPresence.None
end