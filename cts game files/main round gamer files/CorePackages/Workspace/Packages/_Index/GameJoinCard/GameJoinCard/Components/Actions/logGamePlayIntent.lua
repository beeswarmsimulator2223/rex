-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.logGamePlayIntent
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local HttpService = game:GetService("HttpService")
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local PeopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage

require(script.Parent.Types)

return function(a1) -- Line: 11; upvalues: gamePlayIntent (val), PeopleListInHomePage (val), HttpService (val)
    local userId = a1.userId

    if userId == "" then
        return
    end

    local presence = a1.presence
    local placeId = presence.placeId
    local rootPlaceId = presence.rootPlaceId
    local v1 = if placeId == nil then
        ""
    else
        if tostring(placeId) == "" then "" else tostring(placeId)
    local v2 = tonumber(rootPlaceId)

    if v1 ~= "" and v2 ~= nil then
        gamePlayIntent(
            a1.eventIngest,
            PeopleListInHomePage,
            {
                placeId = v1,
                rootPlaceId = v2,
                friendId = userId,
                joinAttemptId = HttpService:GenerateGUID(false),
            }
        )
    end
end