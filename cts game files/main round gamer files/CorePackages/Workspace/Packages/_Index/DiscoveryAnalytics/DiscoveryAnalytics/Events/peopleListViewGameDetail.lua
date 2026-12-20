-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.peopleListViewGameDetail
-- Decompile time: 1.22 ms

local Players = game:GetService("Players")
return function(a1, a2, a3, a4, a5, a6) -- Line: 4; upvalues: Players (val)
    assert(type(a2) == "string", "Expected friendId to be a string")
    assert(type(a3) == "number", "Expected position to be a number")
    assert(type(a5) == "number", "Expected number to be a string")
    assert(type(a6) == "string", "Expected fromWhere to be a string")
    assert(type(a4) == "number", "Expected absolutePosition to be a number")

    a1:setRBXEventStream(
        "contactFriendFinder",
        "goToGameDetailInPeopleList",
        {
            uid = tostring(Players.LocalPlayer.UserId),
            friendId = a2,
            position = a3,
            absolutePosition = a4,
            rootPlaceId = a5,
            fromWhere = a6,
        }
    )
end