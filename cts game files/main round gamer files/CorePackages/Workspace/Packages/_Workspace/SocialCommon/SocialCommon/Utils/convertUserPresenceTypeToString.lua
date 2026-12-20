-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.convertUserPresenceTypeToString
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("SocialCommon")).Parent
local PresenceType = require(Parent.LuaSocialLibrariesDeps).RoduxPresence.config({keyPath = "SocialCommon.Presence"}).Enums.PresenceType

return function(a1) -- Line: 8; upvalues: PresenceType (val)
    if a1 == PresenceType.Online then
        return "Online"
    end

    if a1 == PresenceType.InStudio then
        return "InStudio"
    end

    if a1 == PresenceType.InGame then
        return "InGame"
    end

    return "Offline"
end