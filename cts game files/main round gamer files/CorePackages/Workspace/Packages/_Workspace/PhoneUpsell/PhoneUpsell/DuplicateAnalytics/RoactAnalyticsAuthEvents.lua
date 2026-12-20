-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.DuplicateAnalytics.RoactAnalyticsAuthEvents
-- Decompile time: 2.44 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local upsellCardModalAction = require(PhoneUpsell.DuplicateAnalytics.upsellCardModalAction)
local upsellCardFormInteraction = require(PhoneUpsell.DuplicateAnalytics.upsellCardFormInteraction)
local EventStreamConstants = require(PhoneUpsell.DuplicateAnalytics.EventStreamConstants)
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics

return {
    get = function(a1)
        -- Line: 16
        -- upvalues: RoactAnalytics (val), upsellCardModalAction (val), EventStreamConstants (val)
        -- upvalues: upsellCardFormInteraction (val)
        local u4 = RoactAnalytics.get(a1)
        return {
            reportModalShownWithSection = function(a1, a2, a3)
                -- Line: 21
                -- upvalues: upsellCardModalAction (upval), u4 (val), EventStreamConstants (upval)
                upsellCardModalAction(u4.EventStream, a1, "", EventStreamConstants.ActionType.Shown, a2, a3)
            end,
            reportModalShownWithSectionAndError = function(a1, a2, a3, a4, a5)
                -- Line: 32
                -- upvalues: upsellCardModalAction (upval), u4 (val), EventStreamConstants (upval)
                upsellCardModalAction(u4.EventStream, a1, a2, EventStreamConstants.ActionType.Shown, a3, a4, a5)
            end,
            reportModalDismissedWithSection = function(a1, a2, a3)
                -- Line: 44
                -- upvalues: upsellCardModalAction (upval), u4 (val), EventStreamConstants (upval)
                upsellCardModalAction(u4.EventStream, a1, "", EventStreamConstants.ActionType.Dismiss, a2, a3)
            end,
            reportModalActionWithSection = function(a1, a2, a3, a4, a5, a6) -- Line: 55; upvalues: upsellCardModalAction (upval), u4 (val)
                upsellCardModalAction(u4.EventStream, a1, a2, a3, a4, a5, a6)
            end,
            reportInteractWithActionAndSection = function(a1, a2, a3, a4, a5, a6) -- Line: 59; upvalues: upsellCardFormInteraction (upval), u4 (val)
                upsellCardFormInteraction(u4.EventStream, a1, a2, a3, a4, a5, a6)
            end,
        }
    end,
}