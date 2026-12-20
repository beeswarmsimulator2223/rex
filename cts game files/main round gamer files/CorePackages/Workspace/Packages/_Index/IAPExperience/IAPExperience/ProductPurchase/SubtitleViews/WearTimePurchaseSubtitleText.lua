-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.SubtitleViews.WearTimePurchaseSubtitleText
-- Decompile time: 1.52 ms

local Parent = script:FindFirstAncestor("IAPExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums

return function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), React (val), View (val), Icon (val), Enums (val), Text (val)
    -- types: a1: table
    local timedOptionDays = a1.timedOptionDays
    local v1 = useLocalization({
        infinite = "Feature.Durables.ItemDetails.WearTimeOptions.Button.Infinite",
        timedOptionText = {"Feature.Durables.UnifiedBuyModal.Subtitle.TimedOptionText", days = timedOptionDays or 0},
    })
    local createElement = React.createElement
    local v2 = {
        ClockIcon = if not timedOptionDays then
            nil
        else
            React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = Enums.IconName.Clock,
                    size = Enums.IconSize.Small,
                }
            ),
    }
    local createElement_3 = React.createElement
    local v3 = {LayoutOrder = 2, tag = "auto-xy text-title-small content-default"}
    local timedOptionText = if not timedOptionDays then
        v1.infinite
    else
        if timedOptionDays == 0 then v1.infinite else v1.timedOptionText
    v3.Text = timedOptionText
    v2.DurationText = createElement_3(Text, v3)

    return createElement(
        View,
        {tag = "row auto-xy align-y-center gap-xsmall", LayoutOrder = 2},
        v2
    )
end