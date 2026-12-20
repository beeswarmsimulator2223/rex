-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.listenForMomentShareBroadcast
-- Decompile time: 2.93 ms

local Moments = script:FindFirstAncestor("Moments")
local MessageBusService = game:GetService("MessageBusService")
local FFlagMomentsPostOutcomeShareAnalytics = require(Moments.Flags.FFlagMomentsPostOutcomeShareAnalytics)
local MessageId = MessageBusService:GetMessageId("ToastNotifications", "MomentPostOutcomeShare")

return function(a1)
    -- Line: 28
    -- upvalues: FFlagMomentsPostOutcomeShareAnalytics (val), Moments (val), MessageBusService (val), MessageId (val)
    -- types: a1: table
    local u5 = nil
    local u16 = nil

    if FFlagMomentsPostOutcomeShareAnalytics then
        local u4 = {}
        u5 = u4
        local sendrPostOutcomeToast = require(Moments.Components.PostFeedback.PostOutcome.sendrPostOutcomeToast)
        u16 = sendrPostOutcomeToast.listen(function(a1) -- Line: 35; upvalues: sendrPostOutcomeToast (val), u4 (val)
            local v1 = sendrPostOutcomeToast.parse(a1)

            if v1 ~= nil and v1.feedItemId ~= nil then
                local v2 = string.lower(v1.feedItemId)
                u4[v2] = {notificationId = a1.notificationId, correlationId = v1.correlationId}
            end
        end)
    end

    local u27 = MessageBusService:Subscribe(
        MessageId,
        function(a1_2) -- Line: 46; upvalues: a1 (val), FFlagMomentsPostOutcomeShareAnalytics (upval), u5 (ref)
            if a1.shouldIgnore ~= nil and a1.shouldIgnore() then
                return
            end

            local feedItemId = if type(a1_2) ~= "table" then nil else a1_2.feedItemId
            local shareMomentFromDeepLink = require(script.Parent.shareMomentFromDeepLink)

            if not FFlagMomentsPostOutcomeShareAnalytics then
                shareMomentFromDeepLink({
                    feedItemId = if type(feedItemId) ~= "string" then nil else feedItemId,
                    localize = a1.localize,
                    showAppToast = a1.showToast,
                })
                return
            end

            local v1 = if u5 == nil then
                nil
            else
                if type(feedItemId) ~= "string" then nil else u5[string.lower(feedItemId)]
            shareMomentFromDeepLink({
                surface = "toast",
                feedItemId = if type(feedItemId) ~= "string" then nil else feedItemId,
                localize = a1.localize,
                showAppToast = a1.showToast,
                notificationId = if v1 == nil then nil else v1.notificationId,
                correlationId = if v1 == nil then nil else v1.correlationId,
                universeId = if a1.getUniverseId == nil then nil else a1.getUniverseId(),
            })
        end,
        false,
        false
    )

    return function() -- Line: 81; upvalues: u27 (val), FFlagMomentsPostOutcomeShareAnalytics (upval), u16 (ref)
        u27:Disconnect()

        if FFlagMomentsPostOutcomeShareAnalytics and u16 ~= nil then
            u16()
        end
    end
end