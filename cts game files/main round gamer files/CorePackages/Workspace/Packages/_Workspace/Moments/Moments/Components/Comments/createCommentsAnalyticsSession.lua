-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.createCommentsAnalyticsSession
-- Decompile time: 4.76 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsCommon = require(Parent.MomentsCommon)
local EventNames = MomentsCommon.Analytics.EventNames
local reportMomentsComments = MomentsCommon.Analytics.reportMomentsComments
local reportMomentsCommentAction = MomentsCommon.Analytics.reportMomentsCommentAction

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 26
    -- upvalues: MomentsCommon (val), HttpService (val), reportMomentsComments (val), reportMomentsCommentAction (val)
    -- upvalues: EventNames (val)
    -- types: a1: string, a2: string, a3: function, a5: string?, a6: function?, a7: function?
    local fireAnalyticsEvent = a4

    if not fireAnalyticsEvent then
        fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
    end

    local u17 = a5

    if not u17 then
        u17 = HttpService:GenerateGUID(false)
    end

    local u18 = false
    local u19 = false
    local u20 = false

    local function logEvent(a1_2, a2_2)
        -- Line: 41
        -- upvalues: u20 (ref), a3 (val), a1 (val), a2 (val), u17 (val), fireAnalyticsEvent (val)
        -- upvalues: reportMomentsComments (upval), a6 (val)
        -- types: a2_2: table?
        if not u20 and a3() then
            local v1 = table.clone(
                a2_2 or {}
            )
            v1.feedItemId = a1
            v1.surface = a2
            v1.commentPanelSessionId = u17

            fireAnalyticsEvent(a1_2, v1)
            reportMomentsComments(a1_2, v1, a6)
        end
    end

    return {
        open = function() -- Line: 63; upvalues: u19 (ref), logEvent (val), EventNames (upval), a7 (val)
            if not u19 then
                u19 = true
                logEvent(EventNames.MomentCommentsPanelOpened, if not a7 then nil else a7())
            end
        end,
        startView = function() -- Line: 69; upvalues: u20 (ref), u18 (ref)
            if not u20 then
                u18 = true
            end
        end,
        finishView = function(a1) -- Line: 74; upvalues: u18 (ref), logEvent (val), EventNames (upval); types: a1: string
            if u18 then
                u18 = false
                logEvent(
                    EventNames.MomentCommentsPanelClosed,
                    {closeReason = a1}
                )
            end
        end,
        cancel = function() -- Line: 80; upvalues: u20 (ref), u18 (ref)
            u20 = true
            u18 = false
        end,
        logEvent = logEvent,
        logRealtimeEvent = function(a1, a2_2)
            -- Line: 53
            -- upvalues: u20 (ref), a3 (val), a2 (val), reportMomentsCommentAction (upval), a6 (val)
            -- types: a2_2: table
            if not u20 and a3() then
                local v1 = table.clone(a2_2)
                v1.surface = a2

                reportMomentsCommentAction(a1, v1, a6)
            end
        end,
    }
end