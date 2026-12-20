-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.User.getPresenceTextFromUser
-- Decompile time: 0.86 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local UserModel = require(SocialLibraries.dependencies).UserModel

return function(a1) -- Line: 5; upvalues: UserModel (val)
    local presence = a1.presence
    local lastLocation = a1.lastLocation

    if presence == UserModel.PresenceType.OFFLINE then
        return "Common.Presence.Label.Offline"
    end

    if presence == UserModel.PresenceType.ONLINE then
        return "Common.Presence.Label.Online"
    end

    if presence ~= UserModel.PresenceType.IN_GAME
        and presence ~= UserModel.PresenceType.IN_STUDIO then
        return ""
    end

    if lastLocation then
        return (tostring(lastLocation))
    end

    return "Common.Presence.Label.Online"
end