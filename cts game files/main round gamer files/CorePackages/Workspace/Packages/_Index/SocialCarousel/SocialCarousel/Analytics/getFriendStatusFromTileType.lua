-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.getFriendStatusFromTileType
-- Decompile time: 0.96 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local SharedFlags = require(Parent.SharedFlags)
local Tile = (require(SocialCarousel.Common.Enums)).Tile
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers

return function(a1)
    -- Line: 9
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), Tile (val)
    -- types: a1: string?
    if FFlagShowRequestsInCarouselForAllUsers and a1 == Tile.FriendRequest then
        return Enum.FriendStatus.FriendRequestReceived
    end

    if a1 == Tile.Friend then
        return Enum.FriendStatus.Friend
    end

    return Enum.FriendStatus.NotFriend
end