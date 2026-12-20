-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.mapFriendshipStatusToEnum
-- Decompile time: 0.48 ms

return function(a1) -- Line: 1; types: a1: string?
    if a1 == "NotFriends" then
        return Enum.FriendStatus.NotFriend
    end

    if a1 == "Friends" then
        return Enum.FriendStatus.Friend
    end

    if a1 == "RequestSent" then
        return Enum.FriendStatus.FriendRequestSent
    end

    if a1 == "RequestReceived" then
        return Enum.FriendStatus.FriendRequestReceived
    end

    return Enum.FriendStatus.Unknown
end