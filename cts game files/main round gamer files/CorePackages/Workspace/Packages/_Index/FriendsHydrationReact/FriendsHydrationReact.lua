-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsHydrationReact.FriendsHydrationReact
-- Decompile time: 0.62 ms

require(script.Parent.DataHydration)
return {
    ["jest.config"] = script["jest.config"],
    useGetOnlineFriends = require(script.useGetOnlineFriends),
    useGetOnlineFriendsByUniverseId = require(script.useGetOnlineFriendsByUniverseId),
    useGetAllFriends = require(script.useGetAllFriends),
    useGetIsFriendWith = require(script.useGetIsFriendWith),
    useGetFriendshipStatus = require(script.useGetFriendshipStatus),
    useGetFriendsCountByUserId = require(script.useGetFriendsCountByUserId),
}