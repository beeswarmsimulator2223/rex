-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.joinGameInPlacesList
-- Decompile time: 1.01 ms

local Players = game:GetService("Players")
return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: Players (val)
    assert(type(a2) == "string", "Expected playerId to be a string")
    assert(type(a3) == "string", "Expected placeId to be a string")
    assert(type(a4) == "number", "Expected rootPlaceId to be a number")

    if a5 then
        assert(type(a5) == "string", "Expected gameInstanceId to be a string")
    end

    if a6 then
        assert(type(a6) == "string", "Expected joinAttemptId to be a string")
    end

    if a7 then
        assert(type(a7) == "string", "Expected source to be a string")
    end

    a1:setRBXEventStream(
        "PlacesList",
        "joinGameInPlacesList",
        {
            uid = tostring(Players.LocalPlayer.UserId),
            playerId = a2,
            placeId = a3,
            rootPlaceId = a4,
            gameInstanceId = a5,
            joinAttemptJoinId = a6,
            source = a7,
        }
    )
end