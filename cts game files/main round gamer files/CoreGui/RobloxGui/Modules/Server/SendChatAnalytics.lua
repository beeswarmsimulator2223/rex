-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.SendChatAnalytics
-- Decompile time: 0.70 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
return function(a1, a2) -- Line: 3; upvalues: RbxAnalyticsService (val); types: a2: table?
    if not a2 then
        a2 = {}
    end

    assert(a2 ~= nil, "eventTable must not be nil")

    a2.gameId = tostring(game.GameId)
    a2.placeId = tostring(game.PlaceId)

    RbxAnalyticsService:SendEventDeferred("rcc", "lua_chat_system", a1, a2)
end