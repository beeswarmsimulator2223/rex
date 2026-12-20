-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ItemDetails.ItemDetailsContainer
-- Decompile time: 1.58 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local View = require(Parent.Foundation).View
local SharedFlags = require(Parent.SharedFlags)
local ItemDetailsView = require(script.Parent.ItemDetailsView)
local useItemDetailsViewModel = require(script.Parent.useItemDetailsViewModel)
local ShopAbuseReportOverlay = if not SharedFlags.FFlagEnableReportingFlowForExperienceShop then
    nil
else
    require(InExperienceShop.Components.ShopAbuseReportOverlay)

return function(a1)
    -- Line: 16
    -- upvalues: useItemDetailsViewModel (val), React (val), View (val), ItemDetailsView (val)
    -- upvalues: ShopAbuseReportOverlay (val)
    local v1 = useItemDetailsViewModel(a1)
    local reportSession = v1.reportSession
    local createElement = React.createElement
    local v2 = {Details = React.createElement(ItemDetailsView, v1)}
    v2.ReportOverlay = if not reportSession
        or not v1.onReportClose or not ShopAbuseReportOverlay then
        nil
    else
        React.createElement(
            ShopAbuseReportOverlay,
            {
                abuseVector = reportSession.abuseVector,
                targetId = reportSession.targetId,
                onClose = v1.onReportClose,
            }
        )

    return createElement(
        View,
        {tag = "size-full"},
        v2
    )
end