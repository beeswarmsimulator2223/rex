-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics.getFriendStatus
-- Decompile time: 0.71 ms

local Parent_2 = script.Parent.Parent
local FFlagPYMKViewProfileAfterAccept = require(Parent_2.Flags.FFlagPYMKViewProfileAfterAccept)

return function(a1, a2) -- Line: 4; upvalues: FFlagPYMKViewProfileAfterAccept (val); types: a2: boolean?
    if FFlagPYMKViewProfileAfterAccept and a1 == Enum.FriendStatus.Friend then
        return Enum.FriendStatus.Friend
    end

    if a2 then
        return Enum.FriendStatus.FriendRequestReceived
    end

    if a1 then
        return a1
    end

    return Enum.FriendStatus.NotFriend
end