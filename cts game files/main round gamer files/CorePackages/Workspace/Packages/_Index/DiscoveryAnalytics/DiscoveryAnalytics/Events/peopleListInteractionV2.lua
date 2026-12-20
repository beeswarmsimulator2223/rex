-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.peopleListInteractionV2
-- Decompile time: 0.96 ms

local Players = game:GetService("Players")
return function(a1, a2, a3, a4, a5, a6, a7) -- Line: 4; upvalues: Players (val)
    assert(type(a2) == "string", "Expected buttonName to be a string")
    assert(type(a3) == "string", "Expected friendId to be a string")
    assert(type(a4) == "number", "Expected position to be a number")

    local v1 = true

    if a5 ~= nil then
        v1 = type(a5) == "string"
    end

    assert(v1, "Expected context to be nil or string")
    assert(type(a6) == "number", "Expected absolutePosition to be a number")

    v1 = true

    if a7 ~= nil then
        v1 = type(a7) == "table"
    end

    assert(v1, "Expected extraArgs to be nil or table")

    a1:setRBXEventStream(
        a5 or "contactFriendFinder",
        "buttonClick",
        {
            uid = tostring(Players.LocalPlayer.UserId),
            friendId = a3,
            position = a4,
            btn = a2,
            absolutePosition = a6,
            universeId = if not a7 then nil else a7.universeId,
            source = if not a7 then nil else a7.source,
        }
    )
end