-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.ReportAnEvent
-- Decompile time: 1.43 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local gamePlayIntent = require(Parent.DiscoveryAnalytics).Events.gamePlayIntent

return function(a1, a2, a3) -- Line: 9; upvalues: gamePlayIntent (val)
    local eventIngest, v1

    if a2 ~= "gamePlayIntent" then
        v1 = {conversationId = a1.conversationId, placeId = a1.placeId}
        eventIngest = a1.eventStream
    else
        v1 = {
            conversationId = a1.conversationId,
            rootPlaceId = a1.placeId,
            joinAttemptId = a1.joinAttemptId,
        }
        eventIngest = a1.eventIngest
    end

    if a2 == "gamePlayIntent" then
        gamePlayIntent(
            eventIngest,
            a3,
            {
                placeId = v1.rootPlaceId,
                rootPlaceId = tonumber(v1.rootPlaceId),
                conversationId = v1.conversationId,
                joinAttemptId = v1.joinAttemptId,
            }
        )
        return
    end

    eventIngest:setRBXEventStream(a3, a2, v1)
end