-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Conversation.getConversationGameId
-- Decompile time: 1.19 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local UserModel = require(SocialLibraries.dependencies).UserModel

return function(a1, a2, a3) -- Line: 7; upvalues: UserModel (val)
    local v1

    if a1.pinnedGame and a1.pinnedGame.universeId then
        return (tostring(a1.pinnedGame.universeId))
    end

    local v2 = {}
    local _pairs = pairs
    local participants = a1.participants or {}

    for k, v in _pairs(participants) do
        v1 = a3[v]

        if v1 ~= nil
            and v ~= a2
            and v1.presence == UserModel.PresenceType.IN_GAME
            and v1.rootPlaceId then
            v2[v1.rootPlaceId] = v2[v1.rootPlaceId] or 0
            v2[v1.rootPlaceId] = v2[v1.rootPlaceId] + 1
        end
    end

    local v3 = nil
    local v4 = 0

    for k2, i in pairs(v2) do
        if v4 < i then
            v3 = k2
            v4 = i
        end
    end

    return v3 and tostring(v3) or nil
end