-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.getUniverseIdFromUser
-- Decompile time: 0.69 ms

local FriendsCarousel = script:FindFirstAncestor("FriendsCarousel")
local Parent = FriendsCarousel.Parent

require(Parent.GraphQLServer)
require(FriendsCarousel.Common.LocalTypes)

return function(a1) -- Line: 9
    local universeId_2 = nil

    if a1.__typename ~= "Friend" then
        if a1.isFriendWithUser then
            universeId_2 = a1.universeId
        end

        return universeId_2
    end

    local presence = a1.presence or {}

    if presence.universeId then
        return (tonumber(presence.universeId))
    end

    return nil
end